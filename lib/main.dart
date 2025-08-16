import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import '../controllers/settings_controller.dart';
import '../controllers/notes_provider.dart';
import '../core/services/hive_service.dart';
import '../core/theme.dart';
import '../views/app_drawer.dart';
import '../generated/l10n.dart';

// 📥 الشيتات
import '../views/note_text_sheet.dart';
import '../views/note_audio_sheet.dart';
import '../views/note_video_sheet.dart';

// ✅ للوصول إلى نوع الملاحظة والأوقات
import '../models/note_model.dart';

// 🆕 شاشة عرض تفاصيل الملاحظة
import '../views/note_detail_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsController()),
        ChangeNotifierProvider(create: (_) => NotesProvider()..loadNotes()),
      ],
      child: const NotesReminderApp(),
    ),
  );
}

class NotesReminderApp extends StatelessWidget {
  const NotesReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: settings.isDark ? AppThemes.darkTheme : AppThemes.lightTheme,
      locale: Locale(settings.locale),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _openBottomSheet(Widget sheet) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => sheet,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotesProvider>();
    final notes = provider.notes;

    // لو عندك أرشفة في الموديل/المزوّد يفضل إخفاء المؤرشَف من القائمة الرئيسية
    // final active = notes.where((n) => n.isArchived != true).toList();
    final sorted = [...notes]
      ..sort(
        (a, b) => (b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0))
            .compareTo(a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0)),
      );

    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).searchPressed)),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: sorted.isEmpty
          ? Center(child: Text(S.of(context).notesPlaceholder))
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: sorted.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, index) {
                final note = sorted[index];
                final title = (note.title.isEmpty
                    ? '(بدون عنوان)'
                    : note.title);
                final subtitle = _notePreview(note);
                final trailing = _formatDate(note.createdAt);

                return Dismissible(
                  key: _tileKey(note),
                  direction: DismissDirection.horizontal,
                  background: _archiveBg(context),
                  secondaryBackground: _deleteBg(context),
                  confirmDismiss: (direction) async {
                    if (direction == DismissDirection.startToEnd) {
                      await _archiveNote(context, note);
                      return true; // يشيل العنصر بصريًا
                    } else {
                      final ok = await _confirmDelete(context, title);
                      if (ok == true) {
                        await _deleteNote(context, note);
                      }
                      return ok;
                    }
                  },
                  child: ListTile(
                    leading: _typeIcon(note.type),
                    title: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: trailing == null
                        ? null
                        : Text(
                            trailing,
                            style: Theme.of(context).textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => NoteDetailScreen(note: note),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          switch (index) {
            case 0:
              _openBottomSheet(const NoteTextSheet());
              break;
            case 1:
              _openBottomSheet(const NoteVideoSheet());
              break;
            case 2:
              _openBottomSheet(const NoteAudioSheet());
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.note_add),
            label: S.of(context).textNote,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.videocam),
            label: S.of(context).videoNote,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.mic),
            label: S.of(context).audioNote,
          ),
        ],
      ),
    );
  }

  // معاينة المحتوى بناءً على النوع
  String _notePreview(NoteModel note) {
    switch (note.type) {
      case NoteType.text:
        final text = (note.content ?? '').trim();
        if (text.isEmpty) return '(بدون محتوى)';
        final firstTwoLines = text.split('\n').take(2).join(' ');
        return firstTwoLines;
      case NoteType.audio:
        final path = (note.content ?? '').trim();
        if (path.isEmpty) return 'ملف صوتي غير متاح';
        return 'صوت: ${_basename(path)}';
      case NoteType.video:
        final path = (note.content ?? '').trim();
        if (path.isEmpty) return 'ملف فيديو غير متاح';
        return 'فيديو: ${_basename(path)}';
    }
  }

  // أيقونة النوع
  Widget _typeIcon(NoteType type) {
    switch (type) {
      case NoteType.text:
        return const CircleAvatar(radius: 18, child: Icon(Icons.notes));
      case NoteType.audio:
        return const CircleAvatar(radius: 18, child: Icon(Icons.mic));
      case NoteType.video:
        return const CircleAvatar(radius: 18, child: Icon(Icons.videocam));
    }
  }

  // اسم الملف من المسار
  String _basename(String path) {
    if (path.isEmpty) return '';
    final normalized = path.replaceAll('\\', '/');
    final parts = normalized.split('/');
    return parts.isNotEmpty ? parts.last : path;
  }

  // تنسيق التاريخ بشكل خفيف بدون intl
  String? _formatDate(DateTime? dt) {
    if (dt == null) return null;
    final d = dt;
    final two = (int n) => n.toString().padLeft(2, '0');
    final date = '${two(d.day)}/${two(d.month)}';
    final time = '${two(d.hour)}:${two(d.minute)}';
    return '$date\n$time';
  }

  // مفتاح ثابت لكل عنصر قائمة
  Key _tileKey(NoteModel note) {
    // لو عندك id استخدمه: ValueKey(note.id)
    final created = note.createdAt?.millisecondsSinceEpoch ?? 0;
    return ValueKey('n-$created-${note.title}-${note.content}');
  }

  // خلفية الأرشفة (سحب يمين)
  Widget _archiveBg(BuildContext context) {
    return Container(
      color: Colors.blue.shade600,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      child: const Row(
        children: [
          Icon(Icons.archive, color: Colors.white),
          SizedBox(width: 8),
          Text(
            'أرشفة',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // خلفية الحذف (سحب يسار)
  Widget _deleteBg(BuildContext context) {
    return Container(
      color: Colors.red.shade700,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerRight,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'حذف',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 8),
          Icon(Icons.delete, color: Colors.white),
        ],
      ),
    );
  }

  Future<void> _archiveNote(BuildContext context, NoteModel note) async {
    final provider = context.read<NotesProvider>();
    // يفترض وجود دالة أرشفة بالمزوّد
    await provider.archiveNote(note);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('تمت الأرشفة'),
        action: SnackBarAction(
          label: 'تراجع',
          onPressed: () async {
            await provider.unarchiveNote(note);
          },
        ),
      ),
    );
  }

  Future<void> _deleteNote(BuildContext context, NoteModel note) async {
    final provider = context.read<NotesProvider>();
    await provider.deleteNote(note.id); // ✅
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم الحذف')));
  }

  Future<bool?> _confirmDelete(BuildContext context, String title) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text(
          'هل تريد حذف "${title.isEmpty ? '(بدون عنوان)' : title}" نهائيًا؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}

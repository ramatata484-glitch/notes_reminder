import 'package:flutter/material.dart';
import '../widgets/text_note_view.dart';
import '../widgets/audio_note_view.dart';
import '../widgets/video_note_view.dart';
import '../models/note_model.dart'; // المسار حسب مكان ملفك

class NoteDetailScreen extends StatelessWidget {
  final NoteModel note;

  const NoteDetailScreen({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titleFor(note.type)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: منطق تعديل الملاحظة
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              // TODO: منطق الحذف مع تأكيد
            },
          ),
        ],
      ),
      body: SafeArea(child: _buildBody(note)),
    );
  }

  Widget _buildBody(NoteModel note) {
    switch (note.type) {
      case NoteType.text:
        return TextNoteView(title: 'ملاحظة نصية', content: note.content);
      case NoteType.audio:
        return note.content.isNotEmpty
            ? AudioNoteView(source: note.content)
            : const _InlineError(message: 'لا يوجد مسار ملف صوتي');
      case NoteType.video:
        return note.content.isNotEmpty
            ? VideoNoteView(source: note.content)
            : const _InlineError(message: 'لا يوجد مسار ملف فيديو');
      default:
        return const _InlineError(message: 'نوع الملاحظة غير مدعوم');
    }
  }

  String _titleFor(NoteType t) {
    switch (t) {
      case NoteType.text:
        return 'ملاحظة نصية';
      case NoteType.audio:
        return 'ملاحظة صوتية';
      case NoteType.video:
        return 'ملاحظة فيديو';
    }
  }
}

class _InlineError extends StatelessWidget {
  final String message;
  const _InlineError({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

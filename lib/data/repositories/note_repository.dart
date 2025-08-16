import 'package:hive/hive.dart';
import '../../core/services/hive_service.dart';
import '../../models/note_model.dart';

class NoteRepository {
  Box<NoteModel> get _box => HiveService.notesBox();

  Future<void> add(NoteModel note) async {
    if (note.id.isEmpty) throw Exception('Note ID is empty');
    await _box.put(note.id, note);
  }

  Future<void> update(NoteModel note) async {
    if (note.id.isEmpty) throw Exception('Note ID is empty');
    await _box.put(note.id, note);
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  List<NoteModel> getAll() {
    return _box.values.toList();
  }

  NoteModel? getById(String id) {
    return _box.get(id);
  }

  /// 🆕 أرشفة ملاحظة
  Future<void> archive(String id) async {
    final note = _box.get(id);
    if (note != null) {
      await _box.put(id, note.copyWith(isArchived: true));
    }
  }

  /// 🆕 إلغاء الأرشفة
  Future<void> unarchive(String id) async {
    final note = _box.get(id);
    if (note != null) {
      await _box.put(id, note.copyWith(isArchived: false));
    }
  }

  /// كان موجود — ممكن تستخدمه لو حابب تقلب الحالة بدل دوال منفصلة
  Future<void> toggleArchive(String id) async {
    final note = _box.get(id);
    if (note != null) {
      await _box.put(id, note.copyWith(isArchived: !note.isArchived));
    }
  }

  Future<void> updateReminder(String id, DateTime? reminder) async {
    final note = _box.get(id);
    if (note != null) {
      await _box.put(id, note.copyWith(reminder: reminder));
    }
  }

  bool hasNote(String id) => _box.containsKey(id);

  Future<void> clearAll() async {
    await _box.clear();
  }
}

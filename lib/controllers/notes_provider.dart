import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../data/repositories/note_repository.dart';

class NotesProvider extends ChangeNotifier {
  final NoteRepository _repo = NoteRepository();
  List<NoteModel> _notes = [];

  List<NoteModel> get notes => List.unmodifiable(_notes);

  Future<void> loadNotes() async {
    _notes = _repo.getAll();
    notifyListeners();
  }

  Future<void> addNote(NoteModel note) async {
    await _repo.add(note);
    _notes.add(note);
    notifyListeners();
  }

  Future<void> deleteNote(String id) async {
    await _repo.delete(id);
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  // 🆕 أرشفة
  Future<void> archiveNote(NoteModel note) async {
    await _repo.archive(note.id);
    _notes = _notes
        .map((n) => n.id == note.id ? note.copyWith(isArchived: true) : n)
        .toList();
    notifyListeners();
  }

  // 🆕 إلغاء الأرشفة
  Future<void> unarchiveNote(NoteModel note) async {
    await _repo.unarchive(note.id);
    _notes = _notes
        .map((n) => n.id == note.id ? note.copyWith(isArchived: false) : n)
        .toList();
    notifyListeners();
  }
}

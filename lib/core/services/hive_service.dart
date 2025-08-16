import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import '../../models/note_model.dart';

class HiveService {
  static const String notesBoxName = 'notesBox';
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;

    final appDir = await path_provider.getApplicationDocumentsDirectory();
    Hive.init(appDir.path);

    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(NoteTypeAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(NoteModelAdapter());
    }

    if (!Hive.isBoxOpen(notesBoxName)) {
      await Hive.openBox<NoteModel>(notesBoxName);
    }

    _initialized = true;
  }

  static Box<NoteModel> notesBox() => Hive.box<NoteModel>(notesBoxName);

  static Future<void> close() async {
    if (Hive.isBoxOpen(notesBoxName)) {
      await Hive.box<NoteModel>(notesBoxName).close();
    }
    _initialized = false;
  }
}

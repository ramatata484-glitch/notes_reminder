import 'package:hive/hive.dart';

part 'note_model.g.dart';

@HiveType(typeId: 2) // نوع الملاحظة
enum NoteType {
  @HiveField(0)
  text,

  @HiveField(1)
  audio,

  @HiveField(2)
  video,
}

@HiveType(typeId: 1) // موديل الملاحظة
class NoteModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String content; // نص الملاحظة أو مسار الملف

  @HiveField(3)
  NoteType type;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  DateTime? reminder;

  @HiveField(6)
  bool isArchived;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.createdAt,
    this.reminder,
    this.isArchived = false,
  });

  // 🔄 ميثود نسخ مع تعديل القيم المطلوبة فقط
  NoteModel copyWith({
    String? id,
    String? title,
    String? content,
    NoteType? type,
    DateTime? createdAt,
    DateTime? reminder,
    bool? isArchived,
  }) {
    return NoteModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      reminder: reminder ?? this.reminder,
      isArchived: isArchived ?? this.isArchived,
    );
  }
}

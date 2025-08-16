import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../controllers/notes_provider.dart';
import '../models/note_model.dart';
import '../generated/l10n.dart';

class NoteVideoSheet extends StatefulWidget {
  const NoteVideoSheet({super.key});

  @override
  State<NoteVideoSheet> createState() => _NoteVideoSheetState();
}

class _NoteVideoSheetState extends State<NoteVideoSheet> {
  final _titleController = TextEditingController();

  Future<void> _pickVideo(BuildContext context) async {
    final picker = ImagePicker();
    final video = await picker.pickVideo(source: ImageSource.camera);
    if (video != null) {
      context.read<NotesProvider>().addNote(
        NoteModel(
          id: const Uuid().v4(),
          title: _titleController.text.isEmpty
              ? '(بدون عنوان)'
              : _titleController.text,
          content: video.path,
          type: NoteType.video,
          createdAt: DateTime.now(),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: Text(S.of(context).noteVideoTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: S.of(context).enterNoteTitle,
                  border: const OutlineInputBorder(),
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                icon: const Icon(Icons.videocam),
                label: Text(S.of(context).recordVideo),
                onPressed: () => _pickVideo(context),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

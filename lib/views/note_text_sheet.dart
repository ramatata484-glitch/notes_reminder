import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../controllers/notes_provider.dart';
import '../models/note_model.dart';
import '../generated/l10n.dart';

class NoteTextSheet extends StatefulWidget {
  const NoteTextSheet({super.key});

  @override
  State<NoteTextSheet> createState() => _NoteTextSheetState();
}

class _NoteTextSheetState extends State<NoteTextSheet> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(S.of(context).noteTextTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              if (_contentController.text.isNotEmpty ||
                  _titleController.text.isNotEmpty) {
                context.read<NotesProvider>().addNote(
                  NoteModel(
                    id: const Uuid().v4(),
                    title: _titleController.text.isEmpty
                        ? '(بدون عنوان)'
                        : _titleController.text,
                    content: _contentController.text,
                    type: NoteType.text,
                    createdAt: DateTime.now(),
                  ),
                );
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: S.of(context).enterNoteTitle,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _contentController,
                decoration: InputDecoration(
                  hintText: S.of(context).textNoteHint,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.multiline,
                maxLines: null,
                textInputAction: TextInputAction.newline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

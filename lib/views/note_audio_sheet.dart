import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../controllers/notes_provider.dart';
import '../models/note_model.dart';
import '../generated/l10n.dart';

class NoteAudioSheet extends StatefulWidget {
  const NoteAudioSheet({super.key});

  @override
  State<NoteAudioSheet> createState() => _NoteAudioSheetState();
}

class _NoteAudioSheetState extends State<NoteAudioSheet> {
  final AudioRecorder _recorder = AudioRecorder();
  final _titleController = TextEditingController();
  bool _isRecording = false;
  bool _busy = false;

  Future<void> _toggleRecording() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      if (_isRecording) {
        final path = await _recorder.stop();
        setState(() => _isRecording = false);
        if (path != null) {
          await context.read<NotesProvider>().addNote(
            NoteModel(
              id: const Uuid().v4(),
              title: _titleController.text.isEmpty
                  ? '(بدون عنوان)'
                  : _titleController.text,
              content: path,
              type: NoteType.audio,
              createdAt: DateTime.now(),
            ),
          );
          if (mounted) Navigator.pop(context);
        }
      } else {
        final hasPermission = await _recorder.hasPermission();
        if (!hasPermission) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('مطلوب إذن الميكروفون للتسجيل')),
            );
          }
          return;
        }

        final dir = await getApplicationDocumentsDirectory();
        final filePath =
            '${dir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a';

        await _recorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
          ),
          path: filePath,
        );

        setState(() => _isRecording = true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطأ أثناء التسجيل: $e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: Text(S.of(context).noteAudioTitle)),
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
                icon: Icon(_isRecording ? Icons.stop : Icons.mic),
                label: Text(_isRecording ? 'إيقاف' : 'تسجيل'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  backgroundColor: _isRecording ? Colors.red : null,
                ),
                onPressed: _toggleRecording,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

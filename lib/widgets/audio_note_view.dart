import 'dart:io';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'media_controls.dart';

class AudioNoteView extends StatefulWidget {
  final String source; // مسار الملف الصوتي أو الرابط
  final bool autoPlay;

  const AudioNoteView({super.key, required this.source, this.autoPlay = false});

  @override
  State<AudioNoteView> createState() => _AudioNoteViewState();
}

class _AudioNoteViewState extends State<AudioNoteView> {
  final _player = AudioPlayer();
  bool _initializing = true;
  bool _hasError = false;

  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _isPlaying = false;

  bool get _isNetwork =>
      widget.source.startsWith('http://') ||
      widget.source.startsWith('https://');

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    setState(() {
      _initializing = true;
      _hasError = false;
    });

    try {
      if (!_isNetwork) {
        final exists = await File(widget.source).exists();
        if (!exists) {
          throw Exception('الصوت غير موجود');
        }
        await _player.setFilePath(widget.source);
      } else {
        await _player.setUrl(widget.source);
      }

      _player.positionStream.listen((p) {
        if (mounted) setState(() => _position = p);
      });
      _player.durationStream.listen((d) {
        if (mounted) setState(() => _duration = d ?? Duration.zero);
      });
      _player.playerStateStream.listen((s) {
        final playing =
            s.playing && s.processingState != ProcessingState.completed;
        if (mounted) setState(() => _isPlaying = playing);
        if (s.processingState == ProcessingState.completed) {
          _player.seek(Duration.zero);
        }
      });

      if (widget.autoPlay) {
        await _player.play();
      }
    } catch (e) {
      _hasError = true;
      await _showErrorDialog(context, e.toString());
    } finally {
      if (mounted) {
        setState(() => _initializing = false);
      }
    }
  }

  Future<void> _showErrorDialog(BuildContext context, String message) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تعذّر تشغيل الصوت'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('حسنًا'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_initializing) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_hasError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.volume_off, size: 48),
            SizedBox(height: 8),
            Text('لا يمكن تشغيل هذا الملف الصوتي'),
          ],
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: MediaControls(
            isPlaying: _isPlaying,
            position: _position,
            duration: _duration,
            onSeek: (d) => _player.seek(d),
            onPlayPause: () => _isPlaying ? _player.pause() : _player.play(),
            onStop: () async {
              await _player.pause();
              await _player.seek(Duration.zero);
              setState(() {});
            },
          ),
        ),
      ),
    );
  }
}

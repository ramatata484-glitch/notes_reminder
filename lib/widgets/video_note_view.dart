import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'media_controls.dart';

class VideoNoteView extends StatefulWidget {
  final String source; // مسار الفيديو أو رابط الشبكة
  final bool autoPlay;

  const VideoNoteView({super.key, required this.source, this.autoPlay = false});

  @override
  State<VideoNoteView> createState() => _VideoNoteViewState();
}

class _VideoNoteViewState extends State<VideoNoteView> {
  VideoPlayerController? _controller;
  bool _initializing = true;
  bool _hasError = false;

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
          throw Exception('الفيديو غير موجود');
        }
        _controller = VideoPlayerController.file(File(widget.source));
      } else {
        _controller = VideoPlayerController.networkUrl(
          Uri.parse(widget.source),
        );
      }

      await _controller!.initialize();
      if (widget.autoPlay) {
        await _controller!.play();
      }
      _controller!.addListener(() {
        if (mounted) setState(() {});
      });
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
        title: const Text('تعذّر تشغيل الفيديو'),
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
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_initializing) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_hasError || _controller == null || !_controller!.value.isInitialized) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.videocam_off, size: 48),
            SizedBox(height: 8),
            Text('لا يمكن عرض الفيديو'),
          ],
        ),
      );
    }

    final value = _controller!.value;
    final duration = value.duration;
    final position = value.position;
    final isPlaying = value.isPlaying;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: value.aspectRatio == 0
                    ? 16 / 9
                    : value.aspectRatio,
                child: VideoPlayer(_controller!),
              ),
            ),
          ),
          const SizedBox(height: 12),
          MediaControls(
            isPlaying: isPlaying,
            position: position,
            duration: duration,
            onSeek: (d) => _controller!.seekTo(d),
            onPlayPause: () {
              if (isPlaying) {
                _controller!.pause();
              } else {
                _controller!.play();
              }
              setState(() {});
            },
            onStop: () async {
              await _controller!.pause();
              await _controller!.seekTo(Duration.zero);
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}

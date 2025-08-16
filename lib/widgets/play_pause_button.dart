import 'package:flutter/material.dart';

class PlayPauseButton extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPlay;
  final VoidCallback onPause;

  const PlayPauseButton({
    super.key,
    required this.isPlaying,
    required this.onPlay,
    required this.onPause,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      iconSize: 36,
      onPressed: isPlaying ? onPause : onPlay,
      icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
    );
  }
}

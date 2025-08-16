import 'package:flutter/material.dart';

class MediaControls extends StatelessWidget {
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final ValueChanged<Duration> onSeek;
  final VoidCallback onPlayPause;
  final VoidCallback? onStop;

  const MediaControls({
    super.key,
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.onSeek,
    required this.onPlayPause,
    this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    final safeDuration = duration >= Duration.zero ? duration : Duration.zero;
    final safePosition = position < Duration.zero
        ? Duration.zero
        : (position > safeDuration ? safeDuration : position);

    final progress = safeDuration.inMilliseconds == 0
        ? 0.0
        : safePosition.inMilliseconds / safeDuration.inMilliseconds;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // شريط التقدّم
        Row(
          children: [
            Text(
              _fmt(safePosition),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Expanded(
              child: Slider(
                value: progress,
                onChanged: (v) {
                  final target = Duration(
                    milliseconds: (v * safeDuration.inMilliseconds).round(),
                  );
                  onSeek(target);
                },
              ),
            ),
            Text(
              _fmt(safeDuration),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 8),
        // أزرار التشغيل
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (onStop != null)
              IconButton(
                tooltip: 'إيقاف',
                icon: const Icon(Icons.stop),
                onPressed: onStop,
              ),
            const SizedBox(width: 8),
            FilledButton.tonalIcon(
              onPressed: onPlayPause,
              icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
              label: Text(isPlaying ? 'إيقاف مؤقت' : 'تشغيل'),
            ),
          ],
        ),
      ],
    );
  }

  static String _fmt(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }
}

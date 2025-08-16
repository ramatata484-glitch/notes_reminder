import 'package:flutter/material.dart';

class SeekBar extends StatelessWidget {
  final Duration position;
  final Duration total;
  final ValueChanged<Duration>? onChanged;
  final ValueChanged<Duration>? onChangeEnd;

  const SeekBar({
    super.key,
    required this.position,
    required this.total,
    this.onChanged,
    this.onChangeEnd,
  });

  @override
  Widget build(BuildContext context) {
    final totalMillis = total.inMilliseconds.clamp(0, double.maxFinite.toInt());
    final posMillis = position.inMilliseconds.clamp(0, totalMillis);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Slider(
          value: totalMillis == 0 ? 0 : posMillis.toDouble(),
          min: 0,
          max: totalMillis == 0 ? 1 : totalMillis.toDouble(),
          onChanged: (value) {
            if (onChanged != null && totalMillis > 0) {
              onChanged!(Duration(milliseconds: value.toInt()));
            }
          },
          onChangeEnd: (value) {
            if (onChangeEnd != null && totalMillis > 0) {
              onChangeEnd!(Duration(milliseconds: value.toInt()));
            }
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(_format(position)), Text(_format(total))],
        ),
      ],
    );
  }

  String _format(Duration d) {
    final two = (int n) => n.toString().padLeft(2, '0');
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    return h > 0 ? '${h}:${two(m)}:${two(s)}' : '${m}:${two(s)}';
  }
}

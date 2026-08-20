import 'dart:math' as math;

import 'package:flutter/material.dart';

class DistanceRing extends StatelessWidget {
  final double? distanceMeters;
  final bool inRange;
  final double size;

  const DistanceRing({super.key, required this.distanceMeters, required this.inRange, this.size = 180});

  @override
  Widget build(BuildContext context) {
    final color = inRange ? Colors.blue : Colors.red;
    final progress = distanceMeters == null ? 0.0 : (distanceMeters! / 200).clamp(0.0, 1.0);

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(progress: progress, color: color),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            // Keeps long distance text (e.g. switching to km) from reaching
            // the ring's stroke — constrains the fit box to a safe inner
            // width instead of letting it use the full square bounding box,
            // and scales down further via FittedBox if it still overflows.
            child: SizedBox(
              width: size - 48,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _formatDistance(distanceMeters),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(inRange ? 'HERE' : 'AWAY', style: Theme.of(context).textTheme.labelMedium),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDistance(double? meters) {
    if (meters == null) return '--';
    if (meters > 1000) return '${(meters / 1000).toStringAsFixed(1)}km';
    return '${meters.toStringAsFixed(0)}m';
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final Color color;

  _RingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 8;

    final backgroundPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, backgroundPaint);

    final foregroundPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    final sweep = 2 * math.pi * progress;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, sweep, false, foregroundPaint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

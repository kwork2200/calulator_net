import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Draws the semi-circle BMI gauge with colored bands (Underweight / Normal /
/// Overweight / Obese) and a needle pointing at the current BMI value —
/// visually matching the gauge on calculator.net/bmi-calculator.html
class BmiGaugePainter extends CustomPainter {
  final double bmi;

  BmiGaugePainter({required this.bmi});

  static const double minBmi = 10;
  static const double maxBmi = 45;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height - 4);
    final radius = size.width / 2 - 16;
    const strokeWidth = 22.0;

    final bands = <_Band>[
      _Band(10, 17, const Color(0xFF3B82F6)), // Severe & Moderate Thinness - blue
      _Band(17, 18.5, const Color(0xFFF5B324)), // Mild Thinness - yellow
      _Band(18.5, 25, const Color(0xFF22C55E)), // Normal - green
      _Band(25, 30, const Color(0xFFF5B324)), // Overweight - yellow
      _Band(30, 45, const Color(0xFFE0483E)), // Obese - red
    ];

    for (final band in bands) {
      final startAngle =
          math.pi + (band.start - minBmi) / (maxBmi - minBmi) * math.pi;
      final sweepAngle = (band.end - band.start) / (maxBmi - minBmi) * math.pi;
      final paint = Paint()
        ..color = band.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }

    // Needle
    final clamped = bmi.clamp(minBmi, maxBmi);
    final angle = math.pi + (clamped - minBmi) / (maxBmi - minBmi) * math.pi;
    final needleLength = radius - strokeWidth / 2 - 4;
    final needleEnd = Offset(
      center.dx + needleLength * math.cos(angle),
      center.dy + needleLength * math.sin(angle),
    );
    final needlePaint = Paint()
      ..color = Colors.black87
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(center, needleEnd, needlePaint);
    canvas.drawCircle(center, 6, Paint()..color = Colors.black87);
  }

  @override
  bool shouldRepaint(covariant BmiGaugePainter oldDelegate) =>
      oldDelegate.bmi != bmi;
}

class _Band {
  final double start;
  final double end;
  final Color color;
  _Band(this.start, this.end, this.color);
}

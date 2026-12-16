import 'dart:math' as math;
import 'package:flutter/material.dart';

class CurvedText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final int mode;      // 0 = arc, 1 = circle
  final double curve;  // arc: -100..100, circle: 0..100

  const CurvedText({
    super.key,
    required this.text,
    required this.style,
    required this.mode,
    required this.curve,
  });

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();

    final fontSize = style.fontSize ?? 16;
    final chars = text.characters.toList();
    final fills = [
      for (final c in chars)
        TextPainter(
          text: TextSpan(text: c, style: style),
          textDirection: TextDirection.ltr,
        )..layout()
    ];

    final widths = fills.map((p) => p.width).toList();
    final total = widths.fold<double>(0, (a, b) => a + b);
    final charH = fills.first.height;
    final v = curve.abs() / 100;

    double sweep;
    double radius;
    double gap = 0;

    if (mode == 0) {
      gap = fontSize * 0.35;
      final totalWithGap = total + gap * (chars.length - 1);
      sweep = math.max(v, 0.02) * math.pi;
      radius = totalWithGap / sweep;
    } else {
      final minRadius = total / (2 * math.pi);
      radius = minRadius * (1 + v * 2);
      final circumference = 2 * math.pi * radius;
      gap = math.max(0, (circumference - total) / chars.length);
      sweep = (total + gap * (chars.length - 1)) / radius;
    }

    final top = curve >= 0;
    final pad = charH;

    double boxW, boxH, cy;
    if (sweep <= math.pi) {
      boxW = 2 * radius * math.sin(sweep / 2) + 2 * pad;
      boxH = radius * (1 - math.cos(sweep / 2)) + 2 * pad;
      cy = top ? pad + radius : boxH - pad - radius;
    } else {
      boxW = boxH = 2 * radius + 2 * pad;
      cy = boxH / 2;
    }

    return CustomPaint(
      size: Size(boxW, boxH),
      painter: _CurvePainter(
        fills: fills,
        widths: widths,
        radius: radius,
        sweep: sweep,
        gap: gap,
        top: top,
        cy: cy,
      ),
    );
  }
}

class _CurvePainter extends CustomPainter {
  final List<TextPainter> fills;
  final List<double> widths;
  final double radius, sweep, gap, cy;
  final bool top;

  _CurvePainter({
    required this.fills,
    required this.widths,
    required this.radius,
    required this.sweep,
    required this.gap,
    required this.top,
    required this.cy,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, cy);
    double travelled = 0;

    for (var i = 0; i < fills.length; i++) {
      final w = widths[i];
      final delta = (travelled + w / 2) / radius - sweep / 2;
      final a = top ? -math.pi / 2 + delta : math.pi / 2 - delta;
      final pos = center + Offset(math.cos(a), math.sin(a)) * radius;

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(top ? a + math.pi / 2 : a - math.pi / 2);
      fills[i].paint(canvas, Offset(-w / 2, -fills[i].height / 2));
      canvas.restore();

      travelled += w + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _CurvePainter old) => true;
}
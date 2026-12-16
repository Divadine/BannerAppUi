import 'dart:math';
import 'package:banner_app/photo_edit/enums/shapes.dart';
import 'package:flutter/material.dart';

class ShapePainter extends CustomPainter {
  final ShapeType type;
  final Color color;
  final Color? strokeColor;

  ShapePainter({required this.type, required this.color, this.strokeColor});

  @override
  void paint(Canvas canvas, Size size) {
     final fill = Paint()..color = color..style = PaintingStyle.fill;
    final path = _pathFor(type, size);
    canvas.drawPath(path, fill);
    if (strokeColor != null) {
      final stroke = Paint()
        ..color = strokeColor!
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawPath(path, stroke);
    }
  }

  Path _pathFor(ShapeType type, Size s) {
    final w = s.width, h = s.height;
    switch (type) {
      case ShapeType.rectangle:
        return Path()..addRect(Rect.fromLTWH(0, 0, w, h));
      case ShapeType.circle:
        return Path()..addOval(Rect.fromLTWH(0, 0, w, h));
      case ShapeType.triangle:
        return Path()
          ..moveTo(w / 2, 0)
          ..lineTo(w, h)
          ..lineTo(0, h)
          ..close();
      case ShapeType.rightTriangle:
        return Path()
          ..moveTo(0, 0)
          ..lineTo(w, h)
          ..lineTo(0, h)
          ..close();
      case ShapeType.star5:
        return _star(s, 5);
      case ShapeType.star6:
        return _star(s, 6);
    }
  }

  Path _star(Size s, int points) {
    final cx = s.width / 2, cy = s.height / 2;
    final outerR = min(s.width, s.height) / 2;
    final innerR = outerR * 0.45;
    final path = Path();
    for (int i = 0; i < points * 2; i++) {
      final r = i.isEven ? outerR : innerR;
      final angle = -pi / 2 + i * pi / points;
      final x = cx + r * cos(angle);
      final y = cy + r * sin(angle);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    return path..close();
  }

  @override
  bool shouldRepaint(covariant ShapePainter old) =>
      old.type != type || old.color != color || old.strokeColor != strokeColor;
}
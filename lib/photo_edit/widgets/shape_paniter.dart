import 'dart:math';
import 'package:banner_app/photo_edit/enums/shapes.dart';
import 'package:flutter/material.dart';

class ShapePainter extends CustomPainter {
  final ShapeType type;
  final Color color;
  final Color? strokeColor;
  final double strokeWidth;
  final Color? shadowColor;
  final double shadowBlur;
  final Offset shadowOffset;

  ShapePainter({
    required this.type,
    required this.color,
    this.strokeColor,
    this.strokeWidth = 1.5,
    this.shadowColor,
    this.shadowBlur = 4,
    this.shadowOffset = Offset.zero,
  });

  Path pathOf(Size s) => _pathFor(type, s);

  @override
  void paint(Canvas canvas, Size size) {
    final path = _pathFor(type, size);

    if (shadowColor != null) {
      canvas.save();
      canvas.translate(shadowOffset.dx, shadowOffset.dy);
      canvas.drawPath(
        path,
        Paint()
          ..color = shadowColor!
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, shadowBlur),
      );
      canvas.restore();
    }

    canvas.drawPath(path, Paint()..color = color..style = PaintingStyle.fill);

    if (strokeColor != null && strokeWidth > 0) {
      canvas.drawPath(
        path,
        Paint()
          ..color = strokeColor!
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = strokeWidth,
      );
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
  bool shouldRepaint(covariant ShapePainter o) =>
      o.type != type ||
          o.color != color ||
          o.strokeColor != strokeColor ||
          o.strokeWidth != strokeWidth ||
          o.shadowColor != shadowColor ||
          o.shadowBlur != shadowBlur ||
          o.shadowOffset != shadowOffset;
}

/// Clips a child (the image) to the shape outline.
class ShapeClipper extends CustomClipper<Path> {
  final ShapeType type;
  ShapeClipper(this.type);

  @override
  Path getClip(Size size) =>
      ShapePainter(type: type, color: Colors.black).pathOf(size);

  @override
  bool shouldReclip(covariant ShapeClipper old) => old.type != type;
}
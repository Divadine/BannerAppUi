import 'package:flutter/material.dart';

class CropOverlayPainter extends CustomPainter {
  final Rect crop;
  CropOverlayPainter(this.crop);

  @override
  void paint(Canvas canvas, Size size) {
    final dim = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addRect(crop),
    );
    canvas.drawPath(dim, Paint()..color = Colors.black.withAlpha(50));

    final p = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    const l = 18.0;
    canvas.drawPath(
      Path()
        ..moveTo(crop.left, crop.top + l)..lineTo(crop.left, crop.top)..lineTo(crop.left + l, crop.top)
        ..moveTo(crop.right - l, crop.top)..lineTo(crop.right, crop.top)..lineTo(crop.right, crop.top + l)
        ..moveTo(crop.left, crop.bottom - l)..lineTo(crop.left, crop.bottom)..lineTo(crop.left + l, crop.bottom)
        ..moveTo(crop.right - l, crop.bottom)..lineTo(crop.right, crop.bottom)..lineTo(crop.right, crop.bottom - l),
      p,
    );
  }

  @override
  bool shouldRepaint(CropOverlayPainter old) => old.crop != crop;
}
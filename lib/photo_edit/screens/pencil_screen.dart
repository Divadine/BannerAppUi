import 'dart:ui' ;
import 'package:banner_app/photo_edit/enums/pencil_type.dart';
import 'package:banner_app/photo_edit/models/pencil_stroke_model.dart';
import 'package:banner_app/photo_edit/providers/pencil_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class PencilLayerView extends ConsumerWidget {
  final bool enabled;
  const PencilLayerView({super.key, required this.enabled});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(pencilProvider);
    final n = ref.read(pencilProvider.notifier);


    final painter = CustomPaint(
      size: Size.infinite,
      painter: _StrokePainter(s.strokes, s.currentStroke),
    );

    if (!enabled) {
      return Positioned.fill(child: IgnorePointer(child: painter));
    }

    return Positioned.fill(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onPanStart: (d) => n.startStroke(d.localPosition),
        onPanUpdate: (d) => n.addStroke(d.localPosition),
        onPanEnd: (_) => n.endStroke(),
        onPanCancel: () => n.endStroke(),
        onTapDown: (d) {
          n.startStroke(d.localPosition);
        },
        onTapUp: (_) => n.endStroke(),
        child: painter,
      ),
    );
  }
}

class _StrokePainter extends CustomPainter {
  final List<PencilStrokeModel> strokes;
  final PencilStrokeModel? current;
  _StrokePainter(this.strokes, this.current);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Offset.zero & size, Paint());

    for (final s in [...strokes, if (current != null) current!]) {
      _drawStroke(canvas, s);
    }

    canvas.restore();

    final c = current;
    if (c != null && c.type == PencilType.eraser) {
      canvas.drawCircle(c.points.last, c.strokeWidth / 2,Paint() ..style = PaintingStyle.stroke ..strokeWidth = 1.5 ..color = Colors.white,
      );
    }
  }

  void _drawStroke(Canvas canvas, PencilStrokeModel s) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = s.strokeWidth
      ..isAntiAlias = true;

    switch (s.type) {
      case PencilType.eraser:
        paint.blendMode = BlendMode.clear;
        break;
      case PencilType.highlight:
        paint.color = s.color.withAlpha(90);
        break;
      default:
        paint.color = s.color;
    }

    if (s.points.length == 1) {
      canvas.drawPoints(PointMode.points, s.points, paint);
      return;
    }

    final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
    for (int i = 1; i < s.points.length - 1; i++) {
      final mid = (s.points[i] + s.points[i + 1]) / 2;
      path.quadraticBezierTo(s.points[i].dx, s.points[i].dy, mid.dx, mid.dy);
    }
    path.lineTo(s.points.last.dx, s.points.last.dy);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _StrokePainter old) => true;
}
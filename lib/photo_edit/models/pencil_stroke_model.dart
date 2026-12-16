import 'dart:ui';

import 'package:banner_app/photo_edit/enums/pencil_type.dart';

class PencilStrokeModel {
  final List<Offset> points;
  final PencilType type;
  final Color color;
  final double strokeWidth;

  PencilStrokeModel({
    required this.points,
    required this.type,
    required this.color,
    required this.strokeWidth,
  });

  PencilStrokeModel copyWith({List<Offset>? points}){
    return PencilStrokeModel(
      points: points ?? this.points,
      type: type,
      color: color,
      strokeWidth: strokeWidth,
    );
  }
}



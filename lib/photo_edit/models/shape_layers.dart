import 'package:banner_app/photo_edit/enums/shapes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ShapeLayers {

  final String id;
  final ShapeType type;
  final double left;
  final double top;
  final double width;
  final double height;
  final double rotation;
  final Color color;

  const ShapeLayers({
    required this.id,
    required this.type,
    this.left = 100,
    this.top = 100,
    this.width = 90,
    this.height = 90,
    this.rotation = 0,
     this.color = Colors.white,
  });

  ShapeLayers copyWith({
    ShapeType? type,
    double? left,
    double? top,
    double? width,
    double? height,
    double? rotation,
    Color? color,
}) {
    return ShapeLayers(
      id: id,
      type: type ?? this.type,
      left: left ?? this.left,
      top: top ?? this.top,
      width: width ?? this.width,
      height: height ?? this.height,
      rotation: rotation ?? this.rotation,
      color: color ?? this.color,
    );
  }
}
import 'package:banner_app/core/themes/app_colors.dart';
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
  final double opacity;
  final double prespectiveHeight;
  final double prespectiveWidth;

  final Color? shadowColor;
  final double shadowBlur;
  final Offset shadowOffset;

  final Color? strokeColor;
  final double strokeSize; // 0..100

  final String? imagePath; // image inside the shape


  const ShapeLayers({
    required this.id,
    required this.type,
    this.left = 100,
    this.top = 100,
    this.width = 90,
    this.height = 90,
    this.rotation = 0,
     this.color = AppColors.white,

    this.opacity = 1,
    this.prespectiveHeight = 0,
    this.prespectiveWidth = 0,
    this.shadowColor,
    this.shadowBlur = 4,
    this.shadowOffset = const Offset(3, 3),
    this.strokeColor,
    this.strokeSize = 20,
    this.imagePath,
  });

  ShapeLayers copyWith({
    ShapeType? type,
    double? left,
    double? top,
    double? width,
    double? height,
    double? rotation,
    Color? color,

    double? opacity,
    double? prespectiveHeight,
    double? prespectiveWidth,
    Color? shadowColor,
    bool clearShadow = false,
    double? shadowBlur,
    Offset? shadowOffset,
    Color? strokeColor,
    bool clearStroke = false,
    double? strokeSize,
    String? imagePath,
    bool clearImage = false,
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

      opacity: opacity ?? this.opacity,
      prespectiveHeight: prespectiveHeight ?? this.prespectiveHeight,
      prespectiveWidth: prespectiveWidth ?? this.prespectiveWidth,
      shadowColor: clearShadow ? null : (shadowColor ?? this.shadowColor),
      shadowBlur: shadowBlur ?? this.shadowBlur,
      shadowOffset: shadowOffset ?? this.shadowOffset,
      strokeColor: clearStroke ? null : (strokeColor ?? this.strokeColor),
      strokeSize: strokeSize ?? this.strokeSize,
      imagePath: clearImage ? null : (imagePath ?? this.imagePath),
    );
  }

  double get strokeWidth => strokeSize / 100 * 12;
}
import 'dart:io';
import 'dart:ui';

class PictureLayerModel {
  final String id;
  final File file;
  final double x;
  final double y;
  final double width;
  final double height;
  final double rotation;
  final Color? shadowColor; // null = shadow illa

  const PictureLayerModel({
    required this.id,
    required this.file,
    this.x = 75,
    this.y = 225,
    this.width = 150,
    this.height = 150,
    this.rotation = 0,
    this.shadowColor,
  });

  PictureLayerModel copyWith({
    double? x,
    double? y,
    double? width,
    double? height,
    double? rotation,
    Color? shadowColor,
    bool clearShadow = false,
  }) {
    return PictureLayerModel(
      id: id,
      file: file,
      x: x ?? this.x,
      y: y ?? this.y,
      width: width ?? this.width,
      height: height ?? this.height,
      rotation: rotation ?? this.rotation,
      shadowColor: clearShadow ? null : (shadowColor ?? this.shadowColor),
    );
  }
}
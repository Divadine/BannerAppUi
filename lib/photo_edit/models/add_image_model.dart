import 'dart:io';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/enums/filter_types.dart';
import 'package:flutter/material.dart';

class AddImageModel {
  final String id;
  final File file;
  final double left;
  final double top;
  final double size;
  final double rotation;
  final Color? tint;
  final Color? shadowColor;
  final double shadowBlur;
  final Offset shadowOffset;
  final double perspectiveX;
  final double perspectiveY;

  final Color strokeColor;
  final double strokeSize;
  final ImageFilterType filter;

  final bool flipH;
  final bool flipV;

  const AddImageModel({
    required this.id,
    required this.file,
    this.left = 100,
    this.top = 250,
    this.size = 100,
    this.rotation = 0,
    this.tint,
    this.shadowColor,
    this.shadowBlur = 8,
    this.shadowOffset = const Offset(4, 4),
    this.perspectiveX = 0,
    this.perspectiveY = 0,
    this.strokeColor = AppColors.black,
    this.strokeSize = 0,
    this.filter = ImageFilterType.none,
    this.flipH = false, this.flipV = false,
  });

  AddImageModel copyWith({
    File? file,
    double? left,
    double? top,
    double? size,
    double? rotation,
    Color? tint,
    bool clearTint = false,
    Color? shadowColor,
    bool clearShadow = false,
    double? shadowBlur,
    Offset? shadowOffset,
    double? perspectiveX,
    double? perspectiveY,
    Color? strokeColor,
    double? strokeSize,
    ImageFilterType? filter,
    bool? flipH, bool? flipV,
  }) {
    return AddImageModel(
      id: id,
      file: file ?? this.file,
      left: left ?? this.left,
      top: top ?? this.top,
      size: size ?? this.size,
      rotation: rotation ?? this.rotation,
      tint: clearTint ? null : (tint ?? this.tint),
      shadowColor: clearShadow ? null : (shadowColor ?? this.shadowColor),
      shadowBlur: shadowBlur ?? this.shadowBlur,
      shadowOffset: shadowOffset ?? this.shadowOffset,
      perspectiveX: perspectiveX ?? this.perspectiveX,
      perspectiveY: perspectiveY ?? this.perspectiveY,
      strokeColor: strokeColor ?? this.strokeColor,
      strokeSize: strokeSize ?? this.strokeSize,
      filter: filter ?? this.filter,
      flipH: flipH ?? this.flipH, flipV: flipV ?? this.flipV,
    );
  }
}
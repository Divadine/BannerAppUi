import 'dart:ui';
import 'package:flutter/material.dart';

import 'gradient_model.dart';

class TextModel {
  final String id;
  final String text;
  final Offset offset;
  final double fontSize;
  final Color color;
  final double opacity;
  final double rotation;

  final GradientModel? gradient;


  final double prespectiveHeight;
  final double prespectiveWidth;


  final Color? shadowColor;
  final double shadowBlur;
  final Offset shadowOffset;


  final Color? strokeColor;
  final double strokeSize;

  final int curveMode;      // 0 = arc, 1 = circle
  final double curveValue;

  final int align;

  TextModel({
    required this.id,
    required this.text,
     this.offset = const Offset(90, 270),
     this.fontSize = 16,
     this.color = Colors.white,
     this.opacity = 1,
     this.rotation = 0,
     this.gradient,
    this.prespectiveHeight = 0,
    this.prespectiveWidth = 0,


    this.shadowColor,
    this.shadowBlur = 4,
    this.shadowOffset = const Offset(3, 3),

    this.strokeSize = 10, this.strokeColor,

    this.curveMode = 0,
    this.curveValue = 0,
    this.align = 0
  });

  TextModel copyWith({
    String? text,
    Offset? offset,
    double? fontSize,
    double? rotation,
    Color? color,
    double? opacity,
    GradientModel? gradient,
    bool clearGradient = false,
    double? prespectiveHeight,
    double? prespectiveWidth,
    String? id,
    Color? shadowColor,
    bool clearShadow = false,
    double? shadowBlur,
    Offset? shadowOffset,

    Color? strokeColor,
    bool clearStroke = false,
    double? strokeSize,

    int? curveMode,
    double? curveValue,
    int? align,
  }){
    return TextModel(
      id: id ?? this.id,
      text: text ?? this.text,
      offset: offset ?? this.offset,
      fontSize: fontSize ?? this.fontSize,
      rotation: rotation ?? this.rotation,
      color: color ?? this.color,
      opacity: opacity ?? this.opacity,
      gradient: clearGradient ? null : (gradient ?? this.gradient),
      prespectiveHeight: prespectiveHeight ?? this.prespectiveHeight,
      prespectiveWidth: prespectiveWidth ?? this.prespectiveWidth,

      shadowColor: clearShadow ? null : (shadowColor ?? this.shadowColor),
      shadowBlur: shadowBlur ?? this.shadowBlur,
      shadowOffset: shadowOffset ?? this.shadowOffset,

      strokeColor: clearStroke ? null : (strokeColor ?? this.strokeColor),
      strokeSize: strokeSize ?? this.strokeSize,

      curveMode: curveMode ?? this.curveMode,
      curveValue: curveValue ?? this.curveValue,
      align: align ?? this.align,
    );
  }

  List<Shadow>? get shadows => shadowColor == null ? null  : [Shadow(color: shadowColor!, blurRadius: shadowBlur, offset: shadowOffset)];

  double get strokeWidth => strokeSize / 100 * 12;

}


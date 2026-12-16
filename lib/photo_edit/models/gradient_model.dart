import 'dart:ui';

import 'package:banner_app/photo_edit/enums/gradient.dart';
import 'package:flutter/cupertino.dart';

class GradientModel {
  final GradientType type;
  final List<Color> colors;

  GradientModel({
    required this.type,
    required this.colors,
  });

  Gradient toGradient() {
    if(type == GradientType.linear) {
      return LinearGradient(colors: colors,begin: Alignment.topCenter, end: Alignment.bottomCenter,);
    } else {
      return RadialGradient(colors: colors, radius: 0.8);
    }
  }

}



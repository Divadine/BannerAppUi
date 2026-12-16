import 'dart:ui';

import 'package:banner_app/photo_edit/models/gradient_model.dart';


enum GradientType {
  linear,
  radical
}
  final kTextGradients = <GradientModel>[
    // ---- Linear ----
    GradientModel(type: GradientType.linear, colors:  [Color(0xFFE53935), Color(0xFFFFCDD2)]),
     GradientModel(type: GradientType.linear, colors: [Color(0xFF00C853), Color(0xFF69F0AE)]),
     GradientModel(type: GradientType.linear, colors: [Color(0xFFB8860B), Color(0xFFF1D98A)]),
     GradientModel(type: GradientType.linear, colors: [Color(0xFF3F51B5), Color(0xFF9FA8DA)]),
     GradientModel(type: GradientType.linear, colors: [Color(0xFFAD1457), Color(0xFFF48FB1)]),
     GradientModel(type: GradientType.linear, colors: [Color(0xFF0D47A1), Color(0xFF42A5F5)]),

    // ---- Radial ----
     GradientModel(type: GradientType.radical, colors: [Color(0xFFFFF176), Color(0xFFFF6D00)]),
     GradientModel(type: GradientType.radical, colors: [Color(0xFFFFFFFF), Color(0xFF81D4FA)]),
     GradientModel(type: GradientType.radical, colors: [Color(0xFFE040FB), Color(0xFFF8BBD0)]),
     GradientModel(type: GradientType.radical, colors: [Color(0xFFFF8A65), Color(0xFFBF360C)]),
     GradientModel(type: GradientType.radical, colors: [Color(0xFF7E57C2), Color(0xFF1A0033)]),
  ];

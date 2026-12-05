import 'dart:ui';

import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';

class PreferenceModel {

  final String id;
  final Color? color;
  final Color? bg;
  final String icon;
  final String label;
  final int? count;
  final String? description;

  const PreferenceModel({required this.id,  this.color,  this.bg = AppColors.white, required this.icon, required this.label, this.count = 0, this.description = ''});


}
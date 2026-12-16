import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

final imageStrokeColorProvider =
StateProvider<Color>((ref) => Colors.black);

// 0 - 100
final imageStrokeSizeProvider = StateProvider<double>((ref) => 0);
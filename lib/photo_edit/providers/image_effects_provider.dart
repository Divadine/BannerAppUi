import 'dart:ui';
import 'package:banner_app/photo_edit/enums/image_tab.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';


/// null = shadow illa
final imageShadowProvider = StateProvider<Color?>((ref) => null);

/// ippo edhu tab open-nu. null = panel mooditu
final selectedImageTabProvider = StateProvider<ImageTab?>((ref) => null);


/// vertical tilt (rotateX), radians. 0 = tilt illa
final imagePerspectiveXProvider = StateProvider<double>((ref) => 0);

/// horizontal tilt (rotateY), radians. 0 = tilt illa
final imagePerspectiveYProvider = StateProvider<double>((ref) => 0);

/// null = original colors
final imageColorProvider = StateProvider<Color?>((ref) => null);

/// BaseImageView-oda RepaintBoundary key, crop-ku bake panna use aagum
final baseImageKeyProvider = Provider<GlobalKey>((ref) => GlobalKey());
import 'dart:io';
import 'dart:ui' as ui;

import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class BaseImageView extends ConsumerWidget {
  final String image;
  final BoxFit fit;
  const BaseImageView({super.key, required this.image,this.fit = BoxFit.cover});

  bool get _isNetwork => image.startsWith('http');
  bool get _isSvg => image.toLowerCase().endsWith('.svg');
  bool get _isAsset => image.startsWith('assets/');



  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = ref.watch(imageColorProvider);
    final shadow = ref.watch(imageShadowProvider);
    final tiltX = ref.watch(imagePerspectiveXProvider);
    final tiltY = ref.watch(imagePerspectiveYProvider);
    final boundaryKey = ref.read(baseImageKeyProvider);

    final original = buildSource();

    final Widget img = color == null
        ? original
        : ColorFiltered(
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      child: original,
    );

    final hasTilt = tiltX != 0 || tiltY != 0;

    Widget result;
    if (shadow == null && !hasTilt) {
      result = img;
    } else {
      final Widget content = shadow == null
          ? img
          : Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: const Offset(4, 6),
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(shadow, BlendMode.srcIn),
                child: original,
              ),
            ),
          ),
          img,
        ],
      );

      result = Padding(
        padding: const EdgeInsets.all(20),
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(tiltX)
            ..rotateY(tiltY),
          child: content,
        ),
      );
    }

    return RepaintBoundary(key: boundaryKey, child: result);
  }



  Widget buildSource() {
    if (_isSvg) {
      if (_isNetwork) return SvgPicture.network(image, fit: fit);
      if (_isAsset) return SvgPicture.asset(image, fit: fit);
      return SvgPicture.file(File(image), fit: fit);
    }
    if (_isNetwork) {
      return Image.network(
        image,
        fit:fit,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : const Center(child: CircularProgressIndicator()),
        errorBuilder: (_, __, ___) =>
        const Center(child: Icon(Icons.broken_image)),
      );
    }
    if (_isAsset) return Image.asset(image, fit: fit);
    return Image.file(File(image), fit: fit);
  }
}
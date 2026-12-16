import 'package:flutter_riverpod/legacy.dart';

class BaseTransform {
  final double dx;
  final double dy;
  final double scale;
  final double rotation; // radians
  final bool flipH;
  final bool flipV;

  const BaseTransform({
    this.dx = 0,
    this.dy = 0,
    this.scale = 1,
    this.rotation = 0,
    this.flipH = false,
    this.flipV = false,
  });

  BaseTransform copyWith({
    double? dx,
    double? dy,
    double? scale,
    double? rotation,
    bool? flipH,
    bool? flipV,
  }) =>
      BaseTransform(
        dx: dx ?? this.dx,
        dy: dy ?? this.dy,
        scale: scale ?? this.scale,
        rotation: rotation ?? this.rotation,
        flipH: flipH ?? this.flipH,
        flipV: flipV ?? this.flipV,
      );
}

final baseTransformProvider =
StateProvider<BaseTransform>((ref) => const BaseTransform());
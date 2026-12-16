import 'dart:ui';

class CropState {
  final Rect imgRect;
  final Rect? crop;
  final int? selected;
  final double ratio;

  const CropState({
    this.imgRect = Rect.zero,
    this.crop,
    this.selected,
    this.ratio = 1,
  });

  CropState copyWith({Rect? imgRect, Rect? crop, int? selected, double? ratio}) {
    return CropState(
      imgRect: imgRect ?? this.imgRect,
      crop: crop ?? this.crop,
      selected: selected ?? this.selected,
      ratio: ratio ?? this.ratio,
    );
  }
}
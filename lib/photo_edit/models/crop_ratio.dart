class CropRatio {
  final String label;
  final double value;
  const CropRatio(this.label, this.value);
}

const cropRatios = [
  CropRatio('6x3', 6 / 3),
  CropRatio('3x2', 3 / 2),
  CropRatio('4x6', 4 / 6),
  CropRatio('4x4', 1),
  CropRatio('3x6', 3 / 6),
];


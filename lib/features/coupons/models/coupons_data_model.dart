import 'dart:ui';

class CouponsDataModel {
  final Color? color;
  final bool ? status;
  final VoidCallback onTap;
  final String? text;
  final String? offerText;
  final String? offerSaveText;
  final String? description;
  final String? validTillText;

  const CouponsDataModel({
    this.color,
    this.status,
    required this.onTap,
    this.offerText,
    this.offerSaveText,
    this.description,
    this.validTillText, this.text,
  });

}
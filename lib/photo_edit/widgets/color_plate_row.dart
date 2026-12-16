import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/widgets/text_color.dart';
import 'package:flutter/material.dart';

import '../utils/app_icons_widget.dart' show AppIconWidget;

/// ColorsPanel design: palette button + swatches.
/// selected == null  =>  no color (shadow / stroke off).
class ColorPlateRow extends StatelessWidget {
  final Color? selected;
  final ValueChanged<Color?> onChanged;
  final bool allowNone; // first "block" swatch to turn off

  const ColorPlateRow({
    super.key,
    required this.selected,
    required this.onChanged,
    this.allowNone = true,
  });

  static const presets = [
    Colors.white,
    Colors.black,
    Color(0xFFF5C6C2),
    Color(0xFFE8A5A5),
    Color(0xFFC4161C),
    Color(0xFF9E0B0F),
    Color(0xFF7A0A0C),
    Color(0xFF5C0608),
  ];

  @override
  Widget build(BuildContext context) {
    final current = selected;
    final swatches = <Color>[
      if (current != null && !presets.contains(current)) current,
      ...presets,
    ];
    final offset = allowNone ? 1 : 0;

    Future<void> openPicker() async {
      final picked =
      await showColorPickerDialog(context, current ?? Colors.black);
      if (picked != null) onChanged(picked);
    }

    Widget box({required Widget child, required bool on, Color? color}) =>
        Center(
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color ?? Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: on ? AppColors.button : Colors.grey.shade300,
                width: on ? 3 : 1,
              ),
            ),
            child: child,
          ),
        );

    return SizedBox(
      height: 72,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 12),
            child: GestureDetector(
              onTap: openPicker,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Center(
                  child: AppIconWidget(
                    assetPath: AssetImages.colorPlateIcon,
                    size: 22,
                    color: AppColors.button,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 16),
              itemCount: swatches.length + offset,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                if (allowNone && i == 0) {
                  return GestureDetector(
                    onTap: () => onChanged(null),
                    child: box(
                      on: current == null,
                      child: const Icon(Icons.block,
                          size: 20, color: Colors.grey),
                    ),
                  );
                }
                final c = swatches[i - offset];
                return GestureDetector(
                  onTap: () => onChanged(c),
                  child: box(on: c == current, color: c, child: const SizedBox()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
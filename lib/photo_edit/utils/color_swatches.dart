import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/widgets/color_picker.dart';
import 'package:flutter/material.dart';


class ColorSwatchRow extends StatelessWidget {
  final Color? selected;
  final ValueChanged<Color?> onChanged;

  const ColorSwatchRow({super.key, required this.selected, required this.onChanged});

  static const swatches = <Color>[
    Color(0xFFF9E3E3), Color(0xFFF0D4D4), Color(0xFFE8B4B4),
    Color(0xFFB00000), Color(0xFF9A0000), Color(0xFF800000), Color(0xFF6B0000),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          GestureDetector(
            onTap: () async {
              final picked = await showPencilColorDialog(context, selected ?? Colors.black);

              if (picked != null) onChanged(picked);
            },
            child: Container(
              width: 45,
              height: 10,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
              ),
              child: const Icon(Icons.palette, color: AppColors.button),
            ),
          ),
          for (final c in swatches)
            GestureDetector(
              onTap: () => onChanged(selected == c ? null : c),
              child: Container(
                width: 45,
                 height: 10,
                margin:  EdgeInsets.only(right: 10, top: 4, bottom: 4),
                decoration: BoxDecoration(
                  color: c,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selected == c ? AppColors.button : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
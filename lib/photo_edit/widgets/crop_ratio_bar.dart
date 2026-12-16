import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/models/crop_ratio.dart';
import 'package:banner_app/photo_edit/providers/crop_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/app_color.dart';


class CropRatioBar extends ConsumerWidget {
  const CropRatioBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(cropProvider.select((s) => s.selected));
    final notifier = ref.read(cropProvider.notifier);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (int i = 0; i < cropRatios.length; i++)
            _item(cropRatios[i], selected == i, () => notifier.setRatio(i)),
        ],
      ),
    );
  }

  Widget _item(CropRatio r, bool on, VoidCallback onTap) {
    final color = on ? AppColors.button : Colors.black87;
    const box = 30.0;
    final w = r.value >= 1 ? box : box * r.value;
    final h = r.value >= 1 ? box / r.value : box;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: box,
            child: Center(
              child: Container(
                width: w,
                height: h,
                decoration: BoxDecoration(
                  border: Border.all(color: color, width: 1.2),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(r.label, style: TextStyle(fontSize: 10, color: color)),
        ],
      ),
    );
  }
}
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/widgets/text_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/app_color.dart';
import '../utils/app_icons_widget.dart' show AppIconWidget;


class ColorsPanel extends ConsumerWidget {
  const ColorsPanel({super.key});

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
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedTextProvider);
    if (id == null) return const SizedBox.shrink();

    final layer = ref.watch(textProvider).where((l) => l.id == id).firstOrNull;

    if (layer == null) return const SizedBox.shrink();

    final notifier = ref.read(textProvider.notifier);
    final current = layer.color;


    final swatches = [
      if (!presets.contains(current)) current,
      ...presets,
    ];

    Future<void> openPicker() async {
      final picked = await showColorPickerDialog(context, current);
      if (picked != null) notifier.changeColor(id, picked);
    }

    return SizedBox(
      height: 72,
      child: Row(
        children: [
          // palette button -> picker dialog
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

          // swatches
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 16),
              itemCount: swatches.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final c = swatches[i];
                final selected = c == current;
                return GestureDetector(
                  onTap: () => notifier.changeColor(id, c),
                  child: Center(
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: c,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: selected
                              ? AppColors.button
                              : Colors.grey.shade300,
                          width: selected ? 3 : 1,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
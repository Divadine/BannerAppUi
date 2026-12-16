import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/utils/color_swatches.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PictureStrokePanel extends ConsumerWidget {
  final String pictureId;
  const PictureStrokePanel({super.key, required this.pictureId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pic = ref
        .watch(addImageProvider)
        .where((e) => e.id == pictureId)
        .firstOrNull;
    if (pic == null) return const SizedBox.shrink();

    final notifier = ref.read(addImageProvider.notifier);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ColorSwatchRow(
          selected: pic.strokeColor,
          onChanged: (c) => notifier.updateImage(
              pictureId, (m) => m.copyWith(strokeColor: c)),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Text('Stroke Size', style: TextStyle(fontSize: 12)),
        ),
        Row(
          children: [
            Expanded(
              child: Slider(
                value: pic.strokeSize,
                min: 0,
                max: 100,
                activeColor: AppColors.button,
                onChanged: (v) => notifier.updateImage(
                    pictureId, (m) => m.copyWith(strokeSize: v)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 30),
              child: Text('${pic.strokeSize.round()}%',
                  style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ],
    );
  }
}
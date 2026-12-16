import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_stroke_provider.dart';
import 'package:banner_app/photo_edit/widgets/color_picker.dart';
import 'package:banner_app/photo_edit/widgets/prespective_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageStrokePanel extends ConsumerWidget {
  final String? pictureId; // null = base image
  const ImageStrokePanel({super.key, this.pictureId});

  static const List<Color> swatches = [
    Color(0xFFF5DADA),
    Color(0xFFEFB8B8),
    Color(0xFFE3A5A5),
    Color(0xFFB00000),
    Color(0xFF8A0000),
    Color(0xFF6B0000),
    Color(0xFF4A0000),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = pictureId;
    final pic = id == null
        ? null
        : ref.watch(addImageProvider).where((e) => e.id == id).firstOrNull;
    if (id != null && pic == null) return const SizedBox.shrink();

    final Color color =
    id == null ? ref.watch(imageStrokeColorProvider) : pic!.strokeColor;
    final double size =
    id == null ? ref.watch(imageStrokeSizeProvider) : pic!.strokeSize;

    void setSize(double v) {
      if (id == null) {
        ref.read(imageStrokeSizeProvider.notifier).state = v;
      } else {
        ref
            .read(addImageProvider.notifier)
            .updateImage(id, (m) => m.copyWith(strokeSize: v));
      }
    }

    void setColor(Color c) {
      if (id == null) {
        ref.read(imageStrokeColorProvider.notifier).state = c;
      } else {
        ref
            .read(addImageProvider.notifier)
            .updateImage(id, (m) => m.copyWith(strokeColor: c));
      }
      // size 0 la irundha color pick pannina stroke theriyum
      if (size == 0) setSize(20);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          color: Colors.white,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              GestureDetector(
                onTap: () async {
                  final Color? picked =
                  await showPencilColorDialog(context, color);
                  if (picked != null) setColor(picked);
                },
                child: _box(
                  child: const Icon(Icons.palette, color: Color(0xFF3F3FBF)),
                  selected: false,
                ),
              ),
              const SizedBox(width: 10),

              // "no stroke"
              GestureDetector(
                onTap: () => setSize(0),
                child: _box(selected: size == 0),
              ),
              const SizedBox(width: 10),

              for (final c in swatches) ...[
                GestureDetector(
                  onTap: () => setColor(c),
                  child: _box(color: c, selected: size > 0 && color == c),
                ),
                const SizedBox(width: 10),
              ],
            ],
          ),
        ),
        const SizedBox(height: 4),
        const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Text('Stroke Size', style: TextStyle(fontSize: 12)),
        ),
        Row(
          children: [
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  trackHeight: 10,
                  activeTrackColor: AppColors.button,
                  inactiveTrackColor: AppColors.greyColor,
                  overlayShape: SliderComponentShape.noOverlay,
                  thumbShape: RingThumbShape(AppColors.button),

                ),
                child: Slider(
                  value: size,
                  min: 0,
                  max: 100,
                  activeColor: AppColors.button,
                  onChanged: setSize,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 30),
              child: Text('${size.round()}%',
                  style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _box({Widget? child, Color? color, required bool selected}) {
    return Container(
      width: 40,
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected ? const Color(0xFF3F3FBF) : Colors.grey.shade300,
          width: selected ? 2 : 1,
        ),
      ),
      child: Center(child: child),
    );
  }
}
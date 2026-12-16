import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/models/shape_layers.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/utils/image_repository.dart';
import 'package:banner_app/photo_edit/widgets/prespective_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'color_plate_row.dart';

ShapeLayers? _selected(WidgetRef ref) {
  final id = ref.watch(selectedShapeProvider);
  return ref.watch(shapeProvider).where((s) => s.id == id).firstOrNull;
}

class _SliderRow extends StatelessWidget {
  final String label;
  final double value, min, max;
  final ValueChanged<double> onChanged;
  const _SliderRow({
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 100,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          SizedBox(width: 70, child: Text(label, style: const TextStyle(fontSize: 12))),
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
                value: value.clamp(min, max),
                min: min,
                max: max,
                onChanged: onChanged,
              ),
            ),
          ),
          SizedBox(
            width: 44,
            child: Text('${value.round()}%',
                textAlign: TextAlign.right, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class ShapeColorPanel extends ConsumerWidget {
  const ShapeColorPanel({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = _selected(ref);
    if (s == null) return const SizedBox.shrink();
    return ColorPlateRow(
      selected: s.color,
      onChanged: (c) {
        if (c != null) ref.read(shapeProvider.notifier).changeColor(s.id, c);
      },
    );
  }
}

class ShapeOpacityPanel extends ConsumerWidget {
  const ShapeOpacityPanel({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = _selected(ref);
    if (s == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: SliderTheme(
        data: SliderThemeData(
          trackHeight: 10,
          activeTrackColor: AppColors.button,
          inactiveTrackColor: AppColors.greyColor,
          overlayShape: SliderComponentShape.noOverlay,
          thumbShape: RingThumbShape(AppColors.button),

        ),
        child: _SliderRow(
          label: 'Opacity',
          value: s.opacity * 100,
          onChanged: (v) => ref.read(shapeProvider.notifier).setOpacity(s.id, v / 100),
        ),
      ),
    );
  }
}

class ShapeShadowPanel extends ConsumerWidget {
  const ShapeShadowPanel({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = _selected(ref);
    if (s == null) return const SizedBox.shrink();
    return ColorPlateRow(
      selected: s.shadowColor,
      onChanged: (c) => ref.read(shapeProvider.notifier).setShadowColor(s.id, c),
    );
  }
}

class ShapeStrokePanel extends ConsumerWidget {
  const ShapeStrokePanel({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = _selected(ref);
    if (s == null) return const SizedBox.shrink();
    final n = ref.read(shapeProvider.notifier);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ColorPlateRow(
          selected: s.strokeColor,
          onChanged: (c) => n.setStrokeColor(s.id, c),
        ),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 10,
            activeTrackColor: AppColors.button,
            inactiveTrackColor: AppColors.greyColor,
            overlayShape: SliderComponentShape.noOverlay,
            thumbShape: RingThumbShape(AppColors.button),

          ),
          child: _SliderRow(
            label: 'Stroke Size',
            value: s.strokeSize,
            onChanged: (v) => n.setStrokeSize(s.id, v),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class ShapePerspectivePanel extends ConsumerStatefulWidget {
  const ShapePerspectivePanel({super.key});

  @override
  ConsumerState<ShapePerspectivePanel> createState() =>
      _ShapePerspectivePanelState();
}

class _ShapePerspectivePanelState extends ConsumerState<ShapePerspectivePanel> {
  bool isHorizontal = true;

  @override
  Widget build(BuildContext context) {
    final s = _selected(ref);
    if (s == null) return const SizedBox.shrink();

    final value = isHorizontal ? s.prespectiveHeight : s.prespectiveWidth;

    return Container(
      padding: const EdgeInsets.all(16),
      color: AppColors.editBg,
      child: Column(
        spacing: 15,
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _pill('Horizontal', isHorizontal,
                          () => setState(() => isHorizontal = true)),
                  _pill('Vertical', !isHorizontal,
                          () => setState(() => isHorizontal = false)),
                ],
              ),
            ),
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
                    min: -100,
                    max: 100,
                    value: value.clamp(-100.0, 100.0),
                    onChanged: (v) => ref
                        .read(shapeProvider.notifier)
                        .setPerspective(s.id, horizontal: isHorizontal, value: v),
                  ),
                ),
              ),
              Text('${value.round()}% ',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pill(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected ? AppColors.button : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: selected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}

class ShapeImagePanel extends ConsumerWidget {
  const ShapeImagePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = _selected(ref);
    if (s == null) return const SizedBox.shrink();
    final n = ref.read(shapeProvider.notifier);

    Widget btn(String label, VoidCallback onTap) => Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onTap,
        child: Text(label),
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: 12,
        children: [
          btn(s.imagePath == null ? 'Add image' : 'Change image', () async {
            final picked = await ImageRepository().pickImageFromGallery();
            if (picked != null) n.setImage(s.id, picked.path);
          }),
          if (s.imagePath != null) btn('Remove', () => n.clearShapeImage(s.id)),
        ],
      ),
    );
  }
}
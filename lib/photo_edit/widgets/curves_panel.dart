import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/widgets/prespective_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurvePanel extends ConsumerWidget {
  const CurvePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedTextProvider);
    final layer = ref.watch(textProvider).where((l) => l.id == id).firstOrNull;
    if (layer == null) return const SizedBox.shrink();

    final n = ref.read(textProvider.notifier);
    final isCircle = layer.curveMode == 1;

    Widget chip(String label, int mode) {
      final on = layer.curveMode == mode;
      return GestureDetector(
        onTap: () => n.setCurveMode(layer.id, mode),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: on ? AppColors.primaryButton : Colors.grey.shade300,
              width: on ? 1.5 : 1,
            ),
          ),
          child: Text(label, style: const TextStyle(fontSize: 12)),
        ),
      );
    }

    return Container(
      color: AppColors.editBg,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [chip('Arc', 0), const SizedBox(width: 8), chip('Circle', 1)]),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 8,
                    activeTrackColor: AppColors.primaryButton,
                    inactiveTrackColor: Colors.grey.shade300,
                    thumbShape:RingThumbShape(AppColors.button),
                    overlayShape: SliderComponentShape.noOverlay,
                  ),
                  child: Slider(
                    min: isCircle ? 0 : -100,
                    max: 100,
                    value: layer.curveValue.clamp(isCircle ? 0.0 : -100.0, 100.0),
                    onChanged: (v) => n.setCurveValue(layer.id, v),
                  ),
                ),
              ),
              SizedBox(
                width: 44,
                child: Text('${layer.curveValue.round()}%',
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
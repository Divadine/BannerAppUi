import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/screens/text_layer_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AlignPanel extends ConsumerWidget {
  const AlignPanel({super.key});

  static const _icons = [
    Icons.format_align_left,
    Icons.format_align_center,
    Icons.format_align_right,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedTextProvider);
    final layer = ref.watch(textProvider).where((l) => l.id == id).firstOrNull;
    if (layer == null) return const SizedBox.shrink();
    final n = ref.read(textProvider.notifier);

    return Container(
      color: AppColors.editBg,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i < 3; i++) ...[
            if (i > 0) const SizedBox(width: 16),
            GestureDetector(
              onTap: () {
                  final box = textKeys[layer.id]?.currentContext?.findRenderObject() as RenderBox?;
                  final w = box?.size.width ?? 200;
                  n.setAlign(layer.id, i, w);
              },
              child: Container(
                width: 70,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: layer.align == i
                        ? AppColors.primaryButton
                        : Colors.grey.shade300,
                    width: layer.align == i ? 1.5 : 1,
                  ),
                ),
                child: Icon(
                  _icons[i],
                  size: 20,
                  color: layer.align == i
                      ? AppColors.primaryButton
                      : Colors.black87,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
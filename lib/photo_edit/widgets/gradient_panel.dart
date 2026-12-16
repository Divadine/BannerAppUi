import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/photo_edit/enums/gradient.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';


final gradientTabProvider = StateProvider<int>((_) => 0);

class GradientPanel extends ConsumerWidget {
  const GradientPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(gradientTabProvider);
    final selectedId = ref.watch(selectedTextProvider);
    final layers = ref.watch(textProvider);
    final layer = layers.where((l) => l.id == selectedId).firstOrNull;
    if (layer == null) return const SizedBox.shrink();

    final items = kTextGradients.where((g) =>
    tab == 0 || (tab == 1 && g.type == GradientType.linear) ||  (tab == 2 && g.type == GradientType.radical)).toList();



    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          spacing: 10,
            children: [
          for (final (i, label) in ['All', 'Linear', 'Radial'].indexed)
            GestureDetector(
              onTap: () => ref.read(gradientTabProvider.notifier).state = i,
              child: Container(
                height: 25,width: 50,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: tab == i ? Border.all(color: AppColors.button, width: 2):Border.all(color: AppColors.textFieldBorder, width: 2),
                ),
                  child: AppText(text: label,fontWeight: FontWeight.w500,fontSize: 13,textAlign: TextAlign.center,)
              ).pad(),
            ),
        ]),

        SizedBox(
          height: 45,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final g = items[i];
              final isSelected = identical(layer.gradient, g);
              print('------------------------------$isSelected');
              return GestureDetector(
                onTap: () =>
                    ref.read(textProvider.notifier).textGradient(layer.id, g),
                child: Container(
                  width: 48,
                  decoration: BoxDecoration(
                    gradient: g.toGradient(),
                    borderRadius: BorderRadius.circular(10),
                    border: isSelected ? Border.all(color: AppColors.button, width: 2): null,


                  ),
                ),
              );
            },
          ),
        ).pad(),
      ],
    );
  }
}
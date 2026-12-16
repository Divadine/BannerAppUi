import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/utils/color_swatches.dart';
import 'package:banner_app/photo_edit/widgets/prespective_panel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class StrokePanel extends ConsumerWidget {
  const StrokePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedTextProvider);
    if (id == null) return  SizedBox.shrink();

    final text = ref.watch(textProvider).firstWhere((t) => t.id == id);
    final notifier = ref.read(textProvider.notifier);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ColorSwatchRow(
          selected: text.strokeColor,
          onChanged: (c) => notifier.setStrokeColor(id, c),
        ),
         SizedBox(height: 10,),
         Padding(
          padding: EdgeInsets.only(left: 16),
          child: Text('Stroke Size', style: TextStyle(fontSize: 12)),
        ),
        SizedBox(height: 20,),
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
                  value: text.strokeSize,
                  min: 0,
                  max: 100,
                  activeColor: AppColors.button,
                  onChanged: (v) => notifier.setStrokeSize(id, v),
                ),
              ),
            ),
            Padding(
              padding:  EdgeInsets.only(right: 30),
              child: Text('${text.strokeSize.round()}%',style:  TextStyle(fontSize: 12)),

            ),
          ],
        ),
        SizedBox(height: 20,),
      ],
    );
  }
}
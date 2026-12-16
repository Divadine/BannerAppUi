
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/widgets/prespective_panel.dart';
import 'package:banner_app/photo_edit/widgets/text_bottom_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class EditTextProperty extends ConsumerWidget{

  const EditTextProperty({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref){

    final selectedId = ref.watch(selectedTextProvider);
    final text = ref.read(textProvider.notifier);
    final layer = ref.watch(textProvider).where((l) => l.id == selectedId).firstOrNull;
    if (layer == null) return const SizedBox.shrink();

    return Container(
      color: AppColors.editBg,
      child: Column(

        mainAxisSize: MainAxisSize.min,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Text('Opacity', style: TextStyle(fontSize: 13)),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(

                    activeTrackColor: AppColors.button,
                    inactiveTrackColor: AppColors.textFieldBorder,
                    overlayShape: SliderComponentShape.noOverlay,
                     thumbShape: RingThumbShape(AppColors.button),
                  ),
                  child: Slider(
                    max: 1,
                    //min: 0.1,
                    inactiveColor: AppColors.greyColor,
                      thumbColor: Colors.white,
                      activeColor: AppColors.button,
                      value: layer.opacity,
                      onChanged:(v) =>  text.textOpacity(layer.id,v)
                  ),
                ),
              ),
              Text('${(layer.opacity * 100).round()}%',style: const TextStyle(fontSize: 13)),
            ],
          ).pad(),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey),borderRadius:BorderRadiusGeometry.circular(15) )
                      ),
                      onPressed: (){
                        showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return TextBottomWidget(
                              layerId: layer.id,
                              initialText: layer.text,
                            );
                          },
                        );
                      },
                      child: Text('Edit')
                  ),
                ),

                Expanded(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey),borderRadius:BorderRadiusGeometry.circular(15) )
                      ),
                      onPressed: () => text.duplicateText(layer.id),
                      child: Text('Duplicate')
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
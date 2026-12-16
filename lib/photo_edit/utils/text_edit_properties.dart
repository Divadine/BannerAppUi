import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/widgets/color_panel.dart';
import 'package:banner_app/photo_edit/widgets/curves_panel.dart';
import 'package:banner_app/photo_edit/widgets/edit_text_property.dart';
import 'package:banner_app/photo_edit/widgets/gradient_panel.dart';
import 'package:banner_app/photo_edit/widgets/prespective_panel.dart';
import 'package:banner_app/photo_edit/widgets/shadow_pannel.dart';
import 'package:banner_app/photo_edit/widgets/stroke_pannel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'align_panel.dart';
import 'image_transform_panels.dart';



class TextEditProperties  extends ConsumerStatefulWidget{
  const TextEditProperties({super.key});

  @override
  ConsumerState<TextEditProperties> createState() => _TextEditPropertiesState();

}

class _TextEditPropertiesState extends ConsumerState<TextEditProperties> {

  final List<String> editIcons =[AssetImages.editIcon,AssetImages.fontsIcon,AssetImages.colorPlateIcon,AssetImages.gradientIcon,AssetImages.moveIcon,AssetImages.resizeIcon,AssetImages.rotateIcon,AssetImages.curveIcon,AssetImages.alignIcon,AssetImages.shadowIcon,AssetImages.perspectiveIcon,AssetImages.strokeIcon];
  final List<String> labels =['Edit','Fonts','Color','Gradient','Move','Resize','Rotate','Curve','Align','Shadow','Perspective','Stroke'];
  int selectedTool = 0;

  Widget buildToolPanel(){

    switch(selectedTool){
      case 0:
        return EditTextProperty();
      case 2:
        return ColorsPanel();

      case 3:
        return GradientPanel();

      case 4:
        return const TextMovePanel();
      case 5:
        return const TextSizePanel();
      case 6:
        return const TextRotatePanel();

      case 7:
        return const CurvePanel();

      case 8:
        return const AlignPanel();
      case 9:
        return ShadowPanel();

      case 10:
        return PrespectivePanel();

      case 11:
        return StrokePanel();


      default:
        return SizedBox.shrink();
    }
  }
  @override
  Widget build(BuildContext context, ){
    final selectedId = ref.watch(selectedTextProvider);
    if (selectedId == null) return const SizedBox.shrink();
    return Container(
     color: AppColors.editBg,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 10,),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: editIcons.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context , i){
                      final isSelected = selectedTool == i;
                      final color = isSelected ? Colors.indigo : Colors.black;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTool = i;
                        });
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Column(
                        children: [
                          AppIconWidget(assetPath: editIcons[i],size: 24,color: color,),
                          const SizedBox(height: 4,),
                          Text(labels[i],style: TextStyle(fontSize: 12,color: color),),
                        ],
                      ),
                    );
                    },


                ),
              ),

          buildToolPanel(),
          //EditTextProperty()


        ],
      ),
    );
  }
}
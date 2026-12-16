
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/enums/pencil_type.dart';
import 'package:banner_app/photo_edit/providers/pencil_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'color_picker.dart';

class PencilBottomWidget extends ConsumerWidget {
  final VoidCallback onClose;
  const PencilBottomWidget({super.key, required this.onClose, });

  @override
  Widget build(BuildContext context , WidgetRef ref){

    final state = ref.watch(pencilProvider);
    final notifier = ref.read(pencilProvider.notifier);

    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
      ),

      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 10,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

             Container(
                    height: 75,
                    width: 75,
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                        borderRadius: BorderRadius.circular(10)
                    ),
                    child: IconButton(
                        onPressed: () async{
                          final color = await showPencilColorDialog(context, state.color);
                          if (color != null) notifier.pencilColor(color);
                        },
                        icon: Icon(Icons.color_lens)
                    ),
                  ),

              ],
            ),
            pencilTypeSelection( state,'pen',AssetImages.penDraw, PencilType.pen,() => notifier.pencilType(PencilType.pen),),
            pencilTypeSelection(state, 'brush', AssetImages.markerDraw, PencilType.marker,() => notifier.pencilType(PencilType.marker),),
            pencilTypeSelection( state,'highlight',  AssetImages.highlightDraw, PencilType.highlight,() => notifier.pencilType(PencilType.highlight),),
            pencilTypeSelection( state,'eraser',  AssetImages.eraserDraw, PencilType.eraser,() => notifier.pencilType(PencilType.eraser),),
          ],
        ),
      ),

    );
  }

  Widget pencilTypeSelection( PencilState? state,String label, String icon, PencilType type,VoidCallback onTap){

    final isSelected = state!.type == type;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 75,
        width: 75,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: isSelected ? AppColors.button :  AppColors.textFieldBorder,width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIconWidget(assetPath: icon),
            // Icon(icon,size: 20,color: AppColors.button ),
            Text(label,style: TextStyle(fontSize: 15),)
          ],
        ),
      ),
    );
  }
}


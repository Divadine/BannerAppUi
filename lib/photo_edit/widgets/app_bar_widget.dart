import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_provider.dart';
import 'package:banner_app/photo_edit/providers/layers_provider.dart';
import 'package:banner_app/photo_edit/providers/pencil_provider.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class AppBarWidget extends ConsumerWidget implements PreferredSizeWidget{
  final VoidCallback onOrder;
  final VoidCallback? onUndo;
  final VoidCallback? onRedo;

  const AppBarWidget({super.key, required this.onOrder, this.onUndo, this.onRedo});

  @override
  Widget build(BuildContext context,WidgetRef ref){

    final layersOpen = ref.watch(layersOpenProvider);
    return CustomAppBar(

      backgroundColor: AppColors.pureWhite,
      title:'',
      actions: [
        IconButton(
            onPressed: (){
              ref.read(shapeProvider.notifier).clear();
              ref.read(qrProvider.notifier).clear();
              ref.read(textProvider.notifier).clear();
              ref.read(addImageProvider.notifier).clear();
              ref.read(pencilProvider.notifier).clear();
              ref.read(selectedAddImageProvider.notifier).selectImage(null);
              ref.read(selectedQrProvider.notifier).selectedQr(null);
              ref.read(selectedShapeProvider.notifier).selectShape(null);
              ref.read(selectedTextProvider.notifier).selectedText(null);
              ref.read(imagProvider.notifier).clearImage;
              ref.read(imagProvider.notifier).clearImage();
              AppRoutes.pop();
            } ,
            icon: Icon(Icons.close,)
        ),
        IconButton(
            onPressed:onUndo,
            icon: Icon(Icons.undo,)
        ),
        IconButton(
            onPressed:onRedo,
            icon: Icon(Icons.redo,)
        ),
        IconButton(
          onPressed: () {
            final n = ref.read(layersOpenProvider.notifier);
            n.state = !n.state;
          },
          style: IconButton.styleFrom(
            backgroundColor: layersOpen
                ? AppColors.primaryButton.withValues(alpha: 0.12)
                : Colors.transparent,
          ),
          icon: AppIconWidget(
            assetPath: AssetImages.headerIcon,
            color: layersOpen ? AppColors.primaryButton : AppColors.black,
          ),
        ),

        Spacer(),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.button,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                )
            ),
            onPressed:onOrder,
            child: Text('Order',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)
        ).pad(),
      ],

    );
  }


  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

}

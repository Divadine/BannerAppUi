import 'dart:io';

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_provider.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'imageselection_bottomsheet.dart';

class ImageBottomSheet  extends ConsumerWidget{

  const ImageBottomSheet({super.key});

  Future<void> pick(BuildContext context, WidgetRef ref, bool camera) async {

    final repo = ref.read(imagePickProvider);
    final addNotifier = ref.read(addImageProvider.notifier);
    final qrNotifier = ref.read(selectedQrProvider.notifier);
    final shapeNotifier = ref.read(selectedShapeProvider.notifier);



    final String? path;
    if (camera) {
      path = (await repo.pickImageFromCamera())?.path;
    } else {
      path = (await repo.pickImageFromGallery())?.path;
    }
    if (path == null) return;
    //final XFile? image = camera ? await repo.pickImageFromCamera() : await repo.pickImageFromGallery();
    // if (image == null) return;
    addNotifier.addImage(File(path));
    qrNotifier.selectedQr(null);
    shapeNotifier.selectShape(null);

    if (context.mounted) {
      AppRoutes.pop();
    }
  }

  @override
  Widget build (BuildContext context, WidgetRef ref){
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          spacing: 15,
          children: [
            // SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.only(left: 150,right: 100),
              child: Container(
                height: 10,
                width: 80,
                decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10)
                ),
              ),
            ),
             AppText(text : 'Add Image',fontSize: 18,fontWeight: FontWeight.bold),
            AppText(text: 'Choose an image to add ypur image',fontSize: 15,color: Colors.grey),
            ImageSelectionBottomSheet(
              icon:AppIconWidget(assetPath: AssetImages.takePhoto),
              title: 'Take a Photo',
              subTitle: 'Capture a new image using your camera',
              onTap: () => pick(context, ref, true),
            ),
        
            ImageSelectionBottomSheet(
              icon:AppIconWidget(assetPath: AssetImages.uploadGallery),
              title: 'Upload from Gallery',
              subTitle: 'Select an image from your device',
              onTap:() =>  pick(context, ref, false),
            ),
        
            AppButton(
                title: 'Cancel',
                onTap: () {
                  AppRoutes.pop();
                  },
              textColor: AppColors.primaryButton,
              bgColor: Colors.transparent,
              border: Border.all(color: AppColors.primaryButton),
            ).pad(),
        
          ],
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_container.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'file_chip.dart';

class UploadRefImage extends StatelessWidget {
  final VoidCallback onUpload;
  final File? photo;
  final VoidCallback onRemove;
  final VoidCallback onTapPhoto;
  const UploadRefImage({super.key, required this.onUpload, this.photo, required this.onRemove, required this.onTapPhoto});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
      ),
        child: photo == null ? noImage() : image(photo!),

    );
  }

  Widget image(File photo) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Image.file(
              photo,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),

            Positioned(
              top: 10,
              right: 8,
              child: GestureDetector(
                onTap: onRemove,
                child: AppIconWidget(assetPath: AssetImages.imageClose,size: 30,),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Widget image(File photo) {
  //   return Center(
  //     child: FileChip(
  //       file: photo,
  //       onTap: onTapPhoto,
  //       onRemove: onRemove,
  //     ).pad(15),
  //   );
  //
  // }

  Widget noImage() {

    return  Column(
      spacing: 10,
      children: [
        SizedBox(height: 5,),
        AppIconWidget(assetPath: AssetImages.photoUpload),
        AppText(text: 'Upload Reference Image',fontSize: 14,fontWeight: FontWeight.w500,),
        AppText(text: 'JPG, JPEG, PNG (Maximum file size: 10 MB)',fontSize: 12,fontWeight: FontWeight.w500,color: AppColors.greyText,),
        AppButton(
          size: 10,
          title: 'Upload Photo',
          onTap: onUpload,
          bgColor: AppColors.button,
          radius: BorderRadius.circular(12),
        ).pad(20)
      ],
    );
  }
}


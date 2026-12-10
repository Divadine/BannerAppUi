import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';

class DeletePopup extends StatelessWidget {
  const DeletePopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIconWidget(assetPath: AssetImages.deleteDialog),
        AppText(text: 'Delete Draft?',fontSize: 16,fontWeight: FontWeight.w500,),
        AppText(text: 'Are you sure you want to delete this draft?',fontSize: 14,fontWeight: FontWeight.w400,),

        AppButton(
            title: 'Yes,Delete',
            onTap: (){
              AppRoutes.pop(true);
            },
          bgColor: AppColors.redBorder,
        ).pad(),
        AppButton(
            title: 'Cancel',
            onTap: (){
              AppRoutes.pop(false);
            },
          textColor: AppColors.black,
          bgColor: Colors.transparent,
          border: Border.all(color: AppColors.black),
        ).pad(),

      ],
    );
  }
}

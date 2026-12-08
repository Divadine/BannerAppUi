import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeleteAccountDialog  extends ConsumerStatefulWidget{
  const DeleteAccountDialog({super.key});


  @override
  ConsumerState<DeleteAccountDialog> createState() => _DeleteAccountDialogState();

}

class _DeleteAccountDialogState extends ConsumerState<DeleteAccountDialog> {

  @override
  Widget build(BuildContext context){
    return Column(
      spacing: 15,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIconWidget(assetPath: AssetImages.deleteDialog),
        AppText(
            text: 'Are You Sure You Want to Delete Your Account?',
          fontSize: 14,fontWeight: FontWeight.w500,textAlign: TextAlign.center,
        ),
        AppText(
            text: 'Your account will be deactivated immediately and permanently'
                ' deleted after 30 days. You can restore your account anytime within these 30 days.',
          fontWeight: FontWeight.w400,fontSize: 14,color: AppColors.greyText,
          textAlign: TextAlign.center,
        ),

        AppButton(
            title: 'Yes,Delete Account',
            onTap: (){
              AppRoutes.pop();
            },
          bgColor: AppColors.redBorder,
          radius: const BorderRadius.all(Radius.circular(12)),

        ),

        AppButton(
          title: 'Cancel',
          onTap: (){
            AppRoutes.pop();
          },
          bgColor: Colors.transparent,
          textColor: AppColors.black,
          radius: const BorderRadius.all(Radius.circular(12)),
          border: Border.all(color: AppColors.black,width: 1),

        ),
      ],
    );
  }
}
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/auth/profile/view/profile_controllers.dart';
import 'package:banner_app/features/auth/profile/view/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../photo_edit/utils/app_icons_widget.dart';

class EditChangeNumber  extends ConsumerStatefulWidget{
  const EditChangeNumber({super.key});


  @override
  ConsumerState<EditChangeNumber> createState() => _EditChangeNumberState();

}

class _EditChangeNumberState extends ConsumerState<EditChangeNumber> {
  late final ProfileControllers controller;

  @override
  void initState() {
    super.initState();
    controller = ProfileControllers(ref, () => mounted);
  }


  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context){
    final state = ref.watch(profileProvider);
    final notifier = ref.read(profileProvider.notifier);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Saved Banner',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: Column(
        spacing: 10,
        children: [
          buildTextFieldWithHeading(
              title: 'Mobile Number',
              fieldWidget: AppTextField(
                hintText: 'Enter Mobile Number',

                textController: controller.numberController,
                suffixIcon:
                AppIconWidget(assetPath: AssetImages.lock).padRight(20),
                onChange: (v){},
                onSubmit: (v){},
              )
          ),
          buildTextFieldWithHeading(
              title: ' New Alternate  Number',
              fieldWidget: AppTextField(
                hintText: 'Enter Mobile Number',
                textController: controller.numberChangeController,
                onChange: (v){},
                onSubmit: (v){},
              )
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              AppIconWidget(assetPath: AssetImages.info,color: AppColors.greyText,),
              AppText(text: 'You can change again in 30 days.',color: AppColors.greyText,fontSize: 14,fontWeight: FontWeight.w400,),
            ],
          ),

          SizedBox(height: 20,),
          AppButton(
              title: 'Change Mobile Number',
              onTap: (){}
          ).pad()



        ],
      ).pad(),
    );
  }
}







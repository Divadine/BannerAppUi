

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_provider.dart';
import 'package:banner_app/features/order_form/widgets/stepper_widget.dart';
import 'package:banner_app/features/order_form/widgets/upload_ref_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThirdFormScreen  extends ConsumerStatefulWidget{
  const ThirdFormScreen({super.key});
  @override
  ConsumerState<ThirdFormScreen> createState() => _ThirdFormScreenState();

}

class _ThirdFormScreenState extends ConsumerState<ThirdFormScreen> {


  TextEditingController headingTextController = TextEditingController();
  TextEditingController messageTextController = TextEditingController();
  TextEditingController footerTextController = TextEditingController();
  TextEditingController instructionTextController = TextEditingController();
  TextEditingController refInstructionController = TextEditingController();
  @override
  Widget build(BuildContext context){
    final state = ref.watch(thirdFormProvider);
    final notifier = ref.read(thirdFormProvider.notifier);
    final hasPhoto = state.photo != null;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Order',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      
      body: SingleChildScrollView(
        child: Column(
          spacing: 20,
          crossAxisAlignment: .start,
          children: [
            StepperWidget(currentStep: 3,).pad(),
        
            AppText(text: 'Banner Content',fontWeight: FontWeight.w600,fontSize: 16,),
            buildTextFieldWithHeading(
                title: 'Main Heading',
                fieldWidget: AppTextField(
                    hintText: 'Enter your main heading',
                    textController: headingTextController,
                    onChange: (v) => notifier.mainHeading(v),
                    onSubmit: (v) {},
                ),
            ),
            buildTextFieldWithHeading(
              title: 'Greeting Message',
              fieldWidget: AppTextField(
                  hintText: 'Enter greeting message',
                  textController: messageTextController,
                  onChange: (v) => notifier.greetingMessage(v),
                  onSubmit: (v) {},
              ),
            ),
            buildTextFieldWithHeading(
              title: 'Main Heading',
              fieldWidget: AppTextField(
                  hintText: 'Enter your Footer text',
                  textController: footerTextController,
                  onChange:  (v) => notifier.footerText(v),
                  onSubmit: (v) {},
              ),
            ),
            buildTextFieldWithHeading(
              title: 'Design Instruction',
              fieldWidget: AppTextField(
                  hintText: 'Give Instruction about design',
                  textController: instructionTextController,
                  onChange: (v) => notifier.designInstruction(v),
                  onSubmit: (v) {},
              ),
            ),
        buildTextFieldWithHeading(
            title: 'Reference Image',
            fieldWidget: UploadRefImage(
              photo: state.photo,
              onUpload: notifier.pickImage,
                onRemove: notifier.removePhoto,
              onTapPhoto: () {  },
            ),
        ),

            if (hasPhoto)
              AppTextField(
                hintText: 'Enter reference instruction',
                textController: refInstructionController,
                maxLines: 2,
                onChange: notifier.refInstruction,
                onSubmit: (v) {},
              ),

            AppButton(
                title: 'Next',
                onTap: (){
                  AppRoutes.pushNamed(AppRoutes.fourthFormScreen);
                }
            ).pad()

        
          ],
        ).pad(10),
      ),
    );
  }
}
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/order_form/view/fourthform/fourth_form_provider.dart';
import 'package:banner_app/features/order_form/view/fourthform/fourth_form_state.dart';
import 'package:banner_app/features/order_form/view/order_detail/editdetails/widgets/bulletpoints.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_provider.dart';
import 'package:banner_app/features/order_form/widgets/person_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditDetailsCorrectionScreen  extends ConsumerStatefulWidget{
  const EditDetailsCorrectionScreen({super.key});


  @override
  ConsumerState<EditDetailsCorrectionScreen> createState() => _EditDetailsCorrectionScreenState();

}

class _EditDetailsCorrectionScreenState extends ConsumerState<EditDetailsCorrectionScreen> {

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(fourthFormProvider);
    final form = ref.read(thirdFormProvider.notifier);
    final notifier = ref.read(fourthFormProvider.notifier).validEntries;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Details Correction',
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
          children: [
            Column(
              crossAxisAlignment: .start,
              spacing: 10,
              children: [
                AppText(
                  text: 'Banner Details Correction',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                AppText(
                    text: 'Some banner details need to be corrected before we can proceed',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greyText
                ).padLeft(20),

                AppText(
                    text: 'Notes',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    bulletText('Reference Image quality are very low'),
                    bulletText('3rd Person Image is blur'),
                    bulletText('not Understand reference Image text'),
                  ],
                ).padLeft(20),


                buildTextFieldWithHeading(
                    title: 'Footer Text',
                    errorText: 'kindly correct spelling mistakes',
                    errorTextColor: Colors.deepOrange,
                    fieldWidget: AppTextField(
                        hintText: '',
                        textController: TextEditingController(),
                        onChange: (v) => form.mainHeading(v),
                        onSubmit: (v){},
                    )
                ),


                AppText(text: 'Banner Photos',fontWeight: FontWeight.w600,fontSize: 16,),
                ...notifier.map(
                      (e) => PersonCard(
                    entry: e,
                    showDelete: false,
                  ),
                ),



              ],
            ).pad(),

          ],
        ),

      ),
      bottomNavigationBar:
      AppButton(
          title: 'Edit Details',
          onTap: (){},
        radius: BorderRadius.circular(12),

      ).pad(10),
    );
  }
}
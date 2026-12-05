import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_dropdown_field.dart';
import 'package:banner_app/core/shared_widgets/app_multi_dropdown_field.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/order_form/data/second_form_data.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:banner_app/features/order_form/widgets/stepper_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecondFormScreen  extends ConsumerStatefulWidget{
  const SecondFormScreen({super.key});


  @override
  ConsumerState<SecondFormScreen> createState() => _SecondFormScreenState();

}

class _SecondFormScreenState extends ConsumerState<SecondFormScreen> {


  @override
  Widget build(BuildContext context) {

    final state = ref.watch(secondFormProvider);
    final notifier = ref.read(secondFormProvider.notifier);
    final canProceed = state.isValid;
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
            SizedBox(),
            StepperWidget(currentStep: 2,),
            AppText(text: 'Banner information',fontSize: 16,fontWeight: FontWeight.w600,),
        
            buildTextFieldWithHeading(
              isRequired: true,
                title: 'Delivery Priority',
                errorText: state.showErrors ? state.priorityError : null,
                fieldWidget: AppDropdownField(
                      value: state.priority,
                    hintText: '',
                    items: BannerOptions.priorities,
                    itemLabel: (v) => v,
                    onChanged: (v) => notifier.selectedPriority(v)
                )
            ),
        
            buildTextFieldWithHeading(
                title: 'Additional Format',

                fieldWidget: AppMultiDropdownField(
                    values: state.additionalFormats,
                    items: BannerOptions.additionalFormats,
                    hintText: '',
                    itemLabel: (e) =>e,
                    onChanged: (v) => notifier.selectedAdditionalFormats(v),
                )
            ),
            buildTextFieldWithHeading(
                isRequired: true,

                title: 'File Format',
                errorText: state.showErrors ? state.fileFormatError : null,
                fieldWidget: AppMultiDropdownField(
                    values: state.fileFormats,
                    items: BannerOptions.fileFormats,
                    hintText: '',
                    itemLabel: (f) => f,
                    onChanged: (v) => notifier.selectedFileFormats(v),
                )
            ),
        
            buildTextFieldWithHeading(
                isRequired: true,
                title: 'Banner Size',
                errorText: state.showErrors ? state.bannerSizeError : null,
                fieldWidget: AppDropdownField(
                    value: state.bannerSize,
                    hintText: '',
                    items: BannerOptions.bannerSizes,
                    itemLabel: (v) => v,
                    onChanged: notifier.selectedBannerSize
                )
            ),
        
            buildTextFieldWithHeading(
                isRequired: true,
                title: 'Estimated Delivery time',
              errorText: state.showErrors ? state.deliveryTimeError : null,
                fieldWidget: AppDropdownField(
                    value: state.deliveryTime,
                    hintText: '',
                    items: BannerOptions.deliveryTime,
                    itemLabel: (v) => v,
                    onChanged: notifier.selectedDeliveryTime,
                ),
            ),
        
            // SizedBox(height: 10,),
            AppButton(
              title: 'Next',
              onTap: (){
                if (notifier.validate()){
                  AppRoutes.pushNamed(AppRoutes.thirdFormScreen);
                }

              },
              bgColor:canProceed?  AppColors.button : AppColors.button.withAlpha(200),
              radius: BorderRadius.circular(12),
        
            )
          ],
        ).pad(),
      ),
    );
  }

}
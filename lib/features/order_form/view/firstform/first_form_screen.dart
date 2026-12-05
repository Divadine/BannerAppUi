
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_container.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/order_form/view/stepper_provider.dart';
import 'package:banner_app/features/order_form/widgets/image_data_widget.dart';
import 'package:banner_app/features/order_form/widgets/stepper_widget.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:banner_app/features/upload/widgets/uploaded_banner_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'first_form_provider.dart';

class FirstFormScreen extends ConsumerStatefulWidget {
  final BannerModel? banner;
  const FirstFormScreen({super.key,  this.banner});

  @override
  ConsumerState<FirstFormScreen> createState() => _FirstFormScreenState();
}

class _FirstFormScreenState extends ConsumerState<FirstFormScreen> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController alternateMobileController = TextEditingController();
  TextEditingController mailController = TextEditingController();

  // @override
  // void initState(){
  //   super.initState();
  //   final s = ref.read(firstFormProvider);
  //   // FirstFormScreen initState-la
  //   // Future.microtask(() =>
  //   // ref.read(selectedBannerProvider.notifier).state = widget.banner);
  //   // nameController.text = s.name;
  //   // mobileController.text = s.mobileNumber;
  //   // alternateMobileController.text = s.alternateMobileNumber;
  //   // mailController.text = s.email;
  // }

  @override
  void dispose(){
    nameController.dispose();
    mobileController.dispose();
    alternateMobileController.dispose();
    mailController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context){
    final step = ref.watch(orderStepProvider);
    final notifier = ref.watch(firstFormProvider.notifier);
    final canProceed = ref.watch(firstFormProvider).isValid;
    final photo = ref.watch(customPhotoProvider);
    final banner = widget.banner ?? ref.watch(selectedBannerProvider);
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

      body: Form(
        key: _formKey,
        child: Column(

          crossAxisAlignment: .start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  spacing: 10,
                  children: [
                    StepperWidget(currentStep: step,),

                    // top card
                    if (photo != null)
                      UploadedBannerCard(photo: photo)
                    else
                      if (banner != null)
                        ImageDataWidget(banner: banner),

                    AppText(text: 'Personal Details',fontSize: 16,fontWeight: FontWeight.w600,),

                    buildTextFieldWithHeading(
                        title: 'Name',
                        fieldWidget: AppTextField(
                            validator:(v) =>  AppUtils.validateName(v),
                            hintText: '',
                            textController: nameController,
                            onChange:notifier.setName ,
                            onSubmit: (v){}
                        )
                    ),

                    buildTextFieldWithHeading(
                        title: 'Mobile',
                        fieldWidget: AppTextField(
                          hintText: '',
                          textController: mobileController,
                          keyboardType: TextInputType.phone,
                          validator:(v) =>  AppUtils.validateMobileNumber(v),
                          onChange: notifier.setMobile,
                          onSubmit: (v){},
                          suffixIcon: AppIconWidget(assetPath: AssetImages.lock,).padRight(15),
                        )
                    ),
                    buildTextFieldWithHeading(
                        title: 'Alternate Mobile Number',
                        fieldWidget: AppTextField(
                            keyboardType: TextInputType.phone,
                            hintText: '',
                            textController: alternateMobileController,
                            onChange: notifier.setAlternateMobile,
                            onSubmit: (v){},
                            //validator:(v) =>  AppUtils.validateMobileNumber(v),
                            suffixIcon: AppContainer(
                              widget:Center(child: AppText(text: 'Change',color: AppColors.white,)),
                              bgColor: AppColors.button,
                              height: 45,
                              width: 60,
                              color: AppColors.textFieldBorder,
                            ).padRight(15)
                        )
                    ),
                    buildTextFieldWithHeading(
                        title: 'Email',
                        fieldWidget: AppTextField(
                          hintText: '',
                          validator:(v) =>  AppUtils.validateEmail(v),
                          textController: mailController,
                          onChange:notifier.setEmail,
                          onSubmit: (v){},
                          suffixIcon: AppIconWidget(assetPath: AssetImages.lock,).padRight(15),
                        )
                    ),

                    SizedBox(height: 10,),
                  ],
                ),
              ),
            ),


            AppButton(
                title: 'Next',
                onTap: (){
                  if (!(_formKey.currentState?.validate() ?? false)) return;
                  AppRoutes.pushNamed(AppRoutes.secondFormScreen);
                },
              bgColor: canProceed ?  AppColors.button : AppColors.button.withAlpha(200),
            )


          ],
        ).pad(15),
      ),
    );
  }
}
import 'dart:io';
import 'package:banner_app/core/constants/enum/verification_type.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_container.dart';
import 'package:banner_app/core/shared_widgets/app_dropdown_field.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';

import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/features/auth/profile/data/location_data.dart';
import 'package:banner_app/features/auth/profile/view/profile_controllers.dart';
import 'package:banner_app/features/auth/profile/view/profile_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';



class ProfileScreen extends ConsumerStatefulWidget {
  final bool isFromEdit;
  const ProfileScreen({super.key, required this.isFromEdit});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {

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
  Widget build(BuildContext context) {
    final state = ref.watch(profileProvider);
    final notifier = ref.read(profileProvider.notifier);
    return PopScope(
      canPop: true,
     onPopInvokedWithResult: ((didPop, result) {
       if (didPop) {
         controller.clearAllProfileData();
       }
     }),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar(
          title: 'Set Your Profile',
          titleColor: AppColors.white,
          leadingSvg: AssetImages.backButton,
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomLeft,
              colors: [
                AppColors.loginGr1,
                AppColors.loginGr2
              ]),
        ),
      
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              spacing: 15,
              children: [
                Column(
                  spacing: 10,
                  children: [
                    GestureDetector(
                      onTap: controller.imagePick,
                      child: Stack(
                          children: [
                            Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.greyColor,
                              ),
                              child: ClipOval(
                                child: state.selectedImage != null
                                    ? Image.file(
                                  File(state.selectedImage!.path),
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                )
                                    : Center(
                                  child: AppIconWidget(
                                    assetPath: AssetImages.cameraProfile,
                                  ),
                                ),
                              ),
      
                            ),
                            Positioned(
                                right: 8,
                                bottom: 0,
                                child: GestureDetector(
                                    onTap: controller.imagePick,
                                    child: AppIconWidget(assetPath: AssetImages.editProfilePhoto,size: 25,)))
      
                          ]
      
                      ),
                    ),
                    AppText(text: 'Upload your Photo')
                  ],
                ),
                buildTextFieldWithHeading(
                    title: 'Name',
                    fieldWidget: AppTextField(
                        hintText: 'Enter your Name',
                        readOnly: true,
                        textController: controller.nameController,
                        onChange: (v){},
                        onSubmit: (v){}
                    )
                ),
      
                buildTextFieldWithHeading(
                    title: 'Mobile Number',
                    fieldWidget: AppTextField(
                      hintText: 'Enter Mobile Number',
                      //readOnly: true,
                      textController: controller.numberController,
                      suffixIcon: widget.isFromEdit ?
                      GestureDetector(
                        onTap:widget.isFromEdit ? controller.mobileNumberChange: state.number.isEmpty ? null : controller.mobileNumberChange,
                        child: AppContainer(
                            color: AppColors.textFieldBorder,
                            bgColor: state.isMobileNumberChanged ?AppColors.greyText : AppColors.button,
                            width: 70,
                            height: 40,
                            widget: Center(child: AppText(text:state.isMobileNumberChanged ? '': 'Change',fontSize: 16, fontWeight: FontWeight.w400,textAlign: TextAlign.center,color: AppColors.white,))
                        ).padRight(20),
                      ) : AppIconWidget(assetPath: AssetImages.lock).padRight(20),
                      onChange: (v){},
                      onSubmit: (v){},
                    )
                ),

                Row(
                  spacing: 8,
                  children: [
                    AppIconWidget(assetPath: AssetImages.info,color: AppColors.greyText,),
                    AppText(text: 'You can change again in 30 days.',color: AppColors.greyText,fontSize: 14,fontWeight: FontWeight.w400,),
                  ],
                ),
                buildTextFieldWithHeading(
                    title: 'Alternate Mobile Number(Optional)',
                    fieldWidget: AppTextField(
                        hintText: 'Enter Mobile Number',
                        readOnly: state.isAlternateNumberVerified? true : false,
                        textController: controller.alternateNumberController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        suffixIcon: GestureDetector(
                          onTap:widget.isFromEdit ? controller.verifyAlternateNumber :state.isAlternateNumberVerified ? null : controller.verifyAlternateNumber,
                          child: AppContainer(
                              color: AppColors.textFieldBorder,
                              bgColor:widget.isFromEdit ?AppColors.button : state.isAlternateNumberVerified ? AppColors.greenColor:AppColors.button ,
                              width: 70,
                              height: 40,
                              widget: widget.isFromEdit ? Center(child: AppText(text: 'Change',fontSize: 16, fontWeight: FontWeight.w400,textAlign: TextAlign.center,color: AppColors.white,))
                             : Center(child: AppText(text: state.isAlternateNumberVerified ? 'Verified' : 'verify',fontSize: 16, fontWeight: FontWeight.w400,textAlign: TextAlign.center,color: AppColors.white,))
                          ).padRight(20),
                        ),
      
                        onChange: (v){},
                        onSubmit: (v){}
                    )
                ),

                Row(
                  spacing: 8,
                  children: [
                    AppIconWidget(assetPath: AssetImages.info,color: AppColors.greyText,),
                    AppText(text: 'You can change again in 30 days.',color: AppColors.greyText,fontSize: 14,fontWeight: FontWeight.w400,),
                  ],
                ),
                buildTextFieldWithHeading(
                    title: 'Email',
                    fieldWidget: AppTextField(
                        hintText: 'Enter Email',
                        textController: controller.mailController,
                        readOnly: state.isMailVerified ? true : false,
                        suffixIcon: GestureDetector(
                          onTap: widget.isFromEdit ?controller.mailVerify :  state.isMailVerified ? null : controller.mailVerify,
                          child: AppContainer(
                              color: AppColors.textFieldBorder,
                              bgColor: widget.isFromEdit ?AppColors.button :state.isMailVerified ?AppColors.greenColor : AppColors.button,
                              width: 70,
                              height: 40,
                              widget: widget.isFromEdit ? Center(child: AppText(text: 'Change',fontSize: 16, fontWeight: FontWeight.w400,textAlign: TextAlign.center,color: AppColors.white,))
                               : Center(child: AppText(text:state.isMailVerified ? 'Verified' : 'verify',fontSize: 16, fontWeight: FontWeight.w400,textAlign: TextAlign.center,color: AppColors.white,))
                          ).padRight(20),
                        ),
      
      
                        onChange: (v){},
                        onSubmit: (v){}
                    )
                ),

                Row(
                  spacing: 8,
                  children: [
                    AppIconWidget(assetPath: AssetImages.info,color: AppColors.greyText,),
                    AppText(text: 'You can change again in 30 days.',color: AppColors.greyText,fontSize: 14,fontWeight: FontWeight.w400,),
                  ],
                ),
                AppContainer(
                    color: AppColors.textFieldBorder,
      
                    widget: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
      
                      children: [
                        AppText(text: 'Location',fontWeight: FontWeight.w600,fontSize: 14,color: AppColors.black,).pad(),
                        buildTextFieldWithHeading(
                          title: 'State',
                          fieldWidget: AppDropdownField(
                              value: state.selectedState,
                              hintText: 'Select State',
                              items: LocationData().states(),
                              itemLabel: (v) => v,
                              onChanged: (v){
                                if(v != null) {
                                  notifier.stateSelection(v);
                                }
                              }
                          ),
                        ).pad(),
      
                        buildTextFieldWithHeading(
                          title: 'City',
                          fieldWidget: AppDropdownField(
                              value: state.selectedCity,
                              hintText: 'Select City',
                              items:LocationData.citiesOf(state.selectedState),
                              itemLabel: (v) => v,
                              onChanged: (v){
                                if(v != null) {
                                  notifier.citySelection(v);
                                }
                              }
                          ),
                        ).pad(),
                      ],
                    )
                ),
      
                AppButton(
                    title: 'Continue',
                    radius: BorderRadius.circular(16),
                    onTap: controller.submit,
                ),
              ],
            ).pad(10),
          ),
        ),
      ),
    );
  }
}

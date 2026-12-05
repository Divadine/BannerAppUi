import 'dart:io';

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/upload/view/upload_module_controller.dart';
import 'package:banner_app/features/upload/view/upload_module_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'custom_phot_notifier.dart';

class PreviewScreenWithPhoto  extends ConsumerStatefulWidget{
  final String photo;
  const PreviewScreenWithPhoto({super.key, required this.photo});


  @override
  ConsumerState<PreviewScreenWithPhoto> createState() => _PreviewScreenWithPhotoState();

}

class _PreviewScreenWithPhotoState extends ConsumerState<PreviewScreenWithPhoto> {

  // late final  UploadModuleController controller;
  late final controller = UploadModuleController(ref, () => mounted);
  late String photo = widget.photo;


  Future<void> _retake() async {
    final res = await controller.retakePhoto();
    if (!mounted || res == null) return;
    setState(() => photo = res);
  }

  void _usePhoto() {
    ref.read(customPhotoProvider.notifier).set(photo);
    ref.invalidate(selectedBannerProvider);
    AppRoutes.pushNamed(AppRoutes.firstFormScreen);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Preview Photo',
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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Center(
            child: Image.file(
              File(photo),
              height: 200,
              width: double.infinity,
              alignment: Alignment.center,
              fit: BoxFit.cover,
            ),
          ).pad(),
          //AppCachedNetworkImage(imageUrl: widget.photo,height: 200,width: double.infinity,),
          //SizedBox(height: 100,),
          const Spacer(),
          AppButton(
            border: Border.all(color: AppColors.button,width: 1.5),
              bgColor: AppColors.white,
              title: 'Retake Photo',
              textColor: AppColors.button,
              onTap: _retake,
            prefixIcon: AssetImages.retake,
          ).pad(),


          AppButton(
              title: 'Use this Photo',
              onTap:_usePhoto,

            icon: AssetImages.arrowForwardd,
            iconColor: AppColors.white,
            size: 20,
          ).pad(),



        ],
      ),
    );
  }
}
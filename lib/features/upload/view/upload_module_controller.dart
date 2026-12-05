import 'dart:io';

import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/upload/data/enum/enum_method.dart';
import 'package:banner_app/features/upload/view/upload_module_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'custom_phot_notifier.dart';

class UploadModuleController {
  UploadModuleController(this.ref, this.isMounted);

  final WidgetRef ref;
  final bool Function() isMounted;
  final bool _picking = false;

  void onFillFormTap(){
    ref.read(uploadModuleProvider.notifier).selectMethod(UploadMethod.form);

    ref.read(customPhotoProvider.notifier).clear();
    ref.invalidate(selectedBannerProvider);

    AppRoutes.pushNamed(AppRoutes.firstFormScreen);
  }

  Future<String?> galleyTap() async {
    ref.read(uploadModuleProvider.notifier).selectMethod(UploadMethod.gallery);
   final picker = ImagePicker();
   final photo = await picker.pickImage(source: ImageSource.gallery, );
   if(photo == null) return null;
   return photo.path;
  }

  Future<String?>  cameraPicker() async{
    ref.read(uploadModuleProvider.notifier).selectMethod(UploadMethod.camera);

    final picker = ImagePicker();
    final photo = await picker.pickImage(source: ImageSource.camera);
    if(photo == null) return null ;
    return photo.path;
  }

  Future<String?> retakePhoto() async {
    final method = ref.read(uploadModuleProvider);

    debugPrint('Selected Method: $method');

    if (method == UploadMethod.camera) {
      return cameraPicker();
    }

    return galleyTap();
  }
}
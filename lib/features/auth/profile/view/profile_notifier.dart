
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/features/auth/login/view/login_provider.dart';
import 'package:banner_app/features/auth/profile/view/profile_state.dart';
import 'package:banner_app/features/auth/signup/view/signup_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class ProfileNotifier  extends Notifier<ProfileState>{

  @override
  ProfileState build(){
    final signup = ref.read(signInProvider);
    debugPrint('Signup Name: ${signup.name}');
    debugPrint('Signup Number: ${signup.number}');
    return ProfileState(name: signup.name, number: signup.number);


  }
  void mobileNumberVerify(String number){
    state = state.copyWith(number:number, );
  }

  void alternateNumberVerify(String number){
    state = state.copyWith(alternateNumber:number,isAlternateNumberVerified: true );
  }

  void mailVerify(String mail){
    state = state.copyWith(mail:mail,isMailVerified: true );
  }

  void setImage(XFile? image){
    state = state.copyWith(selectedImage: image);
  }

  void stateSelection(String selectedValue){
    state = state.copyWith(selectedState: selectedValue,clearCity: true);
  }


  void citySelection(String city){
    state = state.copyWith(selectedCity: city);
  }

  Future<bool> submit() async {
    final s = state;

    if (s.name.trim().isEmpty) {
      AppSnackBar.show(context: AppUtils.navigatorKey.currentContext!, message: 'Name is missing');
      return false;
    }
    if (s.number.isEmpty) {
      AppSnackBar.show(context: AppUtils.navigatorKey.currentContext!, message: 'Mobile number is missing');


      return false;
    }
    if (s.mail!.trim().isEmpty || !s.isMailVerified) {
      AppSnackBar.show(context: AppUtils.navigatorKey.currentContext!, message: 'Please verify your email');

      return false;
    }
    if (s.selectedState == null) {
      AppSnackBar.show(context: AppUtils.navigatorKey.currentContext!, message: 'Please select your state');

      return false;
    }
    if (s.selectedCity == null) {
      AppSnackBar.show(context: AppUtils.navigatorKey.currentContext!, message: 'Please select your city');

      return false;
    }

    // await repository.saveProfile(...);
    return true;
  }

  void clearProfileData() {
    state = ProfileState(
      name: state.name,
      number: state.number,
    );
  }
}
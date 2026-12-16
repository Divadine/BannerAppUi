
import 'package:banner_app/features/auth/signup/view/signup_state.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupNotifier  extends Notifier<SignupState>{

  @override
  SignupState build(){
    return SignupState();
  }

  void onNumberType(String number) {
    state = state.copyWith(number: number, clearNumberError: true);
  }

  void onNameType(String name) {
    state = state.copyWith(name: name, clearNameError: true);
  }
  Future<bool> signUp() async {

    final nameError = AppUtils.validateName(state.name.trim());
    final value = state.number.trim();

    String? numberError;

    if(value.isEmpty){
      numberError = 'Please enter email or mobile number';
    }else if(value.contains('@')){
      numberError = AppUtils.validateEmail(value);
    }else{
      numberError = AppUtils.validateMobileNumber(value);
    }

    state = state.copyWith(nameError: nameError, numberError: numberError);

    if(nameError != null || numberError != null){
      return false;
    }

    return true;

  }
}
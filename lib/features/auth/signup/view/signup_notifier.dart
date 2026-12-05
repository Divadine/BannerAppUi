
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
    final number = AppUtils.validateMobileNumber(state.number);
    final name = AppUtils.validateName(state.name);

    state = state.copyWith(numberError: number, nameError: name);

    if (number != null || name != null) {
      return false;
    }
    return true;
  }
}
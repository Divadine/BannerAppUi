
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'login_state.dart';

class LoginNotifier  extends Notifier<LoginState>{
  
  @override
  LoginState build(){
    return LoginState();
  }

  void onNumberType(String number) {
    state = state.copyWith(number: number, clearError: true);
  }

  Future<bool> login() async {
    final error = AppUtils.validateMobileNumber(state.number);
    if(error != null) {
      state = state.copyWith(errorText: error);
      return false;
    }
    return true;
  }



}
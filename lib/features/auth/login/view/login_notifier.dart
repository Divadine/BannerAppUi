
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

    final value = state.number.trim();

    if(value.isEmpty){
      state = state.copyWith(errorText: 'Please enter a number');
      return false;
    }

    String? error;
    
    if(value.contains('@')){
      error = AppUtils.validateEmail(value);
    }else{
      error = AppUtils.validateMobileNumber(value);
    }

    if(error != null){
      state = state.copyWith(errorText: error);
      return false;
    }

    state = state.copyWith(clearError: true);

    return true;

  }



}
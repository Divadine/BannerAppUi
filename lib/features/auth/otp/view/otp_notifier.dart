
import 'dart:async';

import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/features/auth/otp/view/otp_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpNotifier  extends Notifier<OtpState>{

  Timer? timer;

  @override
  OtpState build() {
    ref.onDispose(() => timer?.cancel());
    runTimer();
    return  OtpState();

  }

  void onOtpChange(String otp){
    state = state.copyWith(otp: otp,clearError: true,hasError: false);
  }

  Future<bool> verifyOtp() async {

    final validated =  AppUtils.validateOtp(state.otp);
    if(validated != null) {
      state = state.copyWith(hasError: true);
      return false;
    }

    return true;
  }

  void runTimer(){
    timer?.cancel();


     timer =  Timer.periodic(Duration(seconds: 1), (t){
      if(state.seconds <= 1){
        t.cancel();
        state = state.copyWith(seconds: 0);
      }else{
        state = state.copyWith(seconds: state.seconds - 1);
      }
    });
  }

  void startTimer() {
    state = state.copyWith(seconds: 30);
    runTimer();
  }
  void onResend(){
    state = state.copyWith(otp: '',clearError: true,hasError: false,);
    startTimer();
  }

}
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/features/auth/login/view/login_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'otp_provider.dart';

class OtpControllers {

  OtpControllers(this.ref, this._isMounted);

  final  WidgetRef ref;
  final bool Function() _isMounted;

 String get phone => ref.read(loginProvider).number;

  String getMaskedPhone (){
    final number = phone;
    if(number.length < 4) return phone;
    return '+91 ******${number.substring(number.length - 4)}';
  }


  void onChange(String value){
    ref.read(otpProvider.notifier).onOtpChange(value);
  }

  void onReSendOtp(){
    ref.read(otpProvider.notifier).onResend();
  }

  Future<void> onContinue() async {
    final res = await ref.read(otpProvider.notifier).verifyOtp();
    if(res && _isMounted()){
      AppRoutes.pushNamed(AppRoutes.profileScreen);
    }
  }

}
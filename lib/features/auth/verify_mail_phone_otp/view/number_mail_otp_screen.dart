import 'package:banner_app/core/constants/enum/verification_type.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/auth/otp/widgets/otp_widgets.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'number_mail_controller.dart';
import 'number_mail_provider.dart';


class NumberVerifyOtpScreen extends ConsumerStatefulWidget {
  final OTPType type;
  final String maskedValue;
  const NumberVerifyOtpScreen({super.key, required this.type, required this.maskedValue});

  @override
  ConsumerState<NumberVerifyOtpScreen> createState() => _NumberVerifyOtpScreenState();
}

class _NumberVerifyOtpScreenState extends ConsumerState<NumberVerifyOtpScreen> {

  late final VerifyOtpController controller;
  // String otp = '';
  // Timer? timer;
  // int seconds = 30;

  @override
  void initState() {
    super.initState();
     controller = VerifyOtpController(
      ref,
          () => mounted,
      widget.type,
      widget.maskedValue,
    );
  }
  @override
  void dispose() {

    super.dispose();
  }
  //
  // void startTimer(){
  //   timer?.cancel();
  //   seconds = 30;
  //   timer = Timer.periodic(
  //       Duration(seconds: 1),
  //           (time){
  //         if(!mounted) return;
  //
  //         if(seconds <=1){
  //           time.cancel();
  //           setState(() {
  //             seconds = 0;
  //           });
  //         }else{
  //           setState(() {
  //             seconds--;
  //           });
  //         }
  //       }
  //   );
  // }
  //
  // String maskPhone(String phone) {
  //   if(phone.length < 4) return phone ;
  //   return '+91 ******${phone.substring(phone.length - 4)}';
  // }
  //
  // String emailMask(String mail){
  //   final splitPart = mail.split('@');
  //   if (splitPart.length != 2 || splitPart[0].isEmpty) return mail;
  //   final firstName = splitPart[0];
  //   final lastPart = splitPart[1];
  //
  //
  //   return '$firstName****@$lastPart';
  //
  //
  // }
  //
  // String mailMask(String mail) {
  //   final splitPart = mail.split('@');
  //   if (splitPart.length != 2 || splitPart[0].isEmpty) return mail;
  //   final firstName = splitPart[0];
  //   final domain = splitPart[1];
  //
  //   if (firstName.length <= 3) return '${firstName[0]}***@$domain';
  //
  //   return '${firstName[0]}***${firstName.substring(firstName.length - 2)}@$domain';
  // }
  //
  // String getValueMask(){
  //   if(widget.type == OTPType.mobile) {
  //     return maskPhone(widget.maskedValue);
  //   }else{
  //     return mailMask(widget.maskedValue);
  //   }
  //
  // }
  //
  // void verifyOtp() {
  //   if (otp.length != 4) {
  //     return;
  //   }
  //   AppRoutes.pop(true);
  // }
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(verifyOtpProvider);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Verify ${widget.type.name}',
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


      body:SafeArea(
        child: SingleChildScrollView(
          child: Column(
            spacing: 15,
            children: [
              const SizedBox(height: 30,),
              OtpWidget(
                type:  widget.type,
                maskedValue: controller.maskedValue,
                onResend: controller.onResend,
                resendSeconds: state.seconds,
                onChanged: controller.onChange,
              ),
              const SizedBox(height: 20,),
              AppButton(
                title: 'Continue',
                radius: BorderRadius.circular(16),
                bgColor: state.isComplete ? AppColors.primaryButton : AppColors.textFieldBorder,
                onTap: controller.onContinue,
              ).pad(20)
            ],
          ),
        ),
      ) ,
    );
  }
}

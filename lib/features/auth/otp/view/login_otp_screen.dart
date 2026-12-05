import 'package:banner_app/core/constants/enum/verification_type.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/features/auth/otp/widgets/otp_widgets.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/features/auth/otp/view/otp_controllers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'otp_provider.dart';

class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  late final OtpControllers controller;

  @override
  void initState() {
    super.initState();
    controller = OtpControllers(ref, () => mounted);
  }

  @override
  void dispose() {

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final state = ref.watch(otpProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SingleChildScrollView(
          child: Column(

            children: [
              Container(
                width: double.infinity,
                height: size.height * 0.45,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.loginGr1,
                      AppColors.loginGr2
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          AppText(
                            text: 'Welcome to Banner',fontWeight: FontWeight.w600,fontSize: 24,color: AppColors.white,
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => Navigator.of(context).pop(),
                              child: AppIconWidget(assetPath: AssetImages.backButton).padLeft(10).padBottom(30),
                            ),
                          ),                        ],
                      ),

                      const SizedBox(height: 12),
                      const AppText(
                        text:'Sign in to create your perfect banner.',
                        color: Colors.white, fontSize: 15,fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                          child: AppIconWidget(
                            assetPath: AssetImages.otpPicture,
                            fit: BoxFit.contain,
                          )
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30,),

              OtpWidget(
                hasError: state.hasError,
                type: OTPType.mobile,
                maskedValue:controller.getMaskedPhone(),
                onChanged: controller.onChange,
                onResend:controller.onReSendOtp,
                resendSeconds: state.seconds ?? 0,
              ),



              const SizedBox(height: 15),
              AppButton(
                  radius: BorderRadius.circular(16),
                  title: 'Continue',
                  bgColor: state.isComplete  ? AppColors.primaryButton : AppColors.textFieldBorder,
                  onTap: (){
                    AppRoutes.pushNamed(AppRoutes.profileScreen);
                  }
              ).pad(15)

            ],
          ),
        ),

      ),
    );
  }
}

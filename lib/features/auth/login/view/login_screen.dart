
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/shared_widgets/auth_change_text.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'login_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {

  TextEditingController numberController = TextEditingController();
  String? errorText;

  @override
  Widget build(BuildContext context) {
    final login = ref.watch(loginProvider);
   final  loginRead = ref.read(loginProvider.notifier);
    final size = MediaQuery.of(context).size;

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
                      AppText(
                        text: 'Welcome to Banner',fontWeight: FontWeight.w600,fontSize: 24,color: AppColors.white,
                      ),

                      const SizedBox(height: 12),
                      const AppText(
                        text:'Sign in to create your perfect banner.',
                        color: Colors.white, fontSize: 15,fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                          child: AppIconWidget(
                            assetPath: AssetImages.loginPicture,
                            fit: BoxFit.contain,
                          )
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20,),
              //forms
              buildTextFieldWithHeading(
                  title: 'Email or Mobile Number',
                  errorText: login.errorText,
                  fieldWidget: AppTextField(
                    hintText: 'Enter email or mobile number',
                    textController: numberController,
                    onSubmit: (_) => {},
                    onChange: loginRead.onNumberType,
                    textInputType: TextInputType.phone,
                    maxLength: 10,
                    //validator: (v) => AppUtils.validateMobileNumber(v),
                  )
              ).pad(15),

              SizedBox(height: 20,),
              AppButton(
                radius: BorderRadius.circular(16),
                title: 'Login',
                onTap:submit
              ).pad(15),



              AuthChangeText(
                text1: "By continuing, you agree to our",
                tappableText: 'Terms & Privacy Policy',
                onTap: () async {
                  //await AppRoutes.pushNamed(AppRoutes.loginScreen);
                  if (!mounted) return;
                },
              ),

              const SizedBox(height: 100,),

              Align(
                alignment: Alignment.center,
                child: AuthChangeText(
                  text1: "Don’t have an account?",
                  tappableText: 'Create Account',
                  onTap: () async {
                    await AppRoutes.pushNamed(AppRoutes.signUpScreen);
                    if (!mounted) return;
                  },
                ),
              ),
            ],
          ),
        ),

      ),

    );


  }

  Future<void> submit() async {
    final ok = await ref.read(loginProvider.notifier).login();
    if (ok && context.mounted) {
      AppRoutes.pushNamed(AppRoutes.otpScreen);
    }
  }
}

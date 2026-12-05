
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/shared_widgets/auth_change_text.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/auth/signup/view/signup_provider.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {

  TextEditingController numberController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  String? errorText;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final signUp = ref.watch(signInProvider);
    final signUpRead = ref.read(signInProvider.notifier);
    return Scaffold(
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
                title: 'Name',
                errorText: signUp.nameError,
                fieldWidget: AppTextField(
                  hintText: 'Enter your name',
                  textController: nameController,
                  onSubmit: (v){},
                  onChange:signUpRead.onNameType,


                )
            ).pad(10),
            buildTextFieldWithHeading(
                title: 'Email or Mobile Number',
                errorText: signUp.numberError,
                fieldWidget: AppTextField(
                  hintText: 'Enter email or mobile number',
                  textController: numberController,
                  onSubmit: (v){},
                  onChange: signUpRead.onNumberType,
                  textInputType: TextInputType.phone,
                  maxLength: 10,

                )
            ).pad(10),

            AppButton(
              radius: BorderRadius.circular(16),
              title: 'Sign In',
              onTap: submit,
            ).pad(16),



            AuthChangeText(
              text1: "By continuing, you agree to our",
              tappableText: 'Terms & Privacy Policy',
              onTap: () async {

                if (!mounted) return;
              },
            ),


            const SizedBox(height: 60,),
            Align(
              alignment: Alignment.center,
              child: AuthChangeText(
                text1: "Already have an account?",
                tappableText: 'Sign In',
                onTap: () async {
                  await AppRoutes.pushNamed(AppRoutes.loginScreen);
                  if (!mounted) return;
                },
              ),
            ),
          ],
        ),
      ),



    );
  }

  Future<void> submit() async {
    final result = await ref.read(signInProvider.notifier).signUp();
    if (result && context.mounted){
      AppRoutes.pushNamed(AppRoutes.otpScreen);
    }
  }

}

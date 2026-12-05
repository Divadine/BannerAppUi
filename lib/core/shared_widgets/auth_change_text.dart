import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class AuthChangeText extends StatelessWidget {
  final String text1;
  final String tappableText;
  final String? text2;
  final String? tappableText2;

  final void Function() onTap;
  final void Function()? onTap2;
  final Color? fadeColor;

  const AuthChangeText({
    super.key,
    required this.text1,
    required this.tappableText,
    required this.onTap,
    this.fadeColor,
    this.text2,
    this.tappableText2, this.onTap2,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style:  TextStyle(color: AppColors.black, fontSize: AppUtils.isTab ? 18 : 14),
        children: [
          TextSpan(text: text1, style: TextStyle(fontSize:AppUtils.isTab ? 18 : 14)),
          TextSpan(
            text: '  $tappableText',
            style: TextStyle(color: fadeColor ?? AppColors.primaryButton, fontSize: AppUtils.isTab ? 18 : 14,fontWeight: FontWeight.w400,),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
          if (text2 != null)
            TextSpan(text: text2, style: TextStyle(fontSize: AppUtils.isTab ? 18 : 14)),
          if (tappableText2 != null)
            TextSpan(
              text: '  $tappableText2',
              style: TextStyle(
                color: fadeColor ?? AppColors.primaryButton,
                fontSize:  16,
                fontWeight: FontWeight.w400
              ),
              recognizer: TapGestureRecognizer()..onTap = onTap2,
            ),
        ],
      ),
    );
  }
}

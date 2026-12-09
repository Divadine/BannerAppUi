import 'dart:ui';

import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';

class AuthChangeText extends StatelessWidget {
  final String text1;
  final String tappableText;
  final String? text2;
  final String? tappableText2;
  final double? fontSize;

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
    this.tappableText2,
    this.onTap2,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final size = AppUtils.isTab ? 18.0 : (fontSize ?? 14.0);

    return RichText(
      text: TextSpan(
        style: TextStyle(
          color: AppColors.black,
          fontSize: size,
        ),
        children: [
          TextSpan(text: text1),
          TextSpan(
            text: '  $tappableText',
            style: TextStyle(
              color: fadeColor ?? AppColors.primaryButton,
              fontSize: size,
              fontWeight: FontWeight.w400,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
          if (text2 != null)
            TextSpan(text: text2),
          if (tappableText2 != null)
            TextSpan(
              text: '  $tappableText2',
              style: TextStyle(
                color: fadeColor ?? AppColors.primaryButton,
                fontSize: size,
                fontWeight: FontWeight.w400,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = onTap2,
            ),
        ],
      ),
    );
  }
}
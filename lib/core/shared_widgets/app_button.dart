import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'app_icon_widget.dart';
import 'app_text.dart';

class AppButton extends StatelessWidget {
  final String title;
  final void Function()? onTap;
  final String? icon;
  final String? prefixIcon;

  final Color? textColor;
  final Color? bgColor;
  final Color? iconColor;
  final BoxBorder? border;
  final BorderRadiusGeometry? radius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? height;
  final double? width;
  final double? size;


  const AppButton({
    super.key,
    required this.title,
    required this.onTap,
    this.icon,
    this.prefixIcon,

    this.textColor,
    this.bgColor,
    this.border, this.radius, this.fontSize, this.height, this.width, this.size, this.fontWeight, this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 45,
        width: width ?? double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: bgColor ?? AppColors.button,
          border: border,
          borderRadius: radius ?? BorderRadius.circular(12),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: 10,
            children: [
              if (prefixIcon != null) AppIconWidget(assetPath: prefixIcon!),

              Flexible(
                child: AppText(
                  text: title,
                  fontWeight: fontWeight ?? FontWeight.w600,
                  fontSize:fontSize ??  18,
                  color: textColor ?? AppColors.white,
                  textAlign: TextAlign.center,
                  maxLine: 1,
                  textOverflow: TextOverflow.ellipsis,
                ),
              ),

              if (icon != null) AppIconWidget(assetPath: icon!,size: size,color: iconColor,),
            ],
          ),
        ),
      ),
    );
  }
}

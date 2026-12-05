import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppContainer extends StatelessWidget {
  final Widget widget;
  final Color? bgColor;
  final Color? color;
  final double? width;
  final double? height;


  const AppContainer({
    super.key,
    required this.widget,
    this.bgColor,
    this.color,
    this.width,
    this.height,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      //clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
          border: Border.all(color: color ?? Colors.transparent,width: 1.5),
          borderRadius: BorderRadius.circular(14),
          color: bgColor ?? AppColors.white,
          boxShadow: [
            BoxShadow(
                color: AppColors.textFieldBorder,
                blurRadius: 1,
                spreadRadius: -2,
                offset: Offset(0, 0)
            )]
      ),
      child: widget,
    );
  }
}





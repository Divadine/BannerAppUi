import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_icon_widget.dart';
import 'app_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool centerTitle;
  final String? leadingSvg;
  final VoidCallback? onLeadingTap;
  final String? trailingSvg;
  final VoidCallback? onTrailingTap;
  final List<Widget>? actions;
  final Color backgroundColor;
  final Color titleColor;
  final double elevation;
  final Color? leadingIconColor;
  final Gradient? gradient;
  final SystemUiOverlayStyle? systemOverlayStyle;
  final double height;

  const CustomAppBar({
    super.key,
    required this.title,
    this.centerTitle = false,
    this.leadingSvg,
    this.onLeadingTap,
    this.trailingSvg,
    this.onTrailingTap,
    this.actions,
    this.backgroundColor = Colors.white,
    this.titleColor = Colors.black,
    this.elevation = 0,
    this.leadingIconColor,
    this.gradient,
    this.systemOverlayStyle,
    this.height = kToolbarHeight,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final hasGradient = gradient != null;

    return AppBar(
      toolbarHeight: height,
      backgroundColor: hasGradient ? Colors.transparent : backgroundColor,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: elevation,
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      systemOverlayStyle: systemOverlayStyle,
      flexibleSpace: hasGradient
          ? Container(decoration: BoxDecoration(gradient: gradient))
          : null,
      leading: leadingSvg != null
          ? IconButton(
        onPressed: onLeadingTap ?? () => Navigator.pop(context),
        icon: AppIconWidget(
          size: 15,
          assetPath: leadingSvg!,
          color: leadingIconColor,
        ),
      )
          : null,
      title: AppText(
        text: title,
        color: titleColor,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      actions: actions,
    );
  }
}
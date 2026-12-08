import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GeneralCardWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String? trailingIcon;
  final VoidCallback onTap;
  final Color? borderColor;
  final Color? textColor;

  final bool isNotification;
  final bool notificationEnabled;
  final ValueChanged<bool>? onNotificationChanged;

  const GeneralCardWidget({
    super.key,
    required this.icon,
    required this.title,
    this.trailingIcon,
    required this.onTap,
    this.borderColor,
    this.textColor,
    this.isNotification = false ,
    this.notificationEnabled = true,
    this.onNotificationChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height:  50,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor ??  AppColors.textFieldBorder,width: 1.5)
        ),

        child: Row(
          children: [
            AppIconWidget(assetPath: icon),
            SizedBox(width: 10,),
            Expanded(child: AppText(text: title,color: textColor ?? AppColors.black ,fontSize: 14,fontWeight: FontWeight.w500,)),

            if (isNotification)
              SizedBox(
                height: 30,
                width: 45,
                child: Switch(
                  value: notificationEnabled,
                  onChanged: onNotificationChanged,
                  activeThumbColor: AppColors.white,
                  activeTrackColor: AppColors.button,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              )
            else if(trailingIcon != null && trailingIcon!.isNotEmpty)
            AppIconWidget(assetPath: trailingIcon!),
          ],
        ).pad(),
      ).pad(),
    );
  }
}


import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class MyActivitiesWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String trailingIcon;
  const MyActivitiesWidget({super.key, required this.icon, required this.title, required this.subtitle, required this.onTap, required this.trailingIcon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
        ),

        child: Row(
          spacing: 10,
          children: [
            AppIconWidget(assetPath: icon),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  AppText(text: title, fontWeight: FontWeight.w500, fontSize: 14),
                  AppText(text: subtitle,fontWeight: FontWeight.w400,fontSize: 12,)
                ],
              ),
            ),
            AppIconWidget(assetPath: trailingIcon).padRight()
          ],
        ).pad(),
      ).pad(),
    );
  }
}

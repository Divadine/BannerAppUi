import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class TotalSavingsCoupon extends StatelessWidget {
  final String icon;
  final String total;
  final String text;
  const TotalSavingsCoupon({super.key, required this.icon, required this.total, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
      ),
      child:Column(
        spacing: 5,
        crossAxisAlignment: .start,
        children: [
          Align(
            alignment: Alignment.topRight,
              child: AppIconWidget(assetPath: icon,)
          ).padRight(),

          AppText(text: total,fontWeight: FontWeight.w500,fontSize: 18,),
          AppText(text: text,fontWeight: FontWeight.w400,fontSize: 10,)
        ],
      ).pad(),
    ).pad();
  }
}

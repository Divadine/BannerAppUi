import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class NotificationCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final String? datetime;
  final bool isViewed;
  final DateTime? date;

  const NotificationCard({super.key, required this.icon, required this.title, required this.subtitle, this.datetime,  this.isViewed = false, this.date});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
              color: isViewed ? AppColors.white : AppColors.chipColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
          ),

          child: Row(
            children: [
              Container(
                height: 50,width: 50,
                  margin:  EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.notificationBg,
                      borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
                  ),

                  child: AppIconWidget(assetPath: icon,color: AppColors.white,)
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 5,
                    crossAxisAlignment: .start,
                    children: [
                      AppText(text: title,fontSize: 13,fontWeight: FontWeight.w500,),
                      AppText(text: subtitle,fontSize: 13,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                      AppText(text: datetime.toString(),fontSize: 11,fontWeight: FontWeight.w400,color: AppColors.greyText,),

                    ],
                  ),
                )
              )
            ],
          ),
        ),

        if(!isViewed)
        Positioned(
          top: 10,
            right: 10,
            child: AppIconWidget(assetPath: AssetImages.point)
        )
      ],
    ).pad();
  }
}

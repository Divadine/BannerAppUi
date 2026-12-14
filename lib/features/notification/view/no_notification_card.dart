import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';

class NoNotificationCard extends StatelessWidget {
  const NoNotificationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        AppIconWidget(assetPath: AssetImages.noNotitfication),
        AppText(text: "You're All Caught Up!", fontWeight: FontWeight.w600,fontSize: 18,),
        AppText(
            text: "You don't have any notifications right now. We'll let you know when there's something new.",
          fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.greyText,textAlign: TextAlign.center,
        )
      ],
    );
  }
}

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class NoTicketCard extends StatelessWidget {
  const NoTicketCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          AppIconWidget(assetPath: AssetImages.mytickets),
          AppText(text: 'No Tickets Yet',fontSize: 18,fontWeight: FontWeight.w500,),
          AppText(
              text: 'Need help with one of your banner orders? Create a ticket and track its progress here.',
            fontWeight: FontWeight.w400,fontSize: 14,color: AppColors.greyText,textAlign: TextAlign.center,
          ).pad(10),
        ],
      ),
    );
  }
}

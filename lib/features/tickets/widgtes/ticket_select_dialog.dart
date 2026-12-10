import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/profile/profile_home_screen/widgets/general_card_widget.dart';
import 'package:banner_app/features/profile/profile_home_screen/widgets/my_activities_widget.dart';
import 'package:flutter/cupertino.dart';

class TicketSelectDialog extends StatelessWidget {
  final VoidCallback onOrderTap;
  final VoidCallback onAppTap;
  const TicketSelectDialog({super.key,required this.onOrderTap, required this.onAppTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: .start,
      mainAxisAlignment: .start,
      children: [
        AppText(text: 'What do you need help with?',fontWeight: FontWeight.w600,fontSize: 16,),
        MyActivitiesWidget(
          icon: AssetImages.orderIssue,
          title: 'Order Related Issue',
          subtitle: 'Get help with your order',
          onTap: onOrderTap,
          trailingIcon:  AssetImages.forwardIcon,
        ),

        MyActivitiesWidget(
          icon: AssetImages.appIssue,
          title: 'App Related Issue',
          subtitle: 'Get help with your order',
          onTap: onAppTap,
          trailingIcon:  AssetImages.forwardIcon,
        )
      ],
    ).pad();
  }
}

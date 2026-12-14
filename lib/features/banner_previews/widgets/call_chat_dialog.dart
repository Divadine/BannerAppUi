import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/profile/profile_home_screen/widgets/my_activities_widget.dart';
import 'package:flutter/cupertino.dart';

class CallChatDialog extends StatelessWidget {
  final VoidCallback onCallTap;
  final VoidCallback onChatTap;
  const CallChatDialog({super.key,required this.onCallTap, required this.onChatTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: .start,
      mainAxisAlignment: .start,
      children: [
        AppText(text: 'Request Correction',fontWeight: FontWeight.w600,fontSize: 16,),

        AppText(text: 'What do you need help with?',fontWeight: FontWeight.w500,fontSize: 15,),
        MyActivitiesWidget(
          icon: AssetImages.callBanner,
          title: 'Call Us',
          subtitle: 'Discuss your corrections',
          onTap: onCallTap,
          trailingIcon:  AssetImages.forwardIcon,
        ),

        MyActivitiesWidget(
          icon: AssetImages.chatBanner,
          title: 'Send a Message',
          subtitle: 'Type your corrections',
          onTap: onChatTap,
          trailingIcon:  AssetImages.forwardIcon,
        )
      ],
    ).pad();
  }
}
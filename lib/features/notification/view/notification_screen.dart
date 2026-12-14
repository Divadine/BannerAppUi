import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/notification/data/notification_data.dart';
import 'package:banner_app/features/notification/view/no_notification_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'notification_card.dart';

class NotificationScreen  extends ConsumerStatefulWidget{
  const NotificationScreen({super.key});


  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();

}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Notification',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: AppRoutes.pop,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),

      ),


      body: Column(
        crossAxisAlignment: .start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          //NoNotificationCard(),

          AppText(
              text: 'Today',fontWeight: FontWeight.w500,fontSize: 14,
          ).padLeft(),

          Expanded(
            child: ListView.separated(
              itemCount: notificationData.length,
                itemBuilder: (context, index){
                final data = notificationData[index];
                return NotificationCard(
                  icon: data.icon,
                  title: data.title,
                  subtitle: data.subtitle,
                  datetime: data.datetime,
                  isViewed: data.isViewed,
                );

                },
                separatorBuilder: (context, index){
                return SizedBox();
                },

            ).pad(),
          )

        ],
      ),
    );
  }
}
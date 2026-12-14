import 'dart:io';

import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/auth_change_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/priority_chip.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  final String imageUrl;
  final String? localPath;
  final String title;
  final String? subTitle;
  final String? orderId;
  final String? priority;
  final double? progress;
  final double? imageHeight;
  final double? imageWidth;
  final String? issue;
  final VoidCallback? onTap;
  final bool isCallBooked;


  const CardWidget({
    super.key,
    this.imageUrl = '',
    this.localPath,
    required this.title,
    this.subTitle,
    this.orderId,
    this.priority,
    this.progress,
    this.imageHeight = 120,
    this.imageWidth, this.issue, this.onTap,
    this.isCallBooked = false
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          spacing: 10,
          crossAxisAlignment: .start,
          children: [
            ClipRRect(
              child: localPath != null
                  ? Image.file(
                File(localPath!),
                height: imageHeight,
                width: double.infinity,
                fit: BoxFit.cover,
              )
                  : AppCachedNetworkImage(
                imageUrl: imageUrl,
                height: imageHeight,
                width: double.infinity,
              ),
            ),
            // ClipRRect(child: AppCachedNetworkImage(imageUrl:imageUrl,height: imageHeight ?? 200,width: double.infinity,)),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AppText(text:orderId ?? '',fontSize: 16,fontWeight: FontWeight.w600,),
                const Spacer(),

                if(issue == null && !isCallBooked )
                PriorityChip(priority:priority  ?? ''),
                //AppText(text:priority ?? '',fontSize: 16,fontWeight: FontWeight.w600,),
              ],
            ),

            AppText(text: title,fontWeight: FontWeight.w500,fontSize: 14,),
            AppText(text: subTitle ?? '',fontWeight: FontWeight.w400,fontSize: 12),

            if(issue != null)
            Row(
              children: [
                AppText(text: 'Issue : ',fontWeight: FontWeight.w400,fontSize: 12,color: AppColors.primaryButton),
                Expanded(child: AppText(text: issue ?? '',fontWeight: FontWeight.w400,fontSize: 12,color: AppColors.greyText)),

                AppText(text: '24 Sep 2026',fontSize: 12,fontWeight: FontWeight.w400,)
              ],
            ),

            if(progress != null &&  issue == null || (progress != null && issue!.isEmpty))
            LinearProgressIndicator(
              borderRadius: BorderRadiusGeometry.circular(15),
              value: progress,
              valueColor: AlwaysStoppedAnimation(AppColors.button),

              backgroundColor: AppColors.textFieldBorder,
              color: AppColors.button,
              minHeight: 4,
            )

          ],
        ).pad(),
      ),
    );
  }
}

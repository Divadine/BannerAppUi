import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/request/model/request_modal.dart';
import 'package:banner_app/features/request/widgets/card_container.dart';
import 'package:banner_app/features/request/widgets/status_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DownloadScreenCardWidgets extends StatelessWidget {
  final RequestModal requestData;
  final int days;
  final int totalDays;
  final bool isExpired;
  const DownloadScreenCardWidgets({super.key, required this.requestData, required this.days, required this.totalDays, required this.isExpired});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color:AppColors.textFieldBorder,width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 10,
        children: [

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 70,
                  height: 70,
                  child: AppCachedNetworkImage(
                    imageUrl: requestData.imgUrl ?? '',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: requestData.orderId,
                      color: AppColors.button,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                    const SizedBox(height: 4),
                    AppText(text: requestData.title, fontSize: 14, fontWeight: FontWeight.w500),
                    AppText(text: requestData.subtitle, fontSize: 12, fontWeight: FontWeight.w400),
                    const SizedBox(height: 6),
                    StatusContainer(status: requestData.status),
                  ],
                ),
              ),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(text: 'Download Access', fontWeight: FontWeight.w400,fontSize: 14,),
              AppText(text: '${days.toString()} / $totalDays ')
            ],
          ),

          LinearProgressIndicator(
            backgroundColor: isExpired ? AppColors.redBorder.withAlpha(100) : AppColors.textFieldBorder,
            value: isExpired ? 1 : requestData.progress,
            minHeight: 5,
            borderRadius: BorderRadius.circular(15),
            valueColor:AlwaysStoppedAnimation(isExpired ? AppColors.redBorder.withAlpha(350) : AppColors.button) ,

          ),

          Row(
            children: [
              AppIconWidget(assetPath: AssetImages.date),
              AppText(text: isExpired ?  'Available until 28 Nov 2026' : 'Available until 28 Nov 2026',color: AppColors.greyText,fontSize: 13,)
            ],
          ),

          if(isExpired)...[
            Row(
              children: [
                AppIconWidget(assetPath: AssetImages.info,color: AppColors.greyText,),
                SizedBox(width: 10),
                AppText(text: 'View-only access', fontSize: 13, fontWeight: FontWeight.w500),
              ],
            ),
            AppText(
              text: 'Downloads are no longer available. You can only view your files.',
              fontSize: 11,
            ),
          ]

        ],
      ).pad(12),
    ).pad();
  }
}

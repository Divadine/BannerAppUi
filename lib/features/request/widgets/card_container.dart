
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/request/data/enum/request_status.dart';
import 'package:banner_app/features/request/model/request_modal.dart';
import 'package:banner_app/features/request/widgets/status_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final RequestModal requestData;
  final VoidCallback onTap;
  final bool isTicket;
  const CardContainer({super.key, required this.requestData, required this.onTap,this.isTicket = false});

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color:AppColors.textFieldBorder,width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Row(
              spacing: 15,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      height: 100,width: 100,
                    child: AppCachedNetworkImage(
                      imageUrl: requestData.imgUrl ?? '',fit: BoxFit.contain,
                    ).pad(),
                    ),
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      AppText(text:requestData.orderId ,color: AppColors.button,fontWeight: FontWeight.w500,fontSize: 12,),
                      const SizedBox(height: 4),
                      AppText(text: requestData.title,fontSize: 14,fontWeight: FontWeight.w500,),
                      const SizedBox(height: 4),
                      AppText(text: requestData.subtitle,fontSize: 12,fontWeight: FontWeight.w400),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          StatusContainer(status: requestData.status,),
                          if(isTicket)
                          AppIconWidget(assetPath: AssetImages.go,),
                        ],
                      ),
                    ],
                  ),
                )


              ],
            ),

           LinearProgressIndicator(
             backgroundColor: requestData.status.color.withAlpha(40),
             value: requestData.progress,
             minHeight: 5,
             borderRadius: BorderRadius.circular(15),
             valueColor:AlwaysStoppedAnimation(requestData.status.color) ,

           ),
          ],
        ).pad(),
      ),
    );
  }
}

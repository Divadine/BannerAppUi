import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/request/widgets/status_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DraftCardWidget extends StatelessWidget {
  final String id;
  final String imageUrl;
  final String title;
  final String editedDate;
  final String status;
  final VoidCallback onTap;
  final VoidCallback? onDelete;


  const DraftCardWidget({super.key, this.imageUrl = '', required this.title, required this.editedDate, required this.status, required this.onTap, this.onDelete, required this.id});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
      ),

      child: Row(

        crossAxisAlignment: .start,
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: AppCachedNetworkImage(imageUrl: imageUrl,height: 100,width: 100,),
          ),
          SizedBox(width: 10,),

          Expanded(
            child: Column(
              spacing: 5,
              crossAxisAlignment: .start,
              children: [

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    AppText(text: title,fontWeight: FontWeight.w500,fontSize: 14,),

                    PopupMenuButton(
                      color: AppColors.white,
                      itemBuilder: ( context) {
                        return [
                        PopupMenuItem<String> (
                          height: 20,
                          onTap: onDelete,
                          child: Row(
                            spacing: 8,
                            children: [
                              AppIconWidget(assetPath: AssetImages.deleteBanner,),
                              AppText(text: 'Delete',fontSize: 13,fontWeight: FontWeight.w400,),
                            ],
                          ),
                        )
                        ];
                      },
                      child: AppIconWidget(
                        assetPath: AssetImages.threeDots,
                      ).pad(),
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.greenColor.withAlpha(300),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
                  ),
                  child: AppText(text: status).padHorizontal(),

                ),


                Row(
                  children: [
                    AppText(text: 'Last Edited :',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.button,),
                    AppText(text: editedDate,fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,),

                  ],
                ),

                GestureDetector(
                  onTap: onTap,
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Continue Editing',fontSize: 13,fontWeight: FontWeight.w400,color: AppColors.button,),
                      AppIconWidget(assetPath: AssetImages.go,),
                    ],
                  ),
                )
              ],
            ),
          ),

        ],
      ).pad(),

    );
  }
}

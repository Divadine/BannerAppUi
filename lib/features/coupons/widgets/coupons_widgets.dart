
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/auth_change_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/coupons/models/coupons_data_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CouponsWidgets extends StatelessWidget {
 final CouponsDataModel data;
 final VoidCallback onTap;
 final bool isFromForm;

  const CouponsWidgets({
    super.key,
    required this.data,
    required this.onTap,

    this.isFromForm = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
        ),
        child: Column(
          spacing: 4,
          crossAxisAlignment: .start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color:data.status == true ? AppColors.greenColor.withAlpha(300) : AppColors.redBorder.withAlpha(300),
                    border: Border.all(
                      color: data.status == true ? AppColors.greenColor : AppColors.redBorder,
                    )
                  ),
                  child: AppText(
                    text: data.status == true ? 'Available' : 'Expired',
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: data.status == true ? AppColors.greenColor : AppColors.redBorder,
                    ),
                ).pad(),

                if(isFromForm)
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  spacing: 8,
                  children: [
                    AppText(text: 'View Details',color: AppColors.button,),
                    AppIconWidget(assetPath: AssetImages.arrowForwardd,color: AppColors.button,)
                  ],
                ),
              ],
            ),

            AuthChangeText(text1: data.text ?? '', tappableText: data.offerText ?? '', onTap: onTap,fadeColor: AppColors.greenColor,),
            //AppText(text: data.offerText ?? '',fontWeight: FontWeight.w500,fontSize: 16,),
            SizedBox(),
            AppText(text: data.offerSaveText ?? '',fontWeight: FontWeight.w400,fontSize: 14,color: AppColors.greenColor,),
            SizedBox(),
            AppText(text: data.description ?? '',fontWeight: FontWeight.w400,fontSize: 12,color: AppColors.greyText,),
            SizedBox(),
            AppText(text: data.validTillText ?? '',fontWeight: FontWeight.w400,fontSize: 12,color: AppColors.greyText,),
            SizedBox(),

            if(!isFromForm)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 8,
              children: [
                AppText(text: 'View Details',color: AppColors.button,),
                AppIconWidget(assetPath: AssetImages.arrowForwardd,color: AppColors.button,)
              ],
            ),

            if(isFromForm)
            AppButton(
                title: 'Apply Coupon',
                onTap: onTap,
                radius: BorderRadius.circular(12),
              bgColor: Colors.transparent,
              border: Border.all(color: AppColors.button),
              textColor: AppColors.button,
            ).pad()

          ],
        ).pad(),
      ),
    );
  }
}

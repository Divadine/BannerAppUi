import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

class CouponCard extends StatelessWidget {
  final String? code;
  final VoidCallback onTap;
  final VoidCallback onRemove;
  const CouponCard({super.key, this.code, required this.onTap, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final applied = code != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
        ),
        child: Row(
          spacing: 12,
          children: [
            AppIconWidget(assetPath: AssetImages.couponImage,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: applied ? 'Coupon Applied !' : 'Apply Coupon',
                        fontWeight: FontWeight.w600,fontSize: 15,
                      ),
                      AppIconWidget(assetPath: AssetImages.arrowForwardd,size: 15,color: AppColors.black,)
                    ],
                  ),
                  AppText(
                    text: applied
                        ? 'Your coupon has been applied successfully.'
                        : 'Save more with coupon',
                    fontSize: 12,fontWeight: FontWeight.w400,
                    color: AppColors.greenColor,
                  ),
                  if (applied)
                    Stack(
                      children: [
                        Container(
                          margin: EdgeInsets.all(5),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.greenColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: AppText(text: code!, color: AppColors.white, fontSize: 12),),

                        Positioned(
                          top: 0,right: 0,
                          child: GestureDetector(
                            onTap: onRemove,
                            child: AppIconWidget(assetPath: AssetImages.couponClose)
                          ),
                        ),
                      ]
                    ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/home/models/offer_model.dart';
import 'package:flutter/material.dart';


class OfferBanner extends StatelessWidget {
  const OfferBanner({super.key, required this.item, required this.onExplore});

  final OfferModel item;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.centerRight,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: item.title,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
                const SizedBox(height: 6),
                AppText(
                  text: item.subTitle,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: onExplore,
                  child: Container(
                    padding:  EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppText(
                          text: 'Explore Now',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.button,
                        ),
                        const SizedBox(width: 6),
                        const AppIconWidget(assetPath: AssetImages.arrowForwardd,color: AppColors.button,),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),


          Container(
            width: 92,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: SizedBox(
                    height: 72,
                    width: double.infinity,
                    child: AppCachedNetworkImage(imageUrl: item.imageUrl,),
                  ),
                ),
                const SizedBox(height: 4),
                AppText(
                  text: item.tag,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
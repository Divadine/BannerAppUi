import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:flutter/material.dart';


class BannerItemCard extends StatelessWidget {
  final BannerModel item;
  final VoidCallback onTap;
  final double width;
  const BannerItemCard({super.key, required this.item, required this.onTap, this.width = 160,});



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children:[
          Container(
            width: width,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AppCachedNetworkImage(imageUrl: item.imageUrl),
                    ),
                  const SizedBox(height: 8),
                  AppText(
                    text:'off ${item.offer?.toStringAsFixed(0)}%',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greenColor,
                  ),

                  AppText(
                    text: item.title,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                  const SizedBox(height: 4),
                  AppText(
                    text: '₹ ${item.price}',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                ]

            ),
          ),

          if (item.isPremium)
            Positioned(
              top: 10,
              right: 6,
              child: AppIconWidget(assetPath: AssetImages.premiumbadge),
            ),
        ]
      ),
    );
  }
}
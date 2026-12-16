
import 'dart:io';

import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ImageDataWidget extends StatelessWidget {
  final BannerModel? banner;
  const ImageDataWidget({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {
    final path = banner?.editedImagePath;
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
      ),
      child: Row(
        crossAxisAlignment: .center,
        children: [
          Container(
            decoration: BoxDecoration(
              //border: Border.all(color: AppColors.greyText)
            ),
            child:
            ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AppCachedNetworkImage(
                  imageUrl: path ?? banner?.imageUrl ?? '' ,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                )
            ),
          ).pad(),

          const SizedBox(width: 20),
          Expanded(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(text: banner?.title ?? '',fontWeight: FontWeight.w500,fontSize: 14,),
                AppText(text: banner?.categoryId ?? '',fontSize: 12,fontWeight: FontWeight.w500,color: AppColors.greyText,),
                AppText(text:'₹ ${banner?.price.toString()}',fontSize: 12,fontWeight: FontWeight.w500,),
              ],
            ),
          )
        ],
      ),
    );
  }
}

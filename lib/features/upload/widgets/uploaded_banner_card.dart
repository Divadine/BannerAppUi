import 'dart:io';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';

class UploadedBannerCard extends StatelessWidget {
  final String photo;
  const UploadedBannerCard({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              File(photo),
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ).pad(),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  text: 'Your Uploaded Banner',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
                AppText(
                  text: 'Custom Banner',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.greyText,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
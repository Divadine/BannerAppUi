import 'dart:io';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';

class FileChip extends StatelessWidget {
  final File file;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;
  final bool showEye;
  const FileChip({
    super.key,
    required this.file,
    this.onTap,
    this.onRemove,
    this.showEye = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColors.textFieldBorder,
        ),
        child: Row(
          spacing: 10,
          children: [
            AppIconWidget(assetPath: AssetImages.uploadedImage),
            Expanded(
              child: AppText(
                text: file.path.split('/').last,
                textOverflow: TextOverflow.ellipsis,
              ),
            ),
            if (showEye) const AppIconWidget(assetPath: AssetImages.eye),
            if (onRemove != null)
              GestureDetector(
                onTap: onRemove,
                child: AppIconWidget(assetPath: AssetImages.closeImage),
              ),
          ],
        ).pad(),
      ),
    );
  }
}
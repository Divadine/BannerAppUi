
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

import 'app_bar_model.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static final items = [
    AppBottomNavItem(
      icon: (color) => AppIconWidget(
        assetPath: AssetImages.homebanner,
        color: color,
      ),
      label: 'Home',
    ),
    AppBottomNavItem(
      icon: (color) => AppIconWidget(
        assetPath: AssetImages.category,
        color: color,
      ),
      label: 'Category',
    ),
    AppBottomNavItem(
      icon: (color) => AppIconWidget(
        assetPath: AssetImages.uploadbanner,
        color: color,
      ),
      label: 'Upload',
    ),
    AppBottomNavItem(
      icon: (color) => AppIconWidget(
        assetPath: AssetImages.request,
        color: color,
      ),
      label: 'Request',
    ),
    AppBottomNavItem(
      icon: (color) => AppIconWidget(
        assetPath: AssetImages.profilebanner,
        color: color,
      ),
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.textFieldBorder.withAlpha(50),
        border: Border(
          top: BorderSide(
            color: AppColors.textFieldBorder,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(items.length, (index) {
            final item = items[index];
            final selected = index == currentIndex;

            final color = selected
                ? AppColors.primaryButton
                : AppColors.greyText;

            return Expanded(
              child: InkWell(
                onTap: () => onTap(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: AnimatedContainer(
                    curve: Curves.easeInOut,
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.chipColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Center(
                            child: item.icon(color),
                          ),
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          text: item.label,
                          color: color,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

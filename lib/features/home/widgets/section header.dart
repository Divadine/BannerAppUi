import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, required this.onSeeAll});

  final String title;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          text: title,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: AppText(
            text: 'See all',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.button,
          ),
        ),
      ],
    );
  }
}
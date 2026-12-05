import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_container.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/preference_choose/models/preference_model.dart';
import 'package:flutter/material.dart';

class PreferenceCard extends StatelessWidget {
  final PreferenceModel item;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isFromCategory;
  const PreferenceCard({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.isFromCategory,
  });



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            clipBehavior: Clip.antiAlias,
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primaryButton : AppColors.textFieldBorder,
                  width: isSelected ? 1.5 : 1,
                ),
              ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primaryButton : AppColors.textFieldBorder,
                width: isSelected ? 1.5 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  height: 102,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: item.bg,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.elliptical(120, 40),
                    ),
                  ),
                  child: Center(child: AppIconWidget(assetPath: item.icon,size: 50,))
                ),


                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: AppText(
                        text: item.label,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),

                if(isFromCategory)
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          height: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.textFieldBorder)
                          ),
                           width: 100,
                          child: Row(
                            children: [
                              AppText(text: '${item.count} '),
                              AppText(text: 'categories'),
                            ],
                          ).padHorizontal(),
                        ),

                        Container(
                          height: 30,width: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryButton
                          ),
                          child: Center(child: AppIconWidget(assetPath: AssetImages.arrowForwardd,color: AppColors.white,)),
                        )
                      ],
                    ),
                  )
              ],
            ),
          ),


          if (isSelected)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryButton,
                ),
                child: Center(child: AppIconWidget(assetPath: AssetImages.tick,size: 10,)),
              ),
            ),
        ],
      ),
    );
  }
}
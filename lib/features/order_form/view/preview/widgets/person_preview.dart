import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_state.dart';
import 'package:banner_app/features/order_form/view/fourthform/fourth_form_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PersonPreview extends StatelessWidget {
  final FourthFormState entry;
  const PersonPreview({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
        borderRadius: BorderRadius.circular(8),
        color: AppColors.white
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(text: entry.name, fontWeight: FontWeight.w600),
                    if (entry.subName.isNotEmpty) AppText(text: entry.subName, fontSize: 12),
                  ],
                ),
              ),
              if (entry.photo != null)
                Container(
                  height: 30,width: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),color: AppColors.chipColor
                    ),
                    child: Center(child: AppIconWidget(assetPath: AssetImages.photoUpload,))
                ).padRight(12),
            ],
          ),
          AppText(text: 'Description', fontWeight: FontWeight.w600),
          AppText(text: entry.description, fontSize: 13,color: AppColors.greyText),

        ],
      ).pad(),
    );
  }
}
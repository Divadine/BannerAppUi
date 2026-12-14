import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Bottom extends StatelessWidget {
  const Bottom({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(

        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.textFieldBorder,width: 1.5)),
        ),
        child: Row(
          spacing: 10,
          mainAxisAlignment: .spaceBetween,
          children: [
            AppIconWidget(assetPath: AssetImages.clipBanner),
            Expanded(
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Expanded(
                    child: TextField(
                    controller: TextEditingController(),
                    textInputAction: TextInputAction.send,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Type message here...',
                      hintStyle: TextStyle(
                        fontSize: 18,
                        color: AppColors.textFieldBorder,
                      ),
                      border: InputBorder.none,
                      contentPadding:  EdgeInsets.symmetric(vertical: 5),
                    ),
                                    ),
                  ),
                    AppIconWidget(assetPath: AssetImages.micChat)
                ]
                ).pad(),




              ),
            ),

            AppIconWidget(assetPath: AssetImages.sendMsgBanner)
          ],
        ).pad(),
      ),
    );
  }
}

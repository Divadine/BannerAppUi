import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/downloads/data/download_data.dart';
import 'package:banner_app/features/downloads/model/download_model.dart';
import 'package:flutter/cupertino.dart';

class DownloadFilesCard extends StatelessWidget {
  final DownloadFile downloadFile;
  final bool isExpired;
  final VoidCallback onTap;
  const DownloadFilesCard({super.key, required this.downloadFile, required this.isExpired, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color:AppColors.textFieldBorder,width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          AppIconWidget(assetPath: AssetImages.photoUpload),
          SizedBox(width: 20,),
          Column(
            crossAxisAlignment: .start,
            children: [
              AppText(text: downloadFile.name, fontWeight: FontWeight.w400 ,fontSize: 14,),
              AppText(text: downloadFile.size, fontWeight: FontWeight.w400 ,fontSize: 14,color: AppColors.greyText,),

            ],
          ),

          const Spacer(),
          GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child:isExpired? AppIconWidget(assetPath: AssetImages.eye) :  AppIconWidget(assetPath: AssetImages.download)),


        ],
      ).pad(),
    );
  }
}


import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/order_detail/widgets/icon_widget.dart';
import 'package:flutter/cupertino.dart';

class FillFormWidget extends StatelessWidget {
  final VoidCallback onTap;
  final bool isSelected;
  const FillFormWidget({super.key, required this.onTap, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              height: 40,width: 40,
              decoration: BoxDecoration(
                border: Border.all(color:isSelected ?AppColors.button :  AppColors.textFieldBorder,width: 1.5),
                borderRadius: BorderRadius.circular(12),
                color: AppColors.requestBg
              ),
              child: Center(child: AppIconWidget(assetPath: AssetImages.formFill)),
            ),
            SizedBox(width: 20,),
            Column(
              spacing: 10,
              crossAxisAlignment: .start,
              children: [
                AppText(text: 'Fill Out Form',fontSize: 15,fontWeight: FontWeight.w500,),
                AppText(text: 'Share your banner details',fontWeight: FontWeight.w400,fontSize: 13,color: AppColors.greyText,)
              ],
            ),

            Spacer(),
            AppIconWidget(assetPath: AssetImages.forwardIcon,size: 15,).padRight(20),
          ],
        ).pad(10)
      ),
    );
  }
}

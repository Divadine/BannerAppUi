import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';

class IconWidget extends StatelessWidget {
  final String icon;
  final String label;
  final bool enabled;
  final bool showDot;
  final VoidCallback onTap;
  const IconWidget({
    super.key,
    required this.icon,
    required this.onTap,
    required this.label,
    this.enabled = true,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
          // width: 60,
          //height: 60,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
          borderRadius: BorderRadius.circular(8),
          color: AppColors.requestBg,
        ),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: AppIconWidget(assetPath: icon, )),
                AppText(text: label,fontSize: 12,fontWeight: FontWeight.w500,)
              ],
            ),

            if(showDot)
            Positioned(
                top: 8,right: 8,
                child: AppIconWidget(assetPath: AssetImages.dot,)
            )
          ],
        )
      ),
    );
  }
}

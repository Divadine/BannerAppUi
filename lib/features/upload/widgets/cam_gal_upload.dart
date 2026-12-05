import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class CamGalUpload extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;
  const CamGalUpload({super.key, required this.icon, required this.onTap, required this.title, required this.subtitle, this.isSelected = false,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
          borderRadius: BorderRadius.circular(12),

        ),
        child: Column(
          spacing: 8,
          children: [
            Container(
              height: 40,width: 40,
              decoration: BoxDecoration(
                  border: Border.all(color: isSelected ? AppColors.button :AppColors.textFieldBorder,width: isSelected ?1.5 : 1),
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.requestBg
              ),
              child: Center(child:icon),
            ),

            AppText(text: title, fontSize: 15,fontWeight: FontWeight.w600,),
            AppText(text: subtitle,fontWeight: FontWeight.w400,fontSize: 14,color: AppColors.greyText,)

          ],
        ).pad(10),
      ),
    );
  }
}

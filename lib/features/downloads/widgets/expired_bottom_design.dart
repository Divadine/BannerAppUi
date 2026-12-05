import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class ExpiredBottomDesign extends StatelessWidget {
  final VoidCallback onTap;
  const ExpiredBottomDesign({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color:AppColors.textFieldBorder,width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: .start,
        spacing: 10,
        children: [
          AppText(text: 'Want to Edit This Design?',fontSize: 16,fontWeight: FontWeight.w500,),
          AppText(text: 'Need to make changes to your previous banner?'
              ' Edit your details, update photos and submit your design again.',
            fontSize: 14,fontWeight: FontWeight.w400,
          ),
          
          
          AppButton(
            radius: BorderRadius.circular(12),

              title: 'Edit this Design',
              onTap: onTap
          )
        ],
      ).pad(),
    ).pad();
  }
}

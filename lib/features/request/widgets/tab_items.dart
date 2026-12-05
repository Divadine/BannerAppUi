import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';

class TabItems extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  const TabItems({super.key, required this.title, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isSelected? AppColors.button : AppColors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: AppText(
            text: title,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isSelected? AppColors.white : AppColors.black,
          ),

        ),
      ),
    );
  }
}

import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';

class SectionsContainer extends StatelessWidget {

  final String title;
  final List<Widget> children;
  final bool boxed;
  const SectionsContainer({super.key, required this.title, required this.children, this.boxed = true,});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        
        AppText(text: title,fontWeight: FontWeight.w600,fontSize: 16,),

        if (boxed)
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
            borderRadius: BorderRadius.circular(8),
            color: AppColors.white
          ),
          child: Column(
            spacing: 14,
            children: children,
          ),
        )
    else
      ...children
      ]
        
    );
  }
}

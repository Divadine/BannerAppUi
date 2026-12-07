import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';



Widget buildTextFieldWithHeading({
  required String title,
  required Widget fieldWidget,
  bool isRequired = false,
  String? errorText,
  Color? errorTextColor,
  Widget? trailing,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          AppText(text: title, fontSize: 14, fontWeight: FontWeight.w600),
          if (isRequired)
            AppText(text: ' *', color: AppColors.redBorder, fontSize: 15),
          if (trailing != null) ...[
            const Spacer(),
            trailing,
          ],
        ],
      ),
      const SizedBox(height: 10),
      fieldWidget,
      if (errorText != null && errorText.isNotEmpty) ...[
        const SizedBox(height: 4),
        AppText(
          text: errorText,
          color: errorTextColor ?? AppColors.redBorder,
          fontSize: 12,
        ),
      ],
    ],
  );
}
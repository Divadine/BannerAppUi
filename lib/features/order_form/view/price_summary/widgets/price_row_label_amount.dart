import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class PriceRow extends StatelessWidget {
  final String label;
  final String  value;
  final bool bold;
  final Color? valueColor;

  const PriceRow({
    super.key,
    required this.label,
    required this.value,
    this.bold = false,
    this.valueColor
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppText(
            text: label,
            fontSize: bold ? 15 : 13,
            fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
            color: bold ? AppColors.black : AppColors.greyText,
          ),
        ),
        AppText(
          text: value,
          fontSize: bold ? 16 : 13,
          fontWeight: FontWeight.w600,
          color: valueColor ?? AppColors.black,
        ),
      ],
    ).pad();
  }
}
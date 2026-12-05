import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/cupertino.dart';

class DataRows extends StatelessWidget {
  final String label;
  final String labelValues;
  final Widget? valueWidget;
  final bool stacked;
  const DataRows({super.key, required this.label,  this.labelValues ='', this.valueWidget, this.stacked = false,});

  @override
  Widget build(BuildContext context) {
    final value = valueWidget ??
        AppText(
          text: labelValues.isEmpty ? '-' : labelValues,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          textAlign: stacked ? TextAlign.left : TextAlign.right,
        );

    if (stacked) {
      return SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            AppText(text: label, fontSize: 13, color: AppColors.greyText),
            Align(alignment: Alignment.centerLeft, child: value),
          ],
        ).pad(),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: AppText(
            text: label,
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: AppColors.greyText,
          ),
        ),
        Expanded(
          flex: 6,
          child: Align(alignment: Alignment.centerRight, child: value),
        ),
      ],
    ).pad();
  }
}

import 'dart:ui';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/model/order_step_model.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/stepper_dot_indication.dart';
import 'package:flutter/cupertino.dart';

class StepRow extends StatelessWidget {
  final OrderStepModel step;
  final StepStatus status;
  final bool isLast;
  const StepRow({super.key, required this.step, required this.status, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT: dot + line
          SizedBox(
            width: 22,
            child: Column(
              children: [
                Dot(status: status),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      color: status == StepStatus.done
                          ? AppColors.button
                          : AppColors.textFieldBorder,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // RIGHT: text
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  AppText(
                    text: step.title,
                    fontWeight: FontWeight.w500,
                    color: status == StepStatus.pending ? AppColors.greyText : AppColors.black,
                  ),
                  AppText(text: step.subtitle, fontSize: 12, color: AppColors.greyText),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
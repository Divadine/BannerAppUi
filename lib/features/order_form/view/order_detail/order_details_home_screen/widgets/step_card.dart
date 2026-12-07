import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/model/order_step_model.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/step_row.dart';

import 'package:flutter/cupertino.dart';

class OrderProgressCard extends StatelessWidget {
  final int currentStep; // 1 to 4. 2 na Ordered done, Designing current
  const OrderProgressCard({super.key, required this.currentStep});

  StepStatus _status(int index) {
    final step = index + 1;
    if (step < currentStep) return StepStatus.done;
    if (step == currentStep) return StepStatus.current;
    return StepStatus.pending;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: AppText(text: 'Order Progress', fontSize: 16, fontWeight: FontWeight.w600),
              ),
              AppText(text: 'Step $currentStep of 4', fontSize: 12, color: AppColors.greyText),
            ],
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < orderSteps.length; i++)
            StepRow(
              step: orderSteps[i],
              status: _status(i),
              isLast: i == orderSteps.length - 1,
            ),
        ],
      ),
    );
  }
}
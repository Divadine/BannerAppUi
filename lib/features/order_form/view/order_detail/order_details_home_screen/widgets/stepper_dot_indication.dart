import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/model/order_step_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Dot extends StatelessWidget {
  final StepStatus status;
  const Dot({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final blue = AppColors.button;

    return switch (status) {
      StepStatus.done => Container(
        width: 22, height: 22,
        decoration: BoxDecoration(shape: BoxShape.circle, color: blue),
        child: const Icon(Icons.check, size: 13, color: Colors.white),
      ),
      StepStatus.current => Container(
        width: 22, height: 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: blue, width: 1.5),
        ),
        child: Center(
          child: Container(
            width: 6, height: 6,
            decoration: BoxDecoration(shape: BoxShape.circle, color: blue),
          ),
        ),
      ),
      StepStatus.pending => Container(
        width: 22, height: 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.white,
          border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
        ),
      ),
    };
  }
}
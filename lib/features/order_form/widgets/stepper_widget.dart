import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StepperWidget extends StatelessWidget {
  final int currentStep;
  final int totalStep;
  const StepperWidget({super.key, required this.currentStep,  this.totalStep = 4});

  @override
  Widget build(BuildContext context) {
    final progress = currentStep / totalStep;
    return Column(

      spacing: 5,
      children: [

        ClipRRect(
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.onBoardDots,
            color:AppColors.button,
            minHeight: 4,
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        Row(

          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(totalStep, (index){
            final step = index + 1;
            final isDone = step <= currentStep;
            return Column(
              children: [
                Container(
                  height: 20,width: 20,
                  decoration: BoxDecoration(
                    color: isDone ? AppColors.button : AppColors.onBoardDots,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.onBoardDots)
                  ),
                  // radius: 10,
                  // backgroundColor: currentStep > index ? AppColors.button : AppColors.onBoardDots,
                  child: AppText(text: '$step',fontSize: 12,color: isDone ? AppColors.white : AppColors.greyText,textAlign: TextAlign.center,),
                ),
                const SizedBox(height: 4),
                AppText(
                  text: 'Step',
                  fontSize: 12,
                  color: isDone ? AppColors.button : AppColors.progressColor,
                ),
              ],
            );
          }),
        )
      ],

    );
  }
}

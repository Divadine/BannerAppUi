import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/profile/rate_us/view/rate_us_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RateUsDialog extends ConsumerStatefulWidget {
  const RateUsDialog({super.key });

  @override
  ConsumerState<RateUsDialog> createState() => _RateUsDialogState();
}

class _RateUsDialogState extends ConsumerState<RateUsDialog> {

  final TextEditingController feedbackController = TextEditingController();
  final List<String> reasons = [
    'Design Quality','Banner Collection','Easy ordering','Fast Service','Download Experience'
  ];

  @override
  void dispose() {
    feedbackController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(rateUsProvider.notifier);
    final a = ref.watch(rateUsProvider);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        spacing: 10,
        children: [
          AppText(text: 'Rate Us', fontSize: 16, fontWeight: FontWeight.w500),
          AppText(
            text: 'How is your experience with Skyraan Banner?',
            fontWeight: FontWeight.w500,fontSize: 14,
          ),
      
          Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (star){
              return GestureDetector(
                  onTap:  () => notifier.ratings(star + 1),
                  child: AppIconWidget(
                    assetPath: star < a.rating ? AssetImages.yellowStar : AssetImages.greyStar,
                  )
              );
            }),
          ),
      
          AppText(
            text: 'What did you like the most?',fontSize: 14,fontWeight: FontWeight.w500,
          ),
      
      
          ...reasons.map((e) {
            return RadioListTile<String>(
              visualDensity: VisualDensity(vertical: -3,horizontal: -4),
      
              contentPadding: EdgeInsets.zero,
              groupValue: a.reason,
              value: e,
              activeColor: AppColors.button,
              title: AppText(text: e,fontSize: 14,fontWeight: FontWeight.w500),
      
              onChanged: (v) => notifier.reason(v),
            );
          }),
      
          AppText(
            text: 'What would you like us to improve?',
            fontSize: 14,fontWeight: FontWeight.w500,
          ),
          AppTextField(
            hintText: 'Write your feedback here...',
            textController: feedbackController,
            onChange: (v){},
            onSubmit: (v){},
            maxLines: 4,
          ),
      
          AppButton(
            title: 'Submit Feedback',
            onTap: () async {
              await notifier.submit(feedbackController.text.trim());
              if (!context.mounted) return;
              AppRoutes.pop();
      
            },
            radius: BorderRadius.circular(12),
      
          )
      
        ],
      ),
    );
  }
}

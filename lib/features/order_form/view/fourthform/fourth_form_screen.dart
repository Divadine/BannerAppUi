import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_provider.dart';
import 'package:banner_app/features/order_form/widgets/person_card_widget.dart';
import 'package:banner_app/features/order_form/widgets/stepper_widget.dart';
import 'package:banner_app/features/order_form/widgets/upload_ref_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fourth_form_provider.dart';

class FourthFormScreen  extends ConsumerStatefulWidget{

  const FourthFormScreen({super.key});
  @override
  ConsumerState<FourthFormScreen> createState() => _FourthFormScreenState();

}

class _FourthFormScreenState extends ConsumerState<FourthFormScreen> {

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(fourthFormProvider);
    final notifier = ref.read(fourthFormProvider.notifier);
    final canProceed = entries.any((e) => e.isValid);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Order',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            StepperWidget(currentStep: 4).pad(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(text: 'Banner Photos', fontSize: 16, fontWeight: FontWeight.w600),
                AppButton(
                  width: 90,
                  height: 30,
                  radius: BorderRadius.circular(8),
                  title: 'Add',
                  onTap: () {
                     notifier.add();
                     notifier.hasValidEntry;
                  },

                  prefixIcon: AssetImages.add,
                  bgColor: AppColors.button,
                  textColor: AppColors.white,
                ),
              ],
            ),

            for (final (i, e) in entries.indexed)
              PersonCard(
                key: ValueKey(e.id),
                entry: e,
                showDelete: i > 0,
              ),

            AppButton(
              title: 'Next',
              bgColor: canProceed? AppColors.button : AppColors.button.withAlpha(50),

              onTap: () {
                if (!canProceed) return;
                if (!notifier.isValid) return;
                AppRoutes.pushNamed(AppRoutes.previewScreen,);
              },
            ).pad(12),
          ],
        ).pad(),
      ),
    );
  }
}
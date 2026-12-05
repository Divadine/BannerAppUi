import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/preference_choose/datas/preference_datas.dart';
import 'package:banner_app/features/preference_choose/views/preference_controllers.dart';
import 'package:banner_app/features/preference_choose/views/preference_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/preference_card.dart';


class PreferencesScreen extends ConsumerStatefulWidget {
  const PreferencesScreen({super.key});

  @override
  ConsumerState<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends ConsumerState<PreferencesScreen> {
  late final PreferenceControllers controller;

  @override
  void initState() {
    super.initState();
    controller = PreferenceControllers(ref, () => mounted);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(preferenceProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Choose Your Preferences',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomLeft,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
        actions: [
          GestureDetector(
            onTap: controller.onSkip,
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: AppText(
                text: 'Skip',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryButton,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              //padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.9,
              ),
              itemCount: PreferenceData.data.length,
              itemBuilder: (context, index) {
                final item = PreferenceData.data[index];
                return PreferenceCard(
                  item: item,
                  isSelected: state.isSelected(item.id),
                  onTap: () => controller.onSelect(item.id),
                  isFromCategory: false,
                );
              },
            ).pad(16),
          ),

          AppButton(
            bgColor: state.canContinue() ? AppColors.primaryButton : AppColors.textFieldBorder,
              radius: BorderRadius.circular(16),
              title: 'Continue',
              onTap: controller.onContinue
          ).pad(20),

        ],
      ),
    );
  }
}
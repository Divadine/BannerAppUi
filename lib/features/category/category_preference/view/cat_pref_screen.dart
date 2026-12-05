import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/preference_choose/datas/preference_datas.dart';
import 'package:banner_app/features/preference_choose/widgets/preference_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CatPrefScreen extends ConsumerStatefulWidget {
  const CatPrefScreen({super.key});

  @override
  ConsumerState<CatPrefScreen> createState() => _CatPrefScreenState();
}

class _CatPrefScreenState extends ConsumerState<CatPrefScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Category',
        titleColor: AppColors.white,

        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),
          TextField(
            readOnly: true,
            onTap: (){AppRoutes.pushNamed(AppRoutes.searchScreen);},
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search banner name or occasion',
              prefixIcon: AppIconWidget(
                assetPath: AssetImages.searchIconBanner,
              ).pad(15),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.textFieldBorder,
                  width: 1.5,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.textFieldBorder,
                  width: 1.5,
                ),
              ),
              // focusedBorder: OutlineInputBorder(
              //   borderRadius: BorderRadius.circular(12),
              //   borderSide: BorderSide(color: AppColors.primaryButton),
              // ),
            ),
          ).pad(16),


          Expanded(
            child: GridView.builder(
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
                  isSelected: false,
                  onTap: () => AppRoutes.pushNamed(AppRoutes.categoryBannerScreen,arguments:item,),
                  isFromCategory: true,
                );
              },
            ).pad(10),
          ),
        ],
      ),
    );
  }
}

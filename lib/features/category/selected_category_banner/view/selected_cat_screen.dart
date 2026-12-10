import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_dropdown_field.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/category/category_preference/data/pref_data.dart';
import 'package:banner_app/features/category/selected_category_banner/view/selected_cat_provider.dart';
import 'package:banner_app/features/home/widgets/banner_item_card.dart';
import 'package:banner_app/features/preference_choose/models/preference_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoryBannerScreen extends ConsumerStatefulWidget {
  final PreferenceModel category;
  const CategoryBannerScreen({super.key, required this.category});

  @override
  ConsumerState<CategoryBannerScreen> createState() => _CategoryBannerScreenState();
}

class _CategoryBannerScreenState extends ConsumerState<CategoryBannerScreen> {

  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    final banners = ref.watch(filteredBannersProvider(category.id));
    final selectedSub = ref.watch(bannerSubCategoryProvider);
    final subs = SubCategoryData.data(category.id);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: category.label,
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: () => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
        actions: [
          Tooltip(
            message: category.description,
            triggerMode: TooltipTriggerMode.tap,
            showDuration: const Duration(seconds: 4),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),

            ),
            textStyle: const TextStyle(fontSize: 11, color: Colors.black87),
            child: AppIconWidget(assetPath: AssetImages.info).padRight(16),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding:  EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: AppTextField(
              onSubmit: (String p1) {  },
              textController: _searchController,
              hintText: 'Search banner',
              onChange: (v) => ref.read(bannerSearchProvider.notifier).state = v,
              prefixIcon:AppIconWidget(assetPath: AssetImages.searchIconBanner).pad(15),
              borderRadius: BorderRadius.circular(12),

            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AppDropdownField<String>(
              value: selectedSub,
              hintText: 'Select Sub Category',
              items: subs,
              itemLabel: (item) => item,
              onChanged: (value) {
                if (value != null) {
                  ref.read(bannerSubCategoryProvider.notifier).state = value;
                }
              },
              backgroundColor: AppColors.white,
              borderColor: AppColors.textFieldBorder,
              selectedItemColor: AppColors.chipColor,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
            ),
          ),

          const SizedBox(height: 12),
          Expanded(
            child: banners.isEmpty
                ? const NoResults()
                : GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: banners.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final banner = banners[index];
                return BannerItemCard(
                  item: banner,
                  onTap: () {
                    AppRoutes.pushNamed(AppRoutes.selectedTemplateScreen,arguments: banner,);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class NoResults extends StatelessWidget {
  const NoResults({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIconWidget(assetPath: AssetImages.noresultsFound),
          const SizedBox(height: 12),

        ],
      ),
    );
  }
}
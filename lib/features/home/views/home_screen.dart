import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_container.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/banner_section.dart';
import '../widgets/offer_banner.dart';
import 'home_controllers.dart';
import 'home_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final HomeControllers controller;

  @override
  void initState() {
    super.initState();
    controller = HomeControllers(ref, () => mounted);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            // header
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomLeft,
                  colors: [AppColors.loginGr1, AppColors.loginGr2],
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: 'Skyraan Banner',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),

                      GestureDetector(
                        onTap: controller.onNotificationTap,
                        child: Container(
                          padding:  EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.white),
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Stack(
                              children :[
                                AppIconWidget(assetPath: AssetImages.bannerNotification),
                                Positioned(
                                  right: 0,
                                    child: AppIconWidget(
                                        assetPath: AssetImages.bannerNotificationDot)
                                )
                              ]
                          )
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // search
                    AppTextField(
                      readOnly: true,
                      hintText: 'Search Banner name or Occasion',
                      onTap: (){AppRoutes.pushNamed(AppRoutes.searchScreen);},
                      textController: controller.searchController,
                      onChange: controller.onSearch,
                      onSubmit: (String p1) {  },
                      prefixIcon: AppIconWidget(assetPath: AssetImages.searchIconBanner,).pad(15),

                    ).padHorizontal(14),

                    const SizedBox(height: 16),

                    // offer carousel
                    SizedBox(
                      height: 150,
                      child: PageView.builder(
                        controller: controller.pageController,
                        itemCount: state.offers.length,
                        onPageChanged: controller.onOfferChanged,
                        itemBuilder: (context, index) {
                          final offer = state.offers[index];
                          return OfferBanner(
                            item: offer,
                            onExplore: () => controller.onExplore(offer),
                          ).padHorizontal(16);
                        },
                      ),
                    ),

                    // dots
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(state.offers.length, (i) {
                        final active = i == state.selectedOffer;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: active ? 18 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: active ? AppColors.primaryButton : AppColors.textFieldBorder,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 20),

                    BannerSection(
                      title: 'Upcoming Event Banner',
                      items: state.upcoming,
                      onSeeAll: controller.onSeeAllUpcoming,
                      onItemTap: controller.onBannerTap,
                    ),

                    const SizedBox(height: 20),

                    BannerSection(
                      title: 'Popular Banner',
                      items: state.popular,
                      onSeeAll: controller.onSeeAllPopular,
                      onItemTap: controller.onBannerTap,
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
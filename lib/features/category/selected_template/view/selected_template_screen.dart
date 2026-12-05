import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/category/category_preference/data/pref_data.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/home/widgets/banner_item_card.dart';
import 'package:banner_app/features/preference_choose/datas/preference_datas.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectedTemplateScreen extends ConsumerStatefulWidget {
  final BannerModel banner;
  const SelectedTemplateScreen({super.key, required this.banner});

  @override
  ConsumerState<SelectedTemplateScreen> createState() => _SelectedTemplateScreenState();
}

class _SelectedTemplateScreenState extends ConsumerState<SelectedTemplateScreen> {
  bool saved = false;

  String? get categoryLabel {
    final match = PreferenceData.data.where((e) => e.id == widget.banner.categoryId).toList();


    return match.isNotEmpty ? match.first.label : widget.banner.categoryId;
  }

  @override
  Widget build(BuildContext context) {
    final banner = widget.banner;

    final related = CategoryBannerData.all.where((b) =>b.categoryId == banner.categoryId && b.subCategory == banner.subCategory && b.id != banner.id).toList();


    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: banner.subCategory ?? '',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: () => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.textFieldBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: AppCachedNetworkImage(
                          imageUrl : banner.imageUrl,
                          width: double.infinity,
                          height:220,
                          fit: BoxFit.cover,

                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Row(
                          children: [
                            _circleIcon(
                              saved ? AppIconWidget(assetPath: AssetImages.bookmarkselected) : AppIconWidget(assetPath: AssetImages.bookmarknotselected),
                                  () => setState(() => saved = !saved),
                            ),
                            const SizedBox(width: 8),
                            _circleIcon(AppIconWidget(assetPath: AssetImages.share), () {

                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    banner.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    categoryLabel ?? '',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryButton,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '₹ ${banner.price}',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            AppButton(title: 'Use this Template', onTap: (){},bgColor: AppColors.primaryButton,prefixIcon:AssetImages.usethistemplate),


            Center(
              child: TextButton(
                onPressed: () {
                  AppRoutes.pushNamed(AppRoutes.firstFormScreen,arguments: banner);

                },
                child: AppText(
                  text: 'Skip to Order',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryButton,

                ),
              ),
            ),

            if (related.isNotEmpty) ...[
              const SizedBox(height: 8),
              const AppText(
                text: 'Related Poster',
                fontSize: 16, fontWeight: FontWeight.w600,
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: related.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, i) => BannerItemCard(
                  item: related[i],
                  onTap: () => AppRoutes.replaceNamed(
                    AppRoutes.selectedTemplateScreen,
                    arguments: related[i],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(Widget icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 34,
        width: 34,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Center(child: icon),
      ),
    );
  }
}
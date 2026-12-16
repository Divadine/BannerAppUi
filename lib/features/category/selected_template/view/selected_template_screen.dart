import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/category/category_preference/data/pref_data.dart';
import 'package:banner_app/features/home/datas/home_data.dart';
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


    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: banner.title ,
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
                  AppText(text: 'off ${ banner.offer?.toStringAsFixed(0)}%', fontSize: 14, fontWeight: FontWeight.w600,color: AppColors.greenColor, ),
                  AppText(text: banner.title, fontSize: 14, fontWeight: FontWeight.w600 ),
                  const SizedBox(height: 4),
                  AppText(
                    text: banner.title,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greyText,

                  ),
                  //const SizedBox(height: 6),
                  Row(
                    spacing: 8,
                    children: [
                      AppText(
                        text : '₹ ${banner.price}',
                        fontSize: 15, fontWeight: FontWeight.w700
                      ),
                      AppText(
                        text : '₹ ${banner.price}',
                        fontSize: 15, fontWeight: FontWeight.w400,textDecoration: TextDecoration.lineThrough,color: AppColors.greyText ,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            AppButton(
                title: 'Use this Template',
                onTap: (){
                  AppRoutes.pushNamed(AppRoutes.mainScreenPhoto,arguments: banner);
            },
                bgColor: AppColors.primaryButton,prefixIcon:AssetImages.usethistemplate),
            const SizedBox(height: 10),
            AppButton(
                title: 'Skip to Order',
                onTap: (){
                  AppRoutes.pushNamed(AppRoutes.firstFormScreen,arguments: banner);
                },
                bgColor: Colors.transparent,
              textColor: AppColors.religionColor,
            ),
            const SizedBox(height: 12),
             AppText(
              text: 'Related Poster',
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: ListView.separated(
                itemCount: HomeData.popular.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context,index){
                    return BannerItemCard(
                      item: HomeData.popular[index],
                      onTap: () {  },
                    );
                  },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(width: 12,);
              },
              ),
            )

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
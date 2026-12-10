import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/datas/home_data.dart';
import 'package:banner_app/features/home/widgets/banner_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SavedBannerScreen  extends ConsumerStatefulWidget{
  const SavedBannerScreen({super.key});


  @override
  ConsumerState<SavedBannerScreen> createState() => _SavedBannerScreenState();

}

class _SavedBannerScreenState extends ConsumerState<SavedBannerScreen> {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Saved Banner',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,mainAxisSpacing: 10,
                    childAspectRatio: 0.75
                ),
                itemCount:HomeData.popular.length,
                itemBuilder: (context,index){
                  final item = HomeData.popular[index];

                  return BannerItemCard(
                    width: double.infinity,
                    item: item,
                    onTap: () {
                      AppRoutes.pushNamed(AppRoutes.selectedTemplateScreen,arguments: item);
                    },
                  );
                }
            ).pad(),
          )
        ],
      ),
    );
  }
}
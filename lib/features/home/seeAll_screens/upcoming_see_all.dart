import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/datas/home_data.dart';
import 'package:banner_app/features/home/views/home_controllers.dart';
import 'package:banner_app/features/home/views/home_provider.dart';
import 'package:banner_app/features/home/widgets/banner_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


enum SeeAllType { upcoming, popular,none }


class UpcomingSeeAll  extends ConsumerStatefulWidget{
  final SeeAllType type;
  const UpcomingSeeAll({super.key, required this.type});


  @override
  ConsumerState<UpcomingSeeAll> createState() => _UpcomingSeeAllState();

}

class _UpcomingSeeAllState extends ConsumerState<UpcomingSeeAll>{


  final TextEditingController searchController = TextEditingController();
  final searchedText = '';

  @override
  void dispose(){
    searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context){
    final state = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);

    final isUpcoming = widget.type == SeeAllType.upcoming;

    final all = isUpcoming ? state.upcoming : state.popular;

    final q = searchController.text.trim().toLowerCase();
    final items = q.isEmpty ? all : all.where((a) => a.title.toLowerCase().contains(q)).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: isUpcoming ? 'Upcoming Event Banner' : 'Popular Banner',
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
          SizedBox(height: 15,),
          AppTextField(
            hintText: 'Search Banner name or Occasion',
            textController: searchController,
            onChange: (v) => setState(() {}),
            onSubmit: (String p1) {  },
            prefixIcon: AppIconWidget(assetPath: AssetImages.searchIconBanner,).pad(15),

          ).padHorizontal(14),

          SizedBox(height: 15,),
          Expanded(
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  crossAxisSpacing: 10,mainAxisSpacing: 10,
                  childAspectRatio: 0.8
                ),
                itemCount:items.length,
                itemBuilder: (context,index){
                  final item = items[index];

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
      ).pad(),
    );
  }
}
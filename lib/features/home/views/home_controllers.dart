
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/home/models/offer_model.dart';
import 'package:banner_app/features/home/seeAll_screens/upcoming_see_all.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'home_notifier.dart';
import 'home_provider.dart';

class HomeControllers {
  HomeControllers(this.ref, this.isMounted);

  final WidgetRef ref;
  final bool Function() isMounted;

  final TextEditingController searchController = TextEditingController();
  final PageController pageController = PageController();

  HomeNotifier get notifier => ref.read(homeProvider.notifier);

  void onSearch(String value){
    notifier.onSearchChanged(value);
  }

  void onNotificationTap() {

    AppRoutes.pushNamed(AppRoutes.notificationScreen);
  }

  void onOfferChanged(int index) => notifier.onOfferChanged(index);


  void onSeeAllUpcoming() {
    AppRoutes.pushNamed(AppRoutes.upcomingSeeAll,arguments: SeeAllType.upcoming,);
  }

  void onSeeAllPopular() {
    AppRoutes.pushNamed(AppRoutes.upcomingSeeAll,arguments: SeeAllType.popular,);
  }

  void onBannerTap(BannerModel item) {
    AppRoutes.pushNamed(AppRoutes.selectedTemplateScreen,arguments: item,);
  }

  void onExplore() {
     AppRoutes.pushNamed( AppRoutes.upcomingSeeAll, arguments: SeeAllType.popular,);
  }

  void dispose() {
    searchController.dispose();
    pageController.dispose();
  }


}
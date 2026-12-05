
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/home/models/offer_model.dart';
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

  }

  void onOfferChanged(int index) => notifier.onOfferChanged(index);


  void onSeeAllUpcoming() {

  }

  void onSeeAllPopular() {

  }

  void onBannerTap(BannerModel item) {
     AppRoutes.pushNamed(AppRoutes.selectedTemplateScreen,arguments: item,);
  }

  void onExplore(OfferModel item) {
    // AppRoutes.pushNamed(AppRoutes.categoryScreen);
  }

  void dispose() {
    searchController.dispose();
    pageController.dispose();
  }


}
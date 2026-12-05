
import 'package:banner_app/features/home/datas/home_data.dart';
import 'package:banner_app/features/home/views/home_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeNotifier extends Notifier<HomeState>{

  @override
  HomeState build() {
    return HomeState(
      offers: HomeData.offers,
      upcoming: HomeData.upcoming,
      popular: HomeData.popular,
    );
  }

  void onOfferChanged(int index) {
    state = state.copyWith(selectedOffer: index);
  }

  void onSearchChanged(String value) {
    state = state.copyWith(query: value);
  }



}
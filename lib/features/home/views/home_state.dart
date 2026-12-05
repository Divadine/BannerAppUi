
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/home/models/offer_model.dart';

class HomeState {
  final List<BannerModel> upcoming;
  final List<BannerModel> popular;
  final List<OfferModel> offers;
  final String query;
  final int selectedOffer;

  HomeState({
     this.upcoming = const [],
     this.popular = const [],
     this.offers = const [],
     this.query = '',
     this.selectedOffer = 0,
  });

  List<BannerModel> filterUpcoming(){
    return filter(upcoming);
  }

  List<BannerModel> filterPopular(){
    return filter(popular);
  }

  List<BannerModel> filter(List<BannerModel> list) {
    final q = query.trim().toLowerCase();

    if(q.isEmpty){
      return list;
    }
    return list.where((e) => e.title == q).toList();

  }


  HomeState copyWith({
    List<BannerModel>? upcoming,
    List<BannerModel>? popular,
    List<OfferModel>? offers,
    String? query,
    int? selectedOffer,
}){
    return HomeState(
      upcoming: upcoming ?? this.upcoming,
      popular: popular ?? this.popular,
      offers: offers ?? this.offers,
      query: query ?? this.query,
      selectedOffer: selectedOffer ?? this.selectedOffer,
    );
  }
}

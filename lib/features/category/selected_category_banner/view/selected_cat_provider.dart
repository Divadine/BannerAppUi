import 'package:banner_app/features/category/category_preference/data/pref_data.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final bannerSearchProvider = StateProvider.autoDispose<String>((ref) => '');

final bannerSubCategoryProvider = StateProvider.autoDispose<String>((ref) => 'All');

final filteredBannersProvider = Provider.autoDispose.family<List<BannerModel>, String>((ref, categoryId) {

  final query = ref.watch(bannerSearchProvider).trim().toLowerCase();
  final sub = ref.watch(bannerSubCategoryProvider);

  return CategoryBannerData.all.where((b) {
    final inCategory = b.categoryId == categoryId;
    final inSub = sub == 'All' || b.subCategory == sub;
    final inSearch = query.isEmpty || b.title.toLowerCase().contains(query);
    return inCategory && inSub && inSearch;
  }).toList();
});
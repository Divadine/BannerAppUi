import 'package:banner_app/features/home/datas/home_data.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
// HomeData import (உங்க path படி)
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'search_state.dart';

class SearchNotifier extends Notifier<SearchState> {
  @override
  SearchState build() => const SearchState();

  List<BannerModel> get _all {
    final seen = <String>{};
    return [...HomeData.upcoming, ...HomeData.popular].where((b) => seen.add(b.id)) .toList();

  }


  void onQueryChanged(String value) {
    final q = value.trim().toLowerCase();

    final titles = <String>{};
    final suggestions = q.isEmpty ? <String>[]  : _all.map((b) => b.title).where((t) => t.toLowerCase().contains(q) && titles.add(t)).toList();

    state = state.copyWith(
      query: value,
      submitted: false,
      suggestions: suggestions,
    );
  }


  void submit(String value) {
    final q = value.trim();
    if (q.isEmpty) return;
    final lower = q.toLowerCase();

    final results = _all.where((b) => b.title.toLowerCase().contains(lower)).toList();


    final recent = [q, ...state.recent.where((r) => r != q)].take(6).toList();

    state = state.copyWith(
      query: q,
      submitted: true,
      results: results,
      suggestions: [],
      recent: recent,
    );
  }

  void clear() {
    state = state.copyWith(
      query: '',
      submitted: false,
      results: [],
      suggestions: [],
    );
  }

  void clearRecent() => state = state.copyWith(recent: []);
}
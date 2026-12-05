import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'search_provider.dart';

class SearchScreenController {
  SearchScreenController(this.ref);

  final WidgetRef ref;
  final TextEditingController searchText = TextEditingController();
  final FocusNode focus = FocusNode();

  get _notifier => ref.read(searchProvider.notifier);

  void onChanged(String value) => _notifier.onQueryChanged(value);

  void onSubmit(String value) {
    focus.unfocus();
    _notifier.submit(value);
  }


  void onPick(String value) {
    _setText(value);
    onSubmit(value);
  }

  void onClear() {
    searchText.clear();
    _notifier.clear();
  }

  void onBannerTap(BannerModel item) {

  }

  void onSeeAllPopular() {}

  void _setText(String value) {
    searchText.text = value;
    searchText.selection = TextSelection.fromPosition(TextPosition(offset: value.length));

  }

  void onFilterTap() {

  }
  void dispose() {
    searchText.dispose();
    focus.dispose();
  }
}
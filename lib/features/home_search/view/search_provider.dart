import 'package:banner_app/features/home_search/view/search_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'search_notifier.dart';
import 'search_state.dart';

final searchProvider =NotifierProvider.autoDispose<SearchNotifier, SearchState>(SearchNotifier.new);

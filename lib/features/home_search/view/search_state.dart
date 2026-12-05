import 'package:banner_app/features/home/models/banner_model.dart';

class SearchState {
  final String query;
  final bool submitted;
  final List<BannerModel> results;
  final List<String> suggestions;
  final List<String> recent;
  final List<String> recommended;

  const SearchState({
    this.query = '',
    this.submitted = false,
    this.results = const [],
    this.suggestions = const [],
    this.recent = const [],
    this.recommended = const [
      'Politics Posters',
      'Birthday Posters',
      'Wedding Posters',
      'Festival Posters',
      'Business Posters',
    ],
  });

  SearchState copyWith({
    String? query,
    bool? submitted,
    List<BannerModel>? results,
    List<String>? suggestions,
    List<String>? recent,
  }) {
    return SearchState(
      query: query ?? this.query,
      submitted: submitted ?? this.submitted,
      results: results ?? this.results,
      suggestions: suggestions ?? this.suggestions,
      recent: recent ?? this.recent,
      recommended: recommended,
    );
  }
}
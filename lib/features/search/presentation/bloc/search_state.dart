import 'package:books_app_yudin/features/search/domain/entities/book_search_result.dart';

enum SearchStatus { initial, loading, success, empty, failure }

final class SearchState {
  final SearchStatus status;
  final List<SearchResultEntity> results;
  final String query;
  final int page;
  final bool hasMore;

  const SearchState({
    required this.status,
    required this.results,
    required this.query,
    required this.page,
    required this.hasMore,
  });

  factory SearchState.initial() {
    return const SearchState(
      status: SearchStatus.initial,
      results: [],
      query: "",
      page: 1,
      hasMore: false,
    );
  }

  SearchState copyWith({
    SearchStatus? status,
    List<SearchResultEntity>? results,
    String? query,
    int? page,
    bool? hasMore,
  }) {
    return SearchState(
      status: status ?? this.status,
      results: results ?? this.results,
      query: query ?? this.query,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

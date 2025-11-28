sealed class SearchEvent {}

final class SearchQueryChanged extends SearchEvent {
  final String query;
  SearchQueryChanged({required this.query});
}

final class SearchLoadMore extends SearchEvent {}

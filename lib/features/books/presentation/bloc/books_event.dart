sealed class BooksEvent {}

final class FetchPopularBooksEvent extends BooksEvent {
  final String? limit;
  FetchPopularBooksEvent({this.limit});
}

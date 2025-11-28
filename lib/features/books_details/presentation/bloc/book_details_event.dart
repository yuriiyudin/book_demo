sealed class BookDetailsEvent {}

final class FetchBookDetailsEvent extends BookDetailsEvent {
  final String bookId;
  FetchBookDetailsEvent({required this.bookId});
}

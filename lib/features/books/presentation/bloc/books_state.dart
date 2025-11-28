import 'package:books_app_yudin/features/books/domain/entities/book_entity.dart';

enum BookStateStatus { loading, success, failure, empty }

// discounted books added for example, for future logic seperation
// if we will need to fetch another kind of books

final class BooksState {
  final BookStateStatus status;
  final String? message;
  final List<BookEntity> popularBooks;
  final List<BookEntity> discountedBooks;
  BooksState({
    required this.status,
    required this.popularBooks,
    required this.discountedBooks,
    this.message,
  });

  factory BooksState.initila() {
    return BooksState(
      status: BookStateStatus.loading,
      discountedBooks: [],
      popularBooks: [],
    );
  }

  BooksState copyWith({
    BookStateStatus? status,
    List<BookEntity>? popularBooks,
    List<BookEntity>? discountedBooks,
    String? message,
  }) {
    return BooksState(
      message: message ?? this.message,
      status: status ?? this.status,
      popularBooks: popularBooks ?? this.popularBooks,
      discountedBooks: discountedBooks ?? this.discountedBooks,
    );
  }
}

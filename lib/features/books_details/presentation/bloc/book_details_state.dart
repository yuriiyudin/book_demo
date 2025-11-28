import 'package:books_app_yudin/features/books_details/domain/entities/book_details_entity.dart';

enum BookDetailsStatus { loading, success, failure }

final class BookDetailsState {
  final BookDetailsStatus status;
  final BookDetailsEntity? bookDetails;
  BookDetailsState({required this.status, required this.bookDetails});

  factory BookDetailsState.initial() {
    return BookDetailsState(
      status: BookDetailsStatus.loading,
      bookDetails: null,
    );
  }

  BookDetailsState copyWith({
    BookDetailsEntity? bookDetails,
    BookDetailsStatus? status,
  }) {
    return BookDetailsState(
      status: status ?? this.status,
      bookDetails: bookDetails ?? this.bookDetails,
    );
  }
}

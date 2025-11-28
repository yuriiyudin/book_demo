import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/core/usecase/usecase.dart';
import 'package:books_app_yudin/features/books_details/domain/entities/book_details_entity.dart';
import 'package:books_app_yudin/features/books_details/domain/repositories/book_details_repository.dart';
import 'package:dartz/dartz.dart';

class FetchBookDetailsUsecase
    implements Usecase<BookDetailsEntity, FetchBookDetailsParams> {
  final BookDetailsRepository _bookDetailsRepository;
  FetchBookDetailsUsecase(this._bookDetailsRepository);
  @override
  Future<Either<Failure, BookDetailsEntity>> call(
    FetchBookDetailsParams params,
  ) async {
    return await _bookDetailsRepository.fetchBookDetails(bookId: params.bookId);
  }
}

class FetchBookDetailsParams {
  final String bookId;
  const FetchBookDetailsParams({required this.bookId});
}

import 'package:books_app_yudin/core/exceptions/exceptions.dart';
import 'package:dartz/dartz.dart';
import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/features/books_details/data/remote_data_sources/book_details_remote_data_source.dart';
import 'package:books_app_yudin/features/books_details/domain/entities/book_details_entity.dart';
import 'package:books_app_yudin/features/books_details/domain/repositories/book_details_repository.dart';

class BookDetailsRepositoryImpl implements BookDetailsRepository {
  final BookDetailsRemoteDataSource bookDetailsRemoteDataSource;
  BookDetailsRepositoryImpl({required this.bookDetailsRemoteDataSource});
  @override
  Future<Either<Failure, BookDetailsEntity>> fetchBookDetails({
    required String bookId,
  }) async {
    try {
      final result = await bookDetailsRemoteDataSource.fetchBookDetails(
        bookId: bookId,
      );
      return right(result.toEntity());
    } on AppException catch (e) {
      return left(Failure(message: e.message));
    }
  }
}

import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/features/books_details/domain/entities/book_details_entity.dart';
import 'package:dartz/dartz.dart';

abstract class BookDetailsRepository {
  Future<Either<Failure, BookDetailsEntity>> fetchBookDetails({
    required String bookId,
  });
}

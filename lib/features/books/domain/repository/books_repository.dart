import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/features/books/domain/entities/book_entity.dart';
import 'package:dartz/dartz.dart';

//  repo name just books, because later maybe we need to fetch
//  another kind of books
abstract class BooksRepository {
  Future<Either<Failure, List<BookEntity>>> fetchPopularBooks({String? limit});
}

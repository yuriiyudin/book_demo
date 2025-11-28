import 'package:books_app_yudin/core/exceptions/exceptions.dart';
import 'package:dartz/dartz.dart';
import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/features/books/data/remote_data_sources/popular_book_remote_data_source.dart';
import 'package:books_app_yudin/features/books/domain/entities/book_entity.dart';
import 'package:books_app_yudin/features/books/domain/repository/books_repository.dart';

//  repo name just books, because later maybe we need to fetch
//  another kind of books
class BooksRepositoryImpl implements BooksRepository {
  BooksRemoteDataSource popularBookRemoteDataSource;
  BooksRepositoryImpl({required this.popularBookRemoteDataSource});
  @override
  Future<Either<Failure, List<BookEntity>>> fetchPopularBooks({
    String? limit,
  }) async {
    try {
      final result = await popularBookRemoteDataSource.fetchPopularBooks(limit);
      return right(result.toEntity());
    } on AppException catch (e) {
      return left(Failure(message: e.message));
    }
  }
}

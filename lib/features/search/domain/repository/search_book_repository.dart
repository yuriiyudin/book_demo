import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/features/search/domain/entities/book_search_result.dart';
import 'package:dartz/dartz.dart';

abstract class SearchRepository {
  Future<Either<Failure, List<SearchResultEntity>>> searchBooks({
    required String query,
    required int page,
    int limit = 20,
  });
}

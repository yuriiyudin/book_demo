import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/features/search/domain/entities/book_search_result.dart';
import 'package:books_app_yudin/features/search/domain/repository/search_book_repository.dart';
import 'package:dartz/dartz.dart';

class SearchBooksUsecase {
  final SearchRepository repository;

  SearchBooksUsecase({required this.repository});

  Future<Either<Failure, List<SearchResultEntity>>> call(
    SearchBooksParams params,
  ) async {
    return await repository.searchBooks(
      query: params.query,
      page: params.page,
      limit: params.limit,
    );
  }
}

class SearchBooksParams {
  final String query;
  final int page;
  final int limit;

  SearchBooksParams({required this.query, required this.page, this.limit = 20});
}

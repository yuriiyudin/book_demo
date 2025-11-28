import 'package:books_app_yudin/core/exceptions/exceptions.dart';
import 'package:books_app_yudin/features/search/data/remote_data_sources/search_book_remote_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/features/search/domain/entities/book_search_result.dart';
import 'package:books_app_yudin/features/search/domain/repository/search_book_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SearchResultEntity>>> searchBooks({
    required String query,
    required int page,
    int limit = 20,
  }) async {
    try {
      final result = await remoteDataSource.searchBooks(
        query: query,
        page: page,
        limit: limit,
      );

      return right(result.toSearchResultEntityList());
    } on AppException catch (e) {
      return left(Failure(message: e.message));
    } catch (e) {
      return left(Failure(message: 'Unexpected error occurred'));
    }
  }
}

import 'package:books_app_yudin/core/failure/failure.dart';
import 'package:books_app_yudin/core/usecase/usecase.dart';
import 'package:books_app_yudin/features/books/domain/entities/book_entity.dart';
import 'package:books_app_yudin/features/books/domain/repository/books_repository.dart';
import 'package:dartz/dartz.dart';

class FetchPopularBooksUsecase
    implements Usecase<List<BookEntity>, FetchPopularBooksParams> {
  final BooksRepository _popularBooksRepository;
  FetchPopularBooksUsecase(this._popularBooksRepository);
  @override
  Future<Either<Failure, List<BookEntity>>> call(
    FetchPopularBooksParams params,
  ) async {
    final result = await _popularBooksRepository.fetchPopularBooks(
      limit: params.limit,
    );
    return result;
  }
}

class FetchPopularBooksParams {
  String? limit;
  FetchPopularBooksParams({this.limit});
}

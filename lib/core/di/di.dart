import 'package:books_app_yudin/core/network/api_client.dart';
import 'package:books_app_yudin/core/services/favorite_books_local_service.dart';
import 'package:books_app_yudin/core/theme/theme_notifier.dart';
import 'package:books_app_yudin/features/books/data/remote_data_sources/popular_book_remote_data_source.dart';
import 'package:books_app_yudin/features/books/data/repository/popular_books_repository_impl.dart';
import 'package:books_app_yudin/features/books/domain/repository/books_repository.dart';
import 'package:books_app_yudin/features/books/domain/usecases/fetch_popular_books_usecase.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_bloc.dart';
import 'package:books_app_yudin/features/books_details/data/remote_data_sources/book_details_remote_data_source.dart';
import 'package:books_app_yudin/features/books_details/data/repository/book_details_repository_impl.dart';
import 'package:books_app_yudin/features/books_details/domain/repositories/book_details_repository.dart';
import 'package:books_app_yudin/features/books_details/domain/usecases/fetch_book_details_usecase.dart';
import 'package:books_app_yudin/features/books_details/presentation/bloc/book_details_bloc.dart';
import 'package:books_app_yudin/features/search/data/remote_data_sources/search_book_remote_data_source.dart';
import 'package:books_app_yudin/features/search/data/repository/search_repository_impl.dart';
import 'package:books_app_yudin/features/search/domain/repository/search_book_repository.dart';
import 'package:books_app_yudin/features/search/domain/usecases/search_book_usecase.dart';
import 'package:books_app_yudin/features/search/presentation/bloc/search_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final di = GetIt.instance;

Future<void> initDi() async {
  // Shared Preferances
  final sharedPreferences = await SharedPreferences.getInstance();
  di.registerSingleton(sharedPreferences);

  // Theme Notifier
  di.registerSingleton(ThemeNotifier(sharedPreferences: sharedPreferences));

  // Api Client
  di.registerSingleton(ApiClient.instance);

  // Favorite books service
  di.registerSingleton(FavoriteBooksLocalService(sharedPreferences: di()));

  // Books bloc
  booksBloc();
  booksDetailsBloc();
  searchBooksBloc();
}

//** BLOCS **//

void booksBloc() {
  di
    // data
    ..registerSingleton<BooksRemoteDataSource>(
      BooksRemoteWebServerSource(apiClient: di()),
    )
    // repo
    ..registerSingleton<BooksRepository>(
      BooksRepositoryImpl(popularBookRemoteDataSource: di()),
    )
    // usecases
    ..registerSingleton(FetchPopularBooksUsecase(di()))
    // bloc
    ..registerFactory(() => BooksBloc(fetchPopularBooksUsecase: di()));
}

void booksDetailsBloc() {
  di
    // data
    ..registerSingleton<BookDetailsRemoteDataSource>(
      BookDetailsWebServerSourceImpl(apiClient: di()),
    )
    // repo
    ..registerSingleton<BookDetailsRepository>(
      BookDetailsRepositoryImpl(bookDetailsRemoteDataSource: di()),
    )
    // usecases
    ..registerSingleton(FetchBookDetailsUsecase(di()))
    // bloc
    ..registerFactory(() => BookDetailsBloc(fetchBookDetailsUsecase: di()));
}

void searchBooksBloc() {
  di
    // data
    ..registerSingleton<SearchRemoteDataSource>(
      SearchRemoteDataSourceImpl(apiClient: di()),
    )
    // repo
    ..registerSingleton<SearchRepository>(
      SearchRepositoryImpl(remoteDataSource: di()),
    )
    // usecase
    ..registerSingleton(SearchBooksUsecase(repository: di()))
    // bloc
    ..registerFactory(() => SearchBloc(usecase: di()));
}

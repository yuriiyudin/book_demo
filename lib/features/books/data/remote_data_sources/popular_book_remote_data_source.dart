// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:books_app_yudin/core/exceptions/exceptions.dart';
import 'package:books_app_yudin/core/network/api_client.dart';
import 'package:books_app_yudin/core/network/endpoints.dart';
import 'package:books_app_yudin/features/books/data/models/popular_books_response_model.dart';

//  repo name just books, because later maybe we need to fetch
//  another kind of books
abstract class BooksRemoteDataSource {
  Future<PopularBooksResponseModel> fetchPopularBooks(String? limit);
}

class BooksRemoteWebServerSource implements BooksRemoteDataSource {
  final ApiClient apiClient;
  BooksRemoteWebServerSource({required this.apiClient});
  @override
  Future<PopularBooksResponseModel> fetchPopularBooks(String? limit) async {
    try {
      final response = await apiClient.dio.get(
        ApiEndpoints.popularBooks,
        queryParameters: limit != null ? {'limit': limit} : null,
      );
      return PopularBooksResponseModel.fromJson(response.data);
    } catch (e, st) {
      // Can add some logger for example TALKER to log "e" and "st"
      throw AppException(message: 'Failed to fetch popular books');
    }
  }
}

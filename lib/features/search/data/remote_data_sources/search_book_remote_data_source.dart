import 'package:books_app_yudin/core/exceptions/exceptions.dart';
import 'package:books_app_yudin/core/network/api_client.dart';
import 'package:books_app_yudin/core/network/endpoints.dart';

import 'package:books_app_yudin/features/search/data/models/search_model_response.dart';

abstract class SearchRemoteDataSource {
  Future<SearchResponseModel> searchBooks({
    required String query,
    required int page,
    required int limit,
  });
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final ApiClient apiClient;

  SearchRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<SearchResponseModel> searchBooks({
    required String query,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await apiClient.dio.get(
        ApiEndpoints.searchBooks(query: query, page: page, limit: limit),
      );
      return SearchResponseModel.fromJson(response.data);
    } catch (_) {
      throw AppException(message: 'Failed to fetch search results');
    }
  }
}

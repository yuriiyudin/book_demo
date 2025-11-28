// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:books_app_yudin/core/exceptions/exceptions.dart';
import 'package:books_app_yudin/core/network/api_client.dart';
import 'package:books_app_yudin/core/network/endpoints.dart';
import 'package:books_app_yudin/features/books_details/data/models/book_details_response_model.dart';

abstract class BookDetailsRemoteDataSource {
  Future<WorkResponseModel> fetchBookDetails({required String bookId});
}

class BookDetailsWebServerSourceImpl implements BookDetailsRemoteDataSource {
  final ApiClient apiClient;
  BookDetailsWebServerSourceImpl({required this.apiClient});
  @override
  Future<WorkResponseModel> fetchBookDetails({required String bookId}) async {
    try {
      final response = await apiClient.dio.get(
        ApiEndpoints.bookDetails(id: bookId),
      );
      return WorkResponseModel.fromJson(response.data);
    } catch (e, st) {
      // can add later logger for example Talker
      throw AppException(message: 'Failed to fetch book details');
    }
  }
}

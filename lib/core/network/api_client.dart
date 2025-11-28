import 'package:dio/dio.dart';

class ApiClient {
  ApiClient._internal();

  // add callbacks to interceptor later
  late final dio = Dio()..interceptors.add(InterceptorsWrapper());

  static final _instance = ApiClient._internal();
  static ApiClient get instance => _instance;
}

class ApiEndpoints {
  static const _BASE_URL = 'https://openlibrary.org';

  static const String popularBooks = '$_BASE_URL/subjects/bestseller.json';

  static String bookDetails({required String id}) =>
      '$_BASE_URL/works/$id.json';

  static String searchBooks({
    required String query,
    required int page,
    required int limit,
  }) => '$_BASE_URL/search.json?q=$query&page=$page&limit=$limit';
}

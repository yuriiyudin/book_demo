import 'package:shared_preferences/shared_preferences.dart';

class FavoriteBooksLocalService {
  final SharedPreferences sharedPreferences;
  FavoriteBooksLocalService({required this.sharedPreferences});

  bool checkIsFavoriteBook(String bookId) {
    final isFavorite = sharedPreferences.getString(bookId);

    return isFavorite != null;
  }

  Future<void> addOrRemoveBookFromFavorite(String bookId) async {
    final isBookFavorite = sharedPreferences.getString(bookId) != null;
    if (isBookFavorite) {
      await sharedPreferences.remove(bookId);
    } else {
      sharedPreferences.setString(bookId, 'favorite');
    }
  }
}

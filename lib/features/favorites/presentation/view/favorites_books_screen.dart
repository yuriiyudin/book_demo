import 'package:books_app_yudin/core/di/di.dart';
import 'package:books_app_yudin/core/services/favorite_books_local_service.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_bloc.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_event.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_state.dart';
import 'package:books_app_yudin/features/books_details/presentation/view/book_details_screen.dart';
import 'package:books_app_yudin/features/books/presentation/widgets/book_item_widget.dart';
import 'package:books_app_yudin/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesBooksScreen extends StatefulWidget {
  const FavoritesBooksScreen({super.key});

  @override
  State<FavoritesBooksScreen> createState() => _FavoritesBooksScreenState();
}

class _FavoritesBooksScreenState extends State<FavoritesBooksScreen>
    with RouteAware {
  @override
  void initState() {
    super.initState();

    context.read<BooksBloc>().add(FetchPopularBooksEvent());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BooksBloc, BooksState>(
      builder: (context, state) {
        if (state.status == BookStateStatus.loading) {
          return Center(child: CircularProgressIndicator());
        } else if (state.status == BookStateStatus.success &&
            state.popularBooks.isEmpty) {
          return Center(child: Text('No favorites books'));
        } else if (state.status == BookStateStatus.success) {
          final favorites = state.popularBooks
              .where(
                (book) => di
                    .get<FavoriteBooksLocalService>()
                    .checkIsFavoriteBook(book.id),
              )
              .toList();
          return Center(
            child: Column(
              children: [
                Text('Favorites books', style: TextStyle(fontSize: 30)),
                Expanded(
                  child: GridView.builder(
                    padding: EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      crossAxisCount: 2,
                    ),
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      final book = favorites[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  BookDetailsScreen(book: book),
                            ),
                          );
                        },
                        child: BookItemWidget(book: book, isFavorite: true),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}

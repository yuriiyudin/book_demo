import 'package:books_app_yudin/core/common/widgets/custom_app_bar.dart';
import 'package:books_app_yudin/core/di/di.dart';
import 'package:books_app_yudin/core/services/favorite_books_local_service.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_bloc.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_event.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_state.dart';
import 'package:books_app_yudin/features/books_details/presentation/view/book_details_screen.dart';
import 'package:books_app_yudin/features/books/presentation/widgets/book_item_widget.dart';
import 'package:books_app_yudin/features/favorites/presentation/view/favorites_books_screen.dart';
import 'package:books_app_yudin/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopulaBooksScreen extends StatefulWidget {
  const PopulaBooksScreen({super.key});

  @override
  State<PopulaBooksScreen> createState() => _PopulaBooksScreenState();
}

class _PopulaBooksScreenState extends State<PopulaBooksScreen> with RouteAware {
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
          return Center(child: Text('No books'));
        } else if (state.status == BookStateStatus.success) {
          return Center(
            child: Column(
              children: [
                Text('Popular books', style: TextStyle(fontSize: 30)),
                Expanded(
                  child: GridView.builder(
                    padding: EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      crossAxisCount: 2,
                    ),
                    itemCount: state.popularBooks.length,
                    itemBuilder: (context, index) {
                      final book = state.popularBooks[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  BookDetailsScreen(book: book),
                            ),
                          );
                        },
                        child: BookItemWidget(
                          book: book,
                          isFavorite: di
                              .get<FavoriteBooksLocalService>()
                              .checkIsFavoriteBook(book.id),
                        ),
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

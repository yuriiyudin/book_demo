import 'package:books_app_yudin/core/common/widgets/custom_app_bar.dart';
import 'package:books_app_yudin/core/constants/app_colors.dart';
import 'package:books_app_yudin/core/di/di.dart';
import 'package:books_app_yudin/core/services/favorite_books_local_service.dart';
import 'package:books_app_yudin/features/books/domain/entities/book_entity.dart';

import 'package:books_app_yudin/features/books_details/presentation/bloc/book_details_bloc.dart';
import 'package:books_app_yudin/features/books_details/presentation/bloc/book_details_event.dart';
import 'package:books_app_yudin/features/books_details/presentation/bloc/book_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({super.key, required this.book});
  final BookEntity book;

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  @override
  void initState() {
    context.read<BookDetailsBloc>().add(
      FetchBookDetailsEvent(bookId: widget.book.id),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<BookDetailsBloc, BookDetailsState>(
          builder: (context, state) {
            if (state.status == BookDetailsStatus.loading) {
              return Center(child: CircularProgressIndicator());
            } else if (state.status == BookDetailsStatus.success) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.6,
                            child: Text(
                              state.bookDetails!.title,
                              style: TextStyle(fontSize: 40),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () async {
                            await di
                                .get<FavoriteBooksLocalService>()
                                .addOrRemoveBookFromFavorite(widget.book.id)
                                .then((_) {
                                  if (mounted) {
                                    setState(() {});
                                  }
                                });
                          },
                          icon: Icon(
                            di
                                    .get<FavoriteBooksLocalService>()
                                    .checkIsFavoriteBook(widget.book.id)
                                ? Icons.favorite
                                : Icons.favorite_border_outlined,
                            size: 50,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(state.bookDetails!.description),
                          // Text(
                          //   'Author: ${widget.book.author}',
                          //   style: TextStyle(
                          //     fontSize: 18,
                          //   ).copyWith(color: AppColors.grey),
                          // ),
                          // Text(
                          //   'Published: ${widget.book.firstPublishYear}',
                          //   style: TextStyle(
                          //     fontSize: 18,
                          //   ).copyWith(color: AppColors.grey),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}

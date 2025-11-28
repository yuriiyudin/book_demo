import 'package:books_app_yudin/features/books_details/domain/usecases/fetch_book_details_usecase.dart';
import 'package:books_app_yudin/features/books_details/presentation/bloc/book_details_event.dart';
import 'package:books_app_yudin/features/books_details/presentation/bloc/book_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsBloc extends Bloc<BookDetailsEvent, BookDetailsState> {
  final FetchBookDetailsUsecase _fetchBookDetailsUsecase;
  BookDetailsBloc({required FetchBookDetailsUsecase fetchBookDetailsUsecase})
    : _fetchBookDetailsUsecase = fetchBookDetailsUsecase,
      super(BookDetailsState.initial()) {
    on<FetchBookDetailsEvent>(_onFetchBookDetailsEvent);
  }

  Future<void> _onFetchBookDetailsEvent(
    FetchBookDetailsEvent event,
    Emitter<BookDetailsState> emit,
  ) async {
    emit(state.copyWith(status: BookDetailsStatus.loading));
    final result = await _fetchBookDetailsUsecase.call(
      FetchBookDetailsParams(bookId: event.bookId),
    );
    result.fold(
      (l) => emit(state.copyWith(status: BookDetailsStatus.failure)),
      (r) => emit(
        state.copyWith(bookDetails: r, status: BookDetailsStatus.success),
      ),
    );
  }
}

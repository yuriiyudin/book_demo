import 'package:books_app_yudin/features/books/domain/usecases/fetch_popular_books_usecase.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_event.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  final FetchPopularBooksUsecase _fetchPopularBooksUsecase;
  BooksBloc({required FetchPopularBooksUsecase fetchPopularBooksUsecase})
    : _fetchPopularBooksUsecase = fetchPopularBooksUsecase,
      super(BooksState.initila()) {
    on<FetchPopularBooksEvent>(_onFetchPopularBooksEvent);
  }

  Future<void> _onFetchPopularBooksEvent(
    FetchPopularBooksEvent event,
    Emitter<BooksState> emit,
  ) async {
    emit(state.copyWith(status: BookStateStatus.loading));
    final result = await _fetchPopularBooksUsecase.call(
      FetchPopularBooksParams(limit: event.limit),
    );
    result.fold(
      (l) => emit(
        state.copyWith(status: BookStateStatus.failure, message: l.message),
      ),
      (r) => emit(
        state.copyWith(popularBooks: r, status: BookStateStatus.success),
      ),
    );
  }
}

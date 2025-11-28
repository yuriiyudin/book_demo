import 'package:books_app_yudin/features/search/domain/usecases/search_book_usecase.dart';
import 'package:books_app_yudin/features/search/presentation/bloc/search_event.dart';
import 'package:books_app_yudin/features/search/presentation/bloc/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchBooksUsecase _usecase;

  SearchBloc({required SearchBooksUsecase usecase})
    : _usecase = usecase,
      super(SearchState.initial()) {
    on<SearchQueryChanged>(_onSearchQueryChanged);
    on<SearchLoadMore>(_onSearchLoadMore);
  }

  Future<void> _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(SearchState.initial());
      return;
    }

    emit(
      state.copyWith(
        status: SearchStatus.loading,
        query: event.query,
        page: 1,
        results: [],
      ),
    );

    final result = await _usecase.call(
      SearchBooksParams(query: event.query, page: 1),
    );

    result.fold((l) => emit(state.copyWith(status: SearchStatus.failure)), (r) {
      if (r.isEmpty) {
        emit(state.copyWith(status: SearchStatus.empty));
      } else {
        emit(
          state.copyWith(
            status: SearchStatus.success,
            results: r,
            page: 1,
            hasMore: r.length == 20,
          ),
        );
      }
    });
  }

  Future<void> _onSearchLoadMore(
    SearchLoadMore event,
    Emitter<SearchState> emit,
  ) async {
    if (!state.hasMore || state.status == SearchStatus.loading) return;

    final nextPage = state.page + 1;

    final result = await _usecase.call(
      SearchBooksParams(query: state.query, page: nextPage),
    );

    result.fold((l) => emit(state.copyWith(status: SearchStatus.failure)), (r) {
      final allResults = [...state.results, ...r];

      emit(
        state.copyWith(
          status: SearchStatus.success,
          results: allResults,
          page: nextPage,
          hasMore: r.length == 20,
        ),
      );
    });
  }
}

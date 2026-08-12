import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/search_bar/search_services.dart';

class SearchState {
  final String query;
  final bool isLoading;
  final SearchResult? result;
  final String? error;
  final bool isVisible;

  const SearchState({
    this.query = '',
    this.isLoading = false,
    this.result,
    this.error,
    this.isVisible = false,
  });

  SearchState copyWith({
    String? query,
    bool? isLoading,
    SearchResult? result,
    String? error,
    bool? isVisible,
    bool clearResult = false,
    bool clearError = false,
  }) {
    return SearchState(
      query: query ?? this.query,
      isLoading: isLoading ?? this.isLoading,
      result: clearResult ? null : (result ?? this.result),
      error: clearError ? null : (error ?? this.error),
      isVisible: isVisible ?? this.isVisible,
    );
  }
}

class SearchNotifier extends StateNotifier<SearchState> {
  final SearchService _service;

  SearchNotifier(this._service) : super(const SearchState());

  Future<void> search(String keyword) async {
    if (keyword.trim().isEmpty) {
      state = const SearchState(isVisible: false);
      return;
    }

    state = state.copyWith(
      query: keyword,
      isLoading: true,
      isVisible: true,
      clearError: true,
    );

    try {
      final result = await _service.search(keyword);
      state = state.copyWith(
        isLoading: false,
        result: result,
        isVisible: true,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
        isVisible: true,
        clearResult: true,
      );
    }
  }

  void clear() {
    state = const SearchState(isVisible: false);
  }

  void hideDropdown() {
    state = state.copyWith(isVisible: false);
  }
}

final searchProvider =
StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier(SearchService());
});
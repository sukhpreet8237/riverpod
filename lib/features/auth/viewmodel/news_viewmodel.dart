import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/news_repository.dart';
import 'package:riverpod_sm_practise/features/auth/model/news_model.dart';

final newsProvider = StateNotifierProvider<NewsNotifier,NewsState>((ref) {
  return NewsNotifier();
});

class NewsNotifier extends StateNotifier<NewsState> {
  NewsNotifier() : super(NewsState());

  final _repo = NewsRepository();

  Future<void> fetchNews() async {
    try {
      state = state.copyWith(isLoading: true);

      final data = await _repo.fetchNews();

      state = state.copyWith(
        newsList: data,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }
}

class NewsState {
  final bool isLoading;
  final List<News> newsList;

  NewsState({
    this.isLoading = false,
    this.newsList = const [],
});

  NewsState copyWith({
    bool? isLoading,
    List<News>? newsList,
}){
    return NewsState(
      isLoading: isLoading ?? this.isLoading,
      newsList: newsList ?? this.newsList,
    );
  }
}
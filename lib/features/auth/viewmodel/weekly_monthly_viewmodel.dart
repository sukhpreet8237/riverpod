// ============================================================
//  weekly_monthly_viewmodel.dart
//  State/notifiers for the "This Week" and "Monthly" exhibition
//  listings — kept separate from ExhibitionViewModel since they
//  have their own pagination lifecycle and (for monthly) a
//  month/year selector.
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/exhibition_repository.dart';
import '../model/exhibition_model.dart';
import 'exhibition_viewmodel.dart' show exhibitionRepositoryProvider;

// ─────────────────────────────────────────────────────────────
// THIS WEEK
// ─────────────────────────────────────────────────────────────
class ThisWeekState {
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final List<Exhibition> exhibitions;
  final int page;
  final int totalPages;

  const ThisWeekState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.exhibitions = const [],
    this.page = 1,
    this.totalPages = 1,
  });

  ThisWeekState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    List<Exhibition>? exhibitions,
    int? page,
    int? totalPages,
  }) {
    return ThisWeekState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
      exhibitions: exhibitions ?? this.exhibitions,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
    );
  }
}

class ThisWeekViewModel extends StateNotifier<ThisWeekState> {
  final ExhibitionRepository _repository;

  ThisWeekViewModel(this._repository) : super(const ThisWeekState()) {
    fetch();
  }

  Future<void> fetch() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _repository.fetchThisWeek(page: 1);
      state = state.copyWith(
        isLoading: false,
        exhibitions: response.data,
        page: response.page,
        totalPages: response.totalPages,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || state.page >= state.totalPages) return;
    state = state.copyWith(isLoadingMore: true);
    final nextPage = state.page + 1;
    try {
      final response = await _repository.fetchThisWeek(page: nextPage);
      state = state.copyWith(
        isLoadingMore: false,
        exhibitions: [...state.exhibitions, ...response.data],
        page: response.page,
        totalPages: response.totalPages,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }
}

final thisWeekProvider =
    StateNotifierProvider<ThisWeekViewModel, ThisWeekState>(
  (ref) => ThisWeekViewModel(ref.read(exhibitionRepositoryProvider)),
);

// ─────────────────────────────────────────────────────────────
// MONTHLY
// ─────────────────────────────────────────────────────────────
class MonthYear {
  final int month;
  final int year;
  const MonthYear(this.month, this.year);

  MonthYear next() => month == 12 ? MonthYear(1, year + 1) : MonthYear(month + 1, year);
  MonthYear previous() => month == 1 ? MonthYear(12, year - 1) : MonthYear(month - 1, year);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MonthYear && other.month == month && other.year == year;

  @override
  int get hashCode => Object.hash(month, year);
}

class MonthlyState {
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final List<Exhibition> exhibitions;
  final int page;
  final int totalPages;
  final int total;

  const MonthlyState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.exhibitions = const [],
    this.page = 1,
    this.totalPages = 1,
    this.total = 0,
  });

  MonthlyState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    List<Exhibition>? exhibitions,
    int? page,
    int? totalPages,
    int? total,
  }) {
    return MonthlyState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
      exhibitions: exhibitions ?? this.exhibitions,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      total: total ?? this.total,
    );
  }
}

class MonthlyViewModel extends StateNotifier<MonthlyState> {
  final ExhibitionRepository _repository;
  final MonthYear monthYear;

  MonthlyViewModel(this._repository, this.monthYear) : super(const MonthlyState()) {
    fetch();
  }

  Future<void> fetch() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _repository.fetchMonthly(
        month: monthYear.month,
        year: monthYear.year,
        page: 1,
      );
      state = state.copyWith(
        isLoading: false,
        exhibitions: response.data,
        page: response.page,
        totalPages: response.totalPages,
        total: response.total,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || state.page >= state.totalPages) return;
    state = state.copyWith(isLoadingMore: true);
    final nextPage = state.page + 1;
    try {
      final response = await _repository.fetchMonthly(
        month: monthYear.month,
        year: monthYear.year,
        page: nextPage,
      );
      state = state.copyWith(
        isLoadingMore: false,
        exhibitions: [...state.exhibitions, ...response.data],
        page: response.page,
        totalPages: response.totalPages,
        total: response.total,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }
}

/// Keyed by month/year so switching months keeps each month's
/// results cached instead of refetching every time you go back.
final monthlyProvider =
    StateNotifierProvider.family<MonthlyViewModel, MonthlyState, MonthYear>(
  (ref, monthYear) =>
      MonthlyViewModel(ref.read(exhibitionRepositoryProvider), monthYear),
);

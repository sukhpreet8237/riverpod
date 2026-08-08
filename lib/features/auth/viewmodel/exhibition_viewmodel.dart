// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/core/network/api_client.dart';
// import '../data/exhibition_repository.dart';
// import '../model/exhibition_model.dart';
//
// class ExhibitionState {
//   final bool isLoading;
//   final String? error;
//   final List<Exhibition> exhibitions;
//
//   ExhibitionState({
//     this.isLoading = false,
//     this.error,
//     this.exhibitions = const [],
//   });
//
//   ExhibitionState copyWith({
//     bool? isLoading,
//     String? error,
//     List<Exhibition>? exhibitions,
//   }) {
//     return ExhibitionState(
//       isLoading: isLoading ?? this.isLoading,
//       error: error ?? this.error,
//       exhibitions: exhibitions ?? this.exhibitions,
//     );
//   }
// }
//
// class ExhibitionViewModel extends StateNotifier<ExhibitionState> {
//   final ExhibitionRepository _repository;
//   ExhibitionViewModel(this._repository) : super(ExhibitionState());
//
//   /// Fetch exhibitions from API
//   Future<void> fetchExhibitions() async {
//     state = state.copyWith(isLoading: true, error: null);
//     try {
//       final list = await _repository.fetchExhibitions();
//       state = state.copyWith(isLoading: false, exhibitions: list);
//     } catch (e) {
//       state = state.copyWith(isLoading: false, error: e.toString());
//     }
//   }
//
//   /// ✅ For the banner slider — returns all events
//   List<Exhibition> get allEvents => state.exhibitions;
//
//   /// ✅ Events where current date is between start and end dates
//   List<Exhibition> get ongoingEvents {
//     final now = DateTime.now();
//     return state.exhibitions.where((e) {
//       return e.startingDate.isBefore(now) && e.endingDate.isAfter(now);
//     }).toList();
//   }
//
//   /// ✅ Events starting in the future
//   List<Exhibition> get upcomingEvents {
//     final now = DateTime.now();
//     return state.exhibitions.where((e) {
//       return e.startingDate.isAfter(now);
//     }).toList();
//   }
//
//   /// ✅ Events already finished
//   List<Exhibition> get previousEvents {
//     final now = DateTime.now();
//     return state.exhibitions.where((e) {
//       return e.endingDate.isBefore(now);
//     }).toList();
//   }
//
//   /// ✅ Clean image path builder — fixes spaces and backslashes
//   String getImageUrl(String? relativePath) {
//     if (relativePath == null || relativePath.isEmpty) return "";
//     final cleanPath = relativePath
//         .replaceAll('\\', '/') // Windows → web safe
//         .replaceAll(' ', '%20'); // encode spaces
//     return "http://10.0.2.2:8000/$cleanPath";
//   }
//
// }
//
// /// ✅ Riverpod Providers
// final apiClientProvider = Provider((ref) => ApiClient());
//
// final exhibitionRepositoryProvider = Provider(
//       (ref) => ExhibitionRepository(ref.read(apiClientProvider)),
// );
//
// final exhibitionProvider =
// StateNotifierProvider<ExhibitionViewModel, ExhibitionState>(
//       (ref) => ExhibitionViewModel(ref.read(exhibitionRepositoryProvider)),
// );


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import '../data/exhibition_repository.dart';
import '../model/exhibition_model.dart';

// class ExhibitionState {
//   final bool isLoading;
//   final String? error;
//   final List<Exhibition> exhibitions;
//
//   ExhibitionState({
//     this.isLoading = false,
//     this.error,
//     this.exhibitions = const [],
//   });
//
//   ExhibitionState copyWith({
//     bool? isLoading,
//     String? error,
//     List<Exhibition>? exhibitions,
//   }) {
//     return ExhibitionState(
//       isLoading: isLoading ?? this.isLoading,
//       error: error ?? this.error,
//       exhibitions: exhibitions ?? this.exhibitions,
//     );
//   }
// }


class ExhibitionState {
  final bool isLoading;
  final String? error;

  final List<Exhibition> upcomingExhibitions;
  final List<Exhibition> ongoingExhibitions;
  final List<Exhibition> previousExhibitions;
  final List<Exhibition> filteredExhibitions;

  final int upcomingTotal;
  final int ongoingTotal;
  final int previousTotal;

  ExhibitionState({
    this.isLoading = false,
    this.error,
    this.upcomingExhibitions = const [],
    this.ongoingExhibitions = const [],
    this.previousExhibitions = const [],
    this.filteredExhibitions = const [],
    this.upcomingTotal = 0,
    this.ongoingTotal = 0,
    this.previousTotal = 0,
  });

  ExhibitionState copyWith({
    bool? isLoading,
    String? error,
    List<Exhibition>? upcomingExhibitions,
    List<Exhibition>? ongoingExhibitions,
    List<Exhibition>? previousExhibitions,
    List<Exhibition>? filteredExhibitions,
    int? upcomingTotal,
    int? ongoingTotal,
    int? previousTotal,
  }) {
    return ExhibitionState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      upcomingExhibitions:
      upcomingExhibitions ?? this.upcomingExhibitions,
      ongoingExhibitions:
      ongoingExhibitions ?? this.ongoingExhibitions,
      previousExhibitions:
      previousExhibitions ?? this.previousExhibitions,
      filteredExhibitions:
      filteredExhibitions ?? this.filteredExhibitions,
      upcomingTotal: upcomingTotal ?? this.upcomingTotal,
      ongoingTotal: ongoingTotal ?? this.ongoingTotal,
      previousTotal: previousTotal ?? this.previousTotal,
    );
  }
}

class ExhibitionViewModel extends StateNotifier<ExhibitionState> {
  final ExhibitionRepository _repository;

  int upcomingPage = 1;
  int ongoingPage = 1;
  int previousPage = 1;

  int upcomingTotalPages = 1;
  int ongoingTotalPages = 1;
  int previousTotalPages = 1;

  bool isLoadingMoreUpcoming = false;
  bool isLoadingMoreOngoing = false;
  bool isLoadingMorePrevious = false;

  String? selectedCountry;
  String? selectedState;
  String? selectedCity;

  // ExhibitionViewModel(this._repository) : super(ExhibitionState());


  // ExhibitionViewModel(this._repository) : super(ExhibitionState()) {fetchExhibitions();

  ExhibitionViewModel(this._repository) : super(ExhibitionState()) {
    loadHome();
  }


  Future<void> loadMoreUpcoming() async {
    if (isLoadingMoreUpcoming) return;

    if (upcomingPage >= upcomingTotalPages) return;

    isLoadingMoreUpcoming = true;

    upcomingPage++;

    try {
      final response = await _repository.fetchUpcoming(
        page: upcomingPage,
      );

      upcomingTotalPages = response.totalPages;

      state = state.copyWith(
        upcomingExhibitions: [
          ...state.upcomingExhibitions,
          ...response.data,
        ],
        upcomingTotal: response.total,
      );
    } finally {
      isLoadingMoreUpcoming = false;
    }
  }

  Future<void> loadMoreOngoing() async {
    if (isLoadingMoreOngoing) return;

    if (ongoingPage >= ongoingTotalPages) return;

    isLoadingMoreOngoing = true;

    ongoingPage++;

    try {
      final response = await _repository.fetchOngoing(
        page: ongoingPage,
      );

      ongoingTotalPages = response.totalPages;

      state = state.copyWith(
        ongoingExhibitions: [
          ...state.ongoingExhibitions,
          ...response.data,
        ],
        ongoingTotal: response.total,
      );
    } finally {
      isLoadingMoreOngoing = false;
    }
  }

  Future<void> loadMorePrevious() async {
    if (isLoadingMorePrevious) return;

    if (previousPage >= previousTotalPages) return;

    isLoadingMorePrevious = true;

    previousPage++;

    try {
      final response = await _repository.fetchPrevious(
        page: previousPage,
      );

      previousTotalPages = response.totalPages;

      state = state.copyWith(
        previousExhibitions: [
          ...state.previousExhibitions,
          ...response.data,
        ],
        previousTotal: response.total,
      );
    } finally {
      isLoadingMorePrevious = false;
    }
  }


  Future<void> searchUpcoming(String keyword) async {
    final list = await _repository.searchUpcoming(keyword);

    state = state.copyWith(
      upcomingExhibitions: list,
    );
  }

  Future<void> searchOngoing(String keyword) async {
    final list = await _repository.searchOngoing(keyword);

    state = state.copyWith(
      ongoingExhibitions: list,
    );
  }

  Future<void> searchPrevious(String keyword) async {
    final list = await _repository.searchPrevious(keyword);

    state = state.copyWith(
      previousExhibitions: list,
    );
  }


  Future<void> loadHome() async {

    state = state.copyWith(isLoading: true);

    try {

      await Future.wait([
        fetchUpcoming(),
        fetchOngoing(),
        fetchPrevious(),
      ]);

    } catch (e) {

      state = state.copyWith(
        error: e.toString(),
      );

    } finally {

      state = state.copyWith(
        isLoading: false,
      );

    }

  }


  /// Fetch exhibitions from API
  ///
  ///
  Future<void> applyLocationFilter({
    required String country,
    required String stateCode,
    required String city,
  }) async {

    selectedCountry = country;
    selectedState = stateCode;
    selectedCity = city;

    state = state.copyWith(isLoading: true, filteredExhibitions: const []);

    try {

      final list = await _repository.filterExhibitions(
        country: country,
        state: stateCode,
        city: city,
      );

      state = state.copyWith(
        isLoading: false,
        filteredExhibitions: list,
      );

    } catch (e) {

      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> clearFilter() async {

    selectedCountry = null;
    selectedState = null;
    selectedCity = null;

    state = state.copyWith(filteredExhibitions: const []);
  }

  // Future<void> fetchExhibitions() async {
  //
  //   state = state.copyWith(isLoading: true, error: null);
  //
  //   try {
  //
  //     /// If filter exists → call filter API
  //     if (selectedCountry != null &&
  //         selectedState != null &&
  //         selectedCity != null) {
  //
  //       final list = await _repository.filterExhibitions(
  //         country: selectedCountry!,
  //         state: selectedState!,
  //         city: selectedCity!,
  //       );
  //
  //       state = state.copyWith(
  //         isLoading: false,
  //         exhibitions: list,
  //       );
  //
  //     } else {
  //
  //       /// No filter → load all exhibitions
  //       final list = await _repository.fetchExhibitions();
  //
  //       state = state.copyWith(
  //         isLoading: false,
  //         exhibitions: list,
  //       );
  //     }
  //
  //   } catch (e) {
  //
  //     state = state.copyWith(
  //       isLoading: false,
  //       error: e.toString(),
  //     );
  //   }
  // }


  // Future<void> fetchExhibitions() async {
  //
  //   print("fetchExhibitions called");
  //
  //
  //
  //   state = state.copyWith(isLoading: true);
  //
  //   try {
  //
  //     final list = await _repository.fetchExhibitions();
  //
  //     print("API returned ${list.length} exhibitions");
  //
  //     state = state.copyWith(
  //       isLoading: false,
  //       exhibitions: list,
  //     );
  //
  //   } catch (e, s) {
  //
  //     print(e);
  //     print(s);
  //
  //     state = state.copyWith(
  //       isLoading: false,
  //       error: e.toString(),
  //     );
  //   }
  // }

  /// ✅ For the banner slider — returns all events
  // List<Exhibition> get allEvents => state.exhibitions;
  //
  // /// ✅ ONGOING Events: Current date is between start and end date (inclusive)
  // /// Example: Today is 25 Oct
  // /// - Event: 23 Oct to 25 Oct ✅ (ongoing)
  // /// - Event: 24 Oct to 26 Oct ✅ (ongoing)
  // /// - Event: 25 Oct to 29 Oct ✅ (ongoing)
  // List<Exhibition> get ongoingEvents {
  //   final now = DateTime.now();
  //   final today = DateTime(now.year, now.month, now.day); // Normalize to midnight
  //
  //   return state.exhibitions.where((event) {
  //     final startDate = DateTime(
  //       event.startingDate.year,
  //       event.startingDate.month,
  //       event.startingDate.day,
  //     );
  //     final endDate = DateTime(
  //       event.endingDate.year,
  //       event.endingDate.month,
  //       event.endingDate.day,
  //     );
  //
  //     // Ongoing: today >= startDate AND today <= endDate
  //     return (today.isAfter(startDate) || today.isAtSameMomentAs(startDate)) &&
  //         (today.isBefore(endDate) || today.isAtSameMomentAs(endDate));
  //   }).toList();
  // }
  //
  // /// ✅ UPCOMING Events: Starting date is in the future
  // /// Example: Today is 25 Oct
  // /// - Event: 26 Oct to 29 Oct ✅ (upcoming)
  // /// - Event: 27 Oct to 30 Oct ✅ (upcoming)
  // List<Exhibition> get upcomingEvents {
  //   final now = DateTime.now();
  //   final today = DateTime(now.year, now.month, now.day);
  //
  //   return state.exhibitions.where((event) {
  //     final startDate = DateTime(
  //       event.startingDate.year,
  //       event.startingDate.month,
  //       event.startingDate.day,
  //     );
  //
  //     // Upcoming: startDate is after today
  //     return startDate.isAfter(today);
  //   }).toList();
  // }
  //
  // /// ✅ PREVIOUS Events: Ending date has passed
  // /// Example: Today is 25 Oct
  // /// - Event: 23 Oct to 24 Oct ✅ (previous)
  // /// - Event: 20 Oct to 23 Oct ✅ (previous)
  // List<Exhibition> get previousEvents {
  //   final now = DateTime.now();
  //   final today = DateTime(now.year, now.month, now.day);
  //
  //   return state.exhibitions.where((event) {
  //     final endDate = DateTime(
  //       event.endingDate.year,
  //       event.endingDate.month,
  //       event.endingDate.day,
  //     );
  //
  //     // Previous: endDate is before today
  //     return endDate.isBefore(today);
  //   }).toList();
  // }

  /// ✅ Clean image path builder — fixes spaces and backslashes
  String getImageUrl(String? relativePath) {
    if (relativePath == null || relativePath.isEmpty) return "";
    final cleanPath = relativePath
        .replaceAll('\\', '/') // Windows → web safe
        .replaceAll(' ', '%20'); // encode spaces
   // return "http://10.0.2.2:8000/$cleanPath";
    return "http://10.0.2.2:8000/$cleanPath";
  }


  Future<void> fetchUpcoming() async {
    try {
      final response = await _repository.fetchUpcoming(
        page: upcomingPage,
      );

      upcomingTotalPages = response.totalPages;

      state = state.copyWith(
        upcomingExhibitions: response.data,
        upcomingTotal: response.total,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
      );
    }
  }

  Future<void> fetchOngoing() async {
    try {
      final response = await _repository.fetchOngoing(
        page: ongoingPage,
      );

      ongoingTotalPages = response.totalPages;

      state = state.copyWith(
        ongoingExhibitions: response.data,
        ongoingTotal: response.total,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
      );
    }
  }

  Future<void> fetchPrevious() async {
    try {
      final response = await _repository.fetchPrevious(
        page: previousPage,
      );

      previousTotalPages = response.totalPages;

      state = state.copyWith(
        previousExhibitions: response.data,
        previousTotal: response.total,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
      );
    }
  }
}

/// ✅ Riverpod Providers
final apiClientProvider = Provider((ref) => ApiClient());

final exhibitionRepositoryProvider = Provider(
      (ref) => ExhibitionRepository(ref.read(apiClientProvider)),
);

final exhibitionProvider =
StateNotifierProvider<ExhibitionViewModel, ExhibitionState>(
      (ref) => ExhibitionViewModel(ref.read(exhibitionRepositoryProvider)),
);
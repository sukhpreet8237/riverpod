// ============================================================
//  exhibition_service_viewmodel.dart
//  Path: lib/features/services/viewmodel/exhibition_service_viewmodel.dart
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_model.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_repository.dart';

// ── STATE ─────────────────────────────────────────────────
class ExhibitionServiceState {
  final List<ExhibitionService> services;
  final bool isLoading;
  final String? error;

  const ExhibitionServiceState({
    this.services = const [],
    this.isLoading = false,
    this.error,
  });

  ExhibitionServiceState copyWith({
    List<ExhibitionService>? services,
    bool?                    isLoading,
    String?                  error,
  }) =>
      ExhibitionServiceState(
        services:  services  ?? this.services,
        isLoading: isLoading ?? this.isLoading,
        error:     error,
      );
}

// ── PROVIDERS ─────────────────────────────────────────────

final exhibitionServiceRepositoryProvider =
Provider<ExhibitionServiceRepository>(
        (_) => ExhibitionServiceRepository());

// List provider
final exhibitionServiceProvider =
StateNotifierProvider<ExhibitionServiceViewModel, ExhibitionServiceState>(
      (ref) => ExhibitionServiceViewModel(
      ref.read(exhibitionServiceRepositoryProvider)),
);

// Detail provider — keyed by service id, auto-disposed
final exhibitionServiceDetailProvider =
FutureProvider.autoDispose.family<ExhibitionService, String>((ref, id) {
  final repo = ref.read(exhibitionServiceRepositoryProvider);
  return repo.fetchServiceById(id);
});

// ── VIEW-MODEL ────────────────────────────────────────────
class ExhibitionServiceViewModel
    extends StateNotifier<ExhibitionServiceState> {
  final ExhibitionServiceRepository _repo;

  ExhibitionServiceViewModel(this._repo)
      : super(const ExhibitionServiceState());

  Future<void> fetchServices() async {
    print('[ServiceVM] fetchServices()');
    state = state.copyWith(isLoading: true);
    try {
      final list = await _repo.fetchServices();
      state = state.copyWith(isLoading: false, services: list);
      print('[ServiceVM] fetchServices() SUCCESS → ${list.length} items');
    } catch (e) {
      print('[ServiceVM] fetchServices() ERROR → $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
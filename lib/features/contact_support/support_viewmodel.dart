// ============================================================
//  support_viewmodel.dart
//  Path: lib/features/support/viewmodel/support_viewmodel.dart
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/contact_support/support_repository.dart';

// ── STATE ─────────────────────────────────────────────────
class SupportState {
  final bool    isLoading;
  final bool    isSuccess;
  final String? ticketId;
  final String? error;

  const SupportState({
    this.isLoading = false,
    this.isSuccess = false,
    this.ticketId,
    this.error,
  });

  SupportState copyWith({
    bool?   isLoading,
    bool?   isSuccess,
    String? ticketId,
    String? error,
  }) =>
      SupportState(
        isLoading: isLoading ?? this.isLoading,
        isSuccess: isSuccess ?? this.isSuccess,
        ticketId:  ticketId,
        error:     error,
      );
}

// ── PROVIDERS ─────────────────────────────────────────────
final supportRepositoryProvider =
Provider<SupportRepository>((_) => SupportRepository());

final supportViewModelProvider =
StateNotifierProvider.autoDispose<SupportViewModel, SupportState>(
      (ref) => SupportViewModel(ref.read(supportRepositoryProvider)),
);

// ── VIEW-MODEL ────────────────────────────────────────────
class SupportViewModel extends StateNotifier<SupportState> {
  final SupportRepository _repo;
  SupportViewModel(this._repo) : super(const SupportState());

  // POST /app/support
  Future<bool> submitSupport({
    required String name,
    required String email,
    required String message,
  }) async {
    print('[SupportVM] submitSupport()');
    state = state.copyWith(isLoading: true);
    try {
      final res = await _repo.submitSupport(
        name:    name,
        email:   email,
        message: message,
      );

      if (res['success'] == true) {
        state = state.copyWith(
          isLoading: false,
          isSuccess: true,
          ticketId:  res['ticketId'],
        );
        print('[SupportVM] SUCCESS — ticketId: ${res['ticketId']}');
        return true;
      }

      state = state.copyWith(
        isLoading: false,
        error:     res['message'] ?? 'Submission failed.',
      );
      return false;
    } catch (e) {
      print('[SupportVM] ERROR: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  void reset() => state = const SupportState();
}
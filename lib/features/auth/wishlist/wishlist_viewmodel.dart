// ============================================================
//  wishlist_viewmodel.dart
//  Path: lib/features/wishlist/viewmodel/wishlist_viewmodel.dart
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_model.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_repository.dart';


// ──────────────────────────────────────────────────────────
// STATE
// ──────────────────────────────────────────────────────────
class WishlistState {
  final List<WishlistItem> items;       // fetched wishlist items
  final Set<String> savedIds;           // exhibition IDs currently saved (for UI toggle)
  final bool isLoading;                 // true while fetching list
  final bool isSaving;                  // true while save/unsave API runs
  final String? error;

  const WishlistState({
    this.items     = const [],
    this.savedIds  = const {},
    this.isLoading = false,
    this.isSaving  = false,
    this.error,
  });

  WishlistState copyWith({
    List<WishlistItem>? items,
    Set<String>?        savedIds,
    bool?               isLoading,
    bool?               isSaving,
    String?             error,
  }) =>
      WishlistState(
        items:     items     ?? this.items,
        savedIds:  savedIds  ?? this.savedIds,
        isLoading: isLoading ?? this.isLoading,
        isSaving:  isSaving  ?? this.isSaving,
        error:     error,
      );

  bool isSaved(String exhibitionId) => savedIds.contains(exhibitionId);
}

// ──────────────────────────────────────────────────────────
// PROVIDERS
// ──────────────────────────────────────────────────────────
final wishlistRepositoryProvider =
Provider<WishlistRepository>((_) => WishlistRepository());

final wishlistViewModelProvider =
StateNotifierProvider<WishlistViewModel, WishlistState>(
      (ref) => WishlistViewModel(ref.read(wishlistRepositoryProvider)),
);

// ──────────────────────────────────────────────────────────
// VIEW-MODEL
// ──────────────────────────────────────────────────────────
class WishlistViewModel extends StateNotifier<WishlistState> {
  final WishlistRepository _repo;

  WishlistViewModel(this._repo) : super(const WishlistState());

  // ── FETCH WISHLIST ─────────────────────────────────────
  // Called when WishlistScreen opens
  // GET /api/saveexhibitions/:userId
  Future<void> fetchWishlist({required String userId}) async {
    print('[WishlistVM] fetchWishlist() → userId=$userId');
    state = state.copyWith(isLoading: true);

    try {
      final res = await _repo.fetchWishlist(userId: userId);

      if (res['success'] == true) {
        final dataList = res['data'] as List<dynamic>? ?? [];

        // Flatten: each doc has a saveExhibition list
        // We need wishlistDocId for unsave + exhibition details
        final List<WishlistItem> items = [];
        final Set<String> savedIds = {};

        for (final doc in dataList) {
          final wishlistDocId = doc['_id'] as String? ?? '';
          final exhibitions   = doc['saveExhibition'] as List<dynamic>? ?? [];

          for (final ex in exhibitions) {
            final exhibition = WishlistExhibition.fromJson(
                ex as Map<String, dynamic>);
            items.add(WishlistItem(
              wishlistDocId: wishlistDocId,
              exhibition:    exhibition,
            ));
            savedIds.add(exhibition.id);
          }
        }

        state = state.copyWith(
          isLoading: false,
          items:     items,
          savedIds:  savedIds,
        );
        print('[WishlistVM] fetchWishlist() SUCCESS → ${items.length} items');
      } else {
        state = state.copyWith(
          isLoading: false,
          error: res['message'] ?? 'Failed to load wishlist.',
        );
      }
    } catch (e) {
      print('[WishlistVM] fetchWishlist() ERROR → $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // ── TOGGLE SAVE (used from exhibition cards) ───────────
  // If already saved → unsave. If not saved → save.
  Future<void> toggleSave({
    required String userId,
    required String exhibitionId,
    String? wishlistDocId, // needed only for unsave
  }) async {
    final alreadySaved = state.isSaved(exhibitionId);

    if (alreadySaved) {
      await _unsave(
        userId:       userId,
        wishlistDocId: wishlistDocId ?? _findDocId(exhibitionId),
        exhibitionId:  exhibitionId,
      );
    } else {
      await _save(userId: userId, exhibitionId: exhibitionId);
    }
  }

  // ── SAVE ──────────────────────────────────────────────
  // POST /api/saveexhibitions/:userId
  Future<void> _save({
    required String userId,
    required String exhibitionId,
  }) async {
    print('[WishlistVM] _save() → exhibitionId=$exhibitionId');
    state = state.copyWith(isSaving: true);

    // Optimistic UI — add to savedIds immediately
    final newSaved = {...state.savedIds, exhibitionId};
    state = state.copyWith(savedIds: newSaved);

    try {
      final res = await _repo.saveExhibition(
        userId:       userId,
        exhibitionId: exhibitionId,
      );

      if (res['success'] == true) {
        // Re-fetch so wishlistDocId is available for future unsave
        await fetchWishlist(userId: userId);
        print('[WishlistVM] _save() SUCCESS');
      } else {
        // Rollback optimistic update
        final rollback = {...state.savedIds}..remove(exhibitionId);
        state = state.copyWith(
          isSaving:  false,
          savedIds:  rollback,
          error:     res['message'] ?? 'Failed to save.',
        );
      }
    } catch (e) {
      print('[WishlistVM] _save() ERROR → $e');
      final rollback = {...state.savedIds}..remove(exhibitionId);
      state = state.copyWith(isSaving: false, savedIds: rollback, error: e.toString());
    }
  }

  // ── UNSAVE ────────────────────────────────────────────
  // DELETE /api/unsave/:userId
  Future<void> _unsave({
    required String userId,
    required String wishlistDocId,
    required String exhibitionId,
  }) async {
    print('[WishlistVM] _unsave() → wishlistDocId=$wishlistDocId');
    state = state.copyWith(isSaving: true);

    // Optimistic UI — remove from savedIds & items immediately
    final newSaved = {...state.savedIds}..remove(exhibitionId);
    final newItems = state.items
        .where((i) => i.wishlistDocId != wishlistDocId)
        .toList();
    state = state.copyWith(savedIds: newSaved, items: newItems);

    try {
      final res = await _repo.unsaveExhibition(
        userId:        userId,
        wishlistDocId: wishlistDocId,
      );

      if (res['success'] == true) {
        state = state.copyWith(isSaving: false);
        print('[WishlistVM] _unsave() SUCCESS');
      } else {
        // Rollback — re-fetch to restore
        await fetchWishlist(userId: userId);
        state = state.copyWith(
          isSaving: false,
          error:    res['message'] ?? 'Failed to remove.',
        );
      }
    } catch (e) {
      print('[WishlistVM] _unsave() ERROR → $e');
      await fetchWishlist(userId: userId); // restore state
      state = state.copyWith(isSaving: false, error: e.toString());
    }
  }

  // Helper — find the wishlistDocId for a given exhibitionId
  String _findDocId(String exhibitionId) {
    try {
      return state.items
          .firstWhere((i) => i.exhibition.id == exhibitionId)
          .wishlistDocId;
    } catch (_) {
      return '';
    }
  }

  void clearError() => state = state.copyWith();
}
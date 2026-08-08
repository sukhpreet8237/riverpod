// ============================================================
//  wishlist_bookmark_button.dart  (UPDATED)
//  Path: lib/features/wishlist/widgets/wishlist_bookmark_button.dart
//
//  ADDED: LargeBookmarkButton — the prominent save button
//  used inside card info panels on both ExploreScreen
//  and AllEventsScreen.
//
//  Design:
//   • Unsaved → cream background, navy border, outline bookmark icon
//   • Saved   → gold gradient background, navy icon, filled bookmark
//   • Tap animation: scale bounce + color transition
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_viewmodel.dart';

// ──────────────────────────────────────────────────────────
// LARGE BOOKMARK BUTTON
// Used inside the info panel of every exhibition card.
// ──────────────────────────────────────────────────────────
class LargeBookmarkButton extends ConsumerStatefulWidget {
  final String exhibitionId;

  const LargeBookmarkButton({
    super.key,
    required this.exhibitionId,
  });

  @override
  ConsumerState<LargeBookmarkButton> createState() =>
      _LargeBookmarkButtonState();
}

class _LargeBookmarkButtonState extends ConsumerState<LargeBookmarkButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 350),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.72).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    final userId = ref.read(loginViewModelProvider).user?.id;

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Please log in to save exhibitions'),
        backgroundColor: AppColorsNew.secondary,
        behavior: SnackBarBehavior.floating,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      ));
      return;
    }

    // Grab the messenger BEFORE the async gap. Tapping this button can
    // also trigger the parent card's own onTap (both recognizers see the
    // same tap in Flutter's gesture arena), which may navigate away and
    // tear down the ancestor Scaffold while this save is still in flight.
    // Neither `mounted` nor `context.mounted` protect against that —
    // they only reflect *this* widget's element, not the ancestor's — so
    // re-querying `ScaffoldMessenger.of(context)` after the await is what
    // was throwing. Holding the state directly sidesteps the lookup.
    final messenger = ScaffoldMessenger.of(context);

    // Bounce animation
    await _ctrl.forward();
    await _ctrl.reverse();

    await ref.read(wishlistViewModelProvider.notifier).toggleSave(
      userId: userId,
      exhibitionId: widget.exhibitionId,
    );

    if (!mounted) return;

    final isSaved =
    ref.read(wishlistViewModelProvider).isSaved(widget.exhibitionId);

    messenger.showSnackBar(SnackBar(
      content: Row(
        children: [
          Icon(
            isSaved
                ? Icons.bookmark_rounded
                : Icons.bookmark_remove_rounded,
            color: Colors.white,
            size: 16.sp,
          ),
          SizedBox(width: 8.w),
          Text(isSaved ? 'Added to wishlist' : 'Removed from wishlist'),
        ],
      ),
      backgroundColor:
      isSaved ? AppColorsNew.secondary : const Color(0xFF6B6560),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final isSaved =
    ref.watch(wishlistViewModelProvider).isSaved(widget.exhibitionId);

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: 32.w,
          height: 32.w,
          decoration: BoxDecoration(
            // Gold gradient when saved, cream when not
            gradient: isSaved
                ? const LinearGradient(
              colors: [AppColorsNew.gold, AppColorsNew.goldLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : null,
            color: isSaved ? null : AppColorsNew.surfaceAlt,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: isSaved
                  ? AppColorsNew.gold
                  : AppColorsNew.rule,
              width: 1.2,
            ),
            boxShadow: isSaved
                ? [
              BoxShadow(
                color: AppColorsNew.gold.withOpacity(0.35),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ]
                : [],
          ),
          child: Center(
            child: Icon(
              isSaved
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              size: 18.sp,
              color: isSaved ? AppColorsNew.primary : AppColorsNew.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// FLOATING BOOKMARK BUTTON
// Used overlaid on top of images (e.g. WishlistScreen cards).
// ──────────────────────────────────────────────────────────
class WishlistBookmarkButton extends ConsumerStatefulWidget {
  final String exhibitionId;
  final bool floating;

  const WishlistBookmarkButton({
    super.key,
    required this.exhibitionId,
    this.floating = true,
  });

  @override
  ConsumerState<WishlistBookmarkButton> createState() =>
      _WishlistBookmarkButtonState();
}

class _WishlistBookmarkButtonState
    extends ConsumerState<WishlistBookmarkButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      reverseDuration: const Duration(milliseconds: 300),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.75).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    final userId = ref.read(loginViewModelProvider).user?.id;
    if (userId == null) return;

    await _ctrl.forward();
    await _ctrl.reverse();

    await ref.read(wishlistViewModelProvider.notifier).toggleSave(
      userId: userId,
      exhibitionId: widget.exhibitionId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSaved =
    ref.watch(wishlistViewModelProvider).isSaved(widget.exhibitionId);

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: widget.floating
            ? Container(
          padding: EdgeInsets.all(7.w),
          decoration: BoxDecoration(
            color: isSaved
                ? AppColorsNew.gold
                : Colors.white.withOpacity(0.92),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 6,
              ),
            ],
          ),
          child: Icon(
            isSaved
                ? Icons.bookmark_rounded
                : Icons.bookmark_border_rounded,
            color: isSaved
                ? AppColorsNew.primary
                : AppColorsNew.textMuted,
            size: 16.sp,
          ),
        )
            : Icon(
          isSaved
              ? Icons.bookmark_rounded
              : Icons.bookmark_border_rounded,
          color: isSaved
              ? AppColorsNew.gold
              : AppColorsNew.textMuted.withOpacity(0.6),
          size: 14.sp,
        ),
      ),
    );
  }
}
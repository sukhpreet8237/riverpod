// // ============================================================
// //  wishlist_screen.dart
// //  Path: lib/features/wishlist/views/wishlist_screen.dart
// //
// //  Opened from the App Drawer.
// //  Shows all saved exhibitions. Each card has a remove button.
// // ============================================================
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_model.dart';
// import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_viewmodel.dart';
//
// class WishlistScreen extends ConsumerStatefulWidget {
//   const WishlistScreen({super.key});
//
//   @override
//   ConsumerState<WishlistScreen> createState() => _WishlistScreenState();
// }
//
// class _WishlistScreenState extends ConsumerState<WishlistScreen> {
//   @override
//   void initState() {
//     super.initState();
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor:           Colors.transparent,
//       statusBarIconBrightness:  Brightness.light,
//     ));
//     // Fetch wishlist on open
//     Future.microtask(_fetchWishlist);
//   }
//
//   void _fetchWishlist() {
//     final userId = _userId;
//     if (userId == null) return;
//     ref.read(wishlistViewModelProvider.notifier).fetchWishlist(userId: userId);
//   }
//
//   // Get userId from login state
//   String? get _userId =>
//       ref.read(loginViewModelProvider).user?.id;
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(wishlistViewModelProvider);
//     final userId = ref.watch(loginViewModelProvider).user?.id ?? '';
//
//     return Scaffold(
//       backgroundColor: AppColorsNew.background,
//       body: CustomScrollView(
//         physics: const BouncingScrollPhysics(),
//         slivers: [
//
//           // ── Hero App Bar ─────────────────────────────────
//           SliverAppBar(
//             expandedHeight:  140.h,
//             pinned:          true,
//             elevation:       0,
//             backgroundColor: AppColorsNew.primary,
//             leading: Padding(
//               padding: EdgeInsets.all(8.w),
//               child: GestureDetector(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color:  Colors.white.withOpacity(0.12),
//                     shape:  BoxShape.circle,
//                     border: Border.all(
//                         color: Colors.white.withOpacity(0.25), width: 1),
//                   ),
//                   child: Icon(Icons.arrow_back_ios_new_rounded,
//                       color: Colors.white, size: 15.sp),
//                 ),
//               ),
//             ),
//             actions: [
//               // Refresh button
//               Padding(
//                 padding: EdgeInsets.only(right: 12.w),
//                 child: GestureDetector(
//                   onTap: _fetchWishlist,
//                   child: Container(
//                     padding: EdgeInsets.all(8.w),
//                     decoration: BoxDecoration(
//                       color:  Colors.white.withOpacity(0.12),
//                       shape:  BoxShape.circle,
//                       border: Border.all(
//                           color: Colors.white.withOpacity(0.25), width: 1),
//                     ),
//                     child: Icon(Icons.refresh_rounded,
//                         color: Colors.white, size: 16.sp),
//                   ),
//                 ),
//               ),
//             ],
//             flexibleSpace: FlexibleSpaceBar(
//               background: Container(
//                 decoration: const BoxDecoration(
//                     gradient: AppColorsNew.navyGradient),
//                 child: Stack(
//                   children: [
//                     // Decorative gold glow
//                     Positioned(
//                       top: -30.h, right: -30.w,
//                       child: Container(
//                         width: 140.w, height: 140.w,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           gradient: RadialGradient(colors: [
//                             AppColorsNew.gold.withOpacity(0.15),
//                             Colors.transparent,
//                           ]),
//                         ),
//                       ),
//                     ),
//                     SafeArea(
//                       child: Align(
//                         alignment: Alignment.bottomLeft,
//                         child: Padding(
//                           padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: [
//                               Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   // App logo pill
//                                   Container(
//                                     padding: EdgeInsets.symmetric(
//                                         horizontal: 10.w, vertical: 4.h),
//                                     decoration: BoxDecoration(
//                                       border: Border.all(
//                                           color: AppColorsNew.gold
//                                               .withOpacity(0.5)),
//                                       borderRadius:
//                                       BorderRadius.circular(20.r),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Icon(Icons.layers_outlined,
//                                             color: AppColorsNew.gold,
//                                             size: 10.sp),
//                                         SizedBox(width: 4.w),
//                                         Text('ONEXHIB',
//                                             style: TextStyle(
//                                               color:       AppColorsNew.gold,
//                                               fontSize:    9.sp,
//                                               fontWeight:  FontWeight.w700,
//                                               letterSpacing: 2,
//                                             )),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(height: 8.h),
//                                   Text('My Wishlist',
//                                       style: TextStyle(
//                                         fontSize:   22.sp,
//                                         fontWeight: FontWeight.w800,
//                                         color:      Colors.white,
//                                       )),
//                                   SizedBox(height: 5.h),
//                                   Container(
//                                     width:  34.w,
//                                     height: 2.h,
//                                     decoration: BoxDecoration(
//                                       gradient: AppColorsNew.goldGradient,
//                                       borderRadius: BorderRadius.circular(1),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const Spacer(),
//                               // Count badge
//                               if (!state.isLoading)
//                                 Container(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 12.w, vertical: 6.h),
//                                   decoration: BoxDecoration(
//                                     color:         AppColorsNew.gold,
//                                     borderRadius:  BorderRadius.circular(20.r),
//                                   ),
//                                   child: Text(
//                                     '${state.items.length} Saved',
//                                     style: TextStyle(
//                                       fontSize:    10.sp,
//                                       fontWeight:  FontWeight.w800,
//                                       color:       AppColorsNew.primary,
//                                       letterSpacing: 0.3,
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             // Rounded notch
//             bottom: PreferredSize(
//               preferredSize: const Size.fromHeight(0),
//               child: Container(
//                 height: 20.h,
//                 decoration: BoxDecoration(
//                   color:         AppColorsNew.background,
//                   borderRadius:  BorderRadius.vertical(
//                       top: Radius.circular(22.r)),
//                 ),
//               ),
//             ),
//           ),
//
//           // ── Loading ──────────────────────────────────────
//           if (state.isLoading)
//             SliverFillRemaining(
//               child: _WishlistShimmer(),
//             ),
//
//           // ── Error ────────────────────────────────────────
//           if (!state.isLoading && state.error != null)
//             SliverFillRemaining(
//               child: _ErrorState(
//                 message:  state.error!,
//                 onRetry:  _fetchWishlist,
//               ),
//             ),
//
//           // ── Empty ────────────────────────────────────────
//           if (!state.isLoading && state.error == null && state.items.isEmpty)
//             SliverFillRemaining(
//               child: _EmptyState(),
//             ),
//
//           // ── List ─────────────────────────────────────────
//           if (!state.isLoading && state.error == null && state.items.isNotEmpty)
//             SliverPadding(
//               padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 40.h),
//               sliver: SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                       (_, i) => Padding(
//                     padding: EdgeInsets.only(bottom: 14.h),
//                     child: _WishlistCard(
//                       item:     state.items[i],
//                       userId:   userId,
//                       onRemove: () => _confirmRemove(
//                         context,
//                         item:   state.items[i],
//                         userId: userId,
//                       ),
//                     ),
//                   ),
//                   childCount: state.items.length,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   Future<void> _confirmRemove(
//       BuildContext context, {
//         required WishlistItem item,
//         required String userId,
//       }) async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         backgroundColor: AppColorsNew.surface,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20.r)),
//         title: Text('Remove from Wishlist',
//             style: TextStyle(
//                 fontSize:   17.sp,
//                 color:      AppColorsNew.dark,
//                 fontWeight: FontWeight.w800)),
//         content: Text(
//           'Remove "${item.exhibition.exhibitionName}" from your wishlist?',
//           style: TextStyle(
//               fontSize: 13.sp, color: AppColorsNew.textLight),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(ctx, false),
//             child: Text('Cancel',
//                 style: TextStyle(
//                     color:      AppColorsNew.textLight,
//                     fontWeight: FontWeight.w600)),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(ctx, true),
//             child: Text('Remove',
//                 style: TextStyle(
//                     color:      const Color(0xFFD94F4F),
//                     fontWeight: FontWeight.w700)),
//           ),
//         ],
//       ),
//     );
//
//     if (confirmed != true) return;
//
//     await ref.read(wishlistViewModelProvider.notifier).toggleSave(
//       userId:        userId,
//       exhibitionId:  item.exhibition.id,
//       wishlistDocId: item.wishlistDocId,
//     );
//
//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//         content: const Text('Removed from wishlist'),
//         backgroundColor: AppColorsNew.secondary,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10.r)),
//       ));
//     }
//   }
// }
//
// // ──────────────────────────────────────────────────────────
// // WISHLIST CARD
// // ──────────────────────────────────────────────────────────
// class _WishlistCard extends StatelessWidget {
//   final WishlistItem item;
//   final String userId;
//   final VoidCallback onRemove;
//
//   const _WishlistCard({
//     required this.item,
//     required this.userId,
//     required this.onRemove,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final ex = item.exhibition;
//
//     return Container(
//       decoration: BoxDecoration(
//         color:        AppColorsNew.surface,
//         borderRadius: BorderRadius.circular(16.r),
//         border:       Border.all(color: AppColorsNew.border),
//         boxShadow: [
//           BoxShadow(
//             color:      AppColorsNew.primary.withOpacity(0.05),
//             blurRadius: 12,
//             offset:     const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           // ── Image ───────────────────────────────────────
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.vertical(
//                     top: Radius.circular(16.r)),
//                 child: SizedBox(
//                   width:  double.infinity,
//                   height: 160.h,
//                   child: Image.network(
//                     ex.exhibitionUrl ?? '',
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) => Container(
//                       color: AppColorsNew.surfaceAlt,
//                       child: Center(
//                         child: Icon(Icons.image_outlined,
//                             color: AppColorsNew.rule, size: 32),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               // Gradient overlay on image
//               Positioned.fill(
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.vertical(
//                       top: Radius.circular(16.r)),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           Colors.transparent,
//                           AppColorsNew.primary.withOpacity(0.55),
//                         ],
//                         begin: Alignment.topCenter,
//                         end:   Alignment.bottomCenter,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               // Category chip
//               if (ex.category != null && ex.category!.isNotEmpty)
//                 Positioned(
//                   top: 10.h, left: 10.w,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(
//                         horizontal: 10.w, vertical: 4.h),
//                     decoration: BoxDecoration(
//                       color:         AppColorsNew.gold,
//                       borderRadius:  BorderRadius.circular(20.r),
//                     ),
//                     child: Text(
//                       ex.category!,
//                       style: TextStyle(
//                         fontSize:   9.sp,
//                         fontWeight: FontWeight.w700,
//                         color:      AppColorsNew.primary,
//                       ),
//                     ),
//                   ),
//                 ),
//
//               // Remove button (top right)
//               Positioned(
//                 top: 10.h, right: 10.w,
//                 child: GestureDetector(
//                   onTap: onRemove,
//                   child: Container(
//                     padding: EdgeInsets.all(7.w),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.92),
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(
//                           color:      Colors.black.withOpacity(0.1),
//                           blurRadius: 6,
//                         ),
//                       ],
//                     ),
//                     child: Icon(
//                       Icons.bookmark_remove_rounded,
//                       color: const Color(0xFFD94F4F),
//                       size: 16.sp,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//
//           // ── Info ────────────────────────────────────────
//           Padding(
//             padding: EdgeInsets.all(14.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 Text(
//                   ex.exhibitionName,
//                   style: TextStyle(
//                     fontSize:   15.sp,
//                     fontWeight: FontWeight.w700,
//                     color:      AppColorsNew.dark,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//
//                 SizedBox(height: 10.h),
//
//                 // Date row
//                 _InfoRow(
//                   icon:  Icons.calendar_today_rounded,
//                   color: AppColorsNew.gold,
//                   text:  ex.startingDate?.split('T').first ?? 'TBC',
//                 ),
//
//                 SizedBox(height: 6.h),
//
//                 // Venue row
//                 if (ex.venue != null && ex.venue!.isNotEmpty)
//                   _InfoRow(
//                     icon:  Icons.location_on_outlined,
//                     color: AppColorsNew.secondary,
//                     text:  ex.venue!,
//                   ),
//
//                 if (ex.venue != null && ex.venue!.isNotEmpty)
//                   SizedBox(height: 6.h),
//
//                 // City
//                 if (ex.city != null && ex.city!.isNotEmpty)
//                   _InfoRow(
//                     icon:  Icons.place_outlined,
//                     color: AppColorsNew.textMuted,
//                     text:  [ex.city, ex.state, ex.country]
//                         .where((e) => e != null && e.isNotEmpty)
//                         .join(', '),
//                   ),
//
//                 SizedBox(height: 12.h),
//
//                 // Bottom divider + saved badge
//                 Divider(height: 1, color: AppColorsNew.border),
//                 SizedBox(height: 10.h),
//
//                 Row(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: 10.w, vertical: 4.h),
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [
//                             AppColorsNew.primary,
//                             AppColorsNew.secondary,
//                           ],
//                         ),
//                         borderRadius: BorderRadius.circular(20.r),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(Icons.bookmark_rounded,
//                               color: AppColorsNew.goldLight,
//                               size:  11.sp),
//                           SizedBox(width: 4.w),
//                           Text('Saved',
//                               style: TextStyle(
//                                 fontSize:   9.sp,
//                                 fontWeight: FontWeight.w700,
//                                 color:      AppColorsNew.goldLight,
//                               )),
//                         ],
//                       ),
//                     ),
//                     const Spacer(),
//                     GestureDetector(
//                       onTap: onRemove,
//                       child: Text(
//                         'Remove',
//                         style: TextStyle(
//                           fontSize:   11.sp,
//                           color:      const Color(0xFFD94F4F),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _InfoRow extends StatelessWidget {
//   final IconData icon;
//   final Color color;
//   final String text;
//   const _InfoRow(
//       {required this.icon, required this.color, required this.text});
//
//   @override
//   Widget build(BuildContext context) => Row(
//     children: [
//       Icon(icon, size: 12.sp, color: color),
//       SizedBox(width: 6.w),
//       Expanded(
//         child: Text(text,
//             style: TextStyle(
//                 fontSize: 11.5.sp, color: AppColorsNew.textLight),
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis),
//       ),
//     ],
//   );
// }
//
// // ──────────────────────────────────────────────────────────
// // SHIMMER LOADER
// // ──────────────────────────────────────────────────────────
// class _WishlistShimmer extends StatefulWidget {
//   @override
//   State<_WishlistShimmer> createState() => _WishlistShimmerState();
// }
//
// class _WishlistShimmerState extends State<_WishlistShimmer>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 1400))
//       ..repeat();
//   }
//
//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) => AnimatedBuilder(
//     animation: _ctrl,
//     builder: (_, __) {
//       final g = LinearGradient(
//         colors: [
//           AppColorsNew.border,
//           AppColorsNew.surfaceAlt,
//           AppColorsNew.border,
//         ],
//         stops: [
//           (_ctrl.value - 0.3).clamp(0.0, 1.0),
//           _ctrl.value.clamp(0.0, 1.0),
//           (_ctrl.value + 0.3).clamp(0.0, 1.0),
//         ],
//         begin: Alignment.centerLeft,
//         end:   Alignment.centerRight,
//       );
//       return Padding(
//         padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
//         child: Column(
//           children: List.generate(
//             3,
//                 (_) => Padding(
//               padding: EdgeInsets.only(bottom: 14.h),
//               child: Container(
//                 height: 280.h,
//                 decoration: BoxDecoration(
//                   gradient:     g,
//                   borderRadius: BorderRadius.circular(16.r),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
//
// // ──────────────────────────────────────────────────────────
// // EMPTY STATE
// // ──────────────────────────────────────────────────────────
// class _EmptyState extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) => Center(
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           padding: EdgeInsets.all(24.w),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(colors: [
//               AppColorsNew.gold.withOpacity(0.12),
//               AppColorsNew.goldLight.withOpacity(0.07),
//             ]),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(Icons.bookmark_border_rounded,
//               size: 48.sp, color: AppColorsNew.gold),
//         ),
//         SizedBox(height: 20.h),
//         Text('No saved exhibitions',
//             style: TextStyle(
//               fontSize:   17.sp,
//               fontWeight: FontWeight.w700,
//               color:      AppColorsNew.dark,
//             )),
//         SizedBox(height: 8.h),
//         Text(
//           'Exhibitions you save will\nappear here.',
//           textAlign: TextAlign.center,
//           style: TextStyle(
//               fontSize: 13.sp,
//               color:    AppColorsNew.textLight,
//               height:   1.5),
//         ),
//       ],
//     ),
//   );
// }
//
// // ──────────────────────────────────────────────────────────
// // ERROR STATE
// // ──────────────────────────────────────────────────────────
// class _ErrorState extends StatelessWidget {
//   final String message;
//   final VoidCallback onRetry;
//   const _ErrorState({required this.message, required this.onRetry});
//
//   @override
//   Widget build(BuildContext context) => Center(
//     child: Padding(
//       padding: EdgeInsets.symmetric(horizontal: 32.w),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(Icons.wifi_off_rounded,
//               size: 44.sp, color: AppColorsNew.textMuted),
//           SizedBox(height: 16.h),
//           Text(message,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                   fontSize: 13.sp, color: AppColorsNew.textLight)),
//           SizedBox(height: 20.h),
//           GestureDetector(
//             onTap: onRetry,
//             child: Container(
//               padding: EdgeInsets.symmetric(
//                   horizontal: 24.w, vertical: 12.h),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [AppColorsNew.primary, AppColorsNew.secondary],
//                 ),
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//               child: Text('Retry',
//                   style: TextStyle(
//                     fontSize:   13.sp,
//                     color:      Colors.white,
//                     fontWeight: FontWeight.w700,
//                   )),
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }


























// ============================================================
//  wishlist_screen.dart  (FINAL — exact Exhibition fields)
//  Path: lib/features/auth/wishlist/wishlist_screen.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/exhibition_section.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_model.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_viewmodel.dart';

class WishlistScreen extends ConsumerStatefulWidget {
  const WishlistScreen({super.key});

  @override
  ConsumerState<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends ConsumerState<WishlistScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor:          Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    Future.microtask(_fetch);
  }

  void _fetch() {
    final userId = ref.read(loginViewModelProvider).user?.id;
    print('[WishlistScreen] _fetch() called — userId=$userId');
    if (userId == null) {
      print('[WishlistScreen] _fetch() aborted — no logged-in userId');
      return;
    }
    ref.read(wishlistViewModelProvider.notifier).fetchWishlist(userId: userId);
  }

  // ── WishlistExhibition → Exhibition ─────────────────────
  // Uses the EXACT constructor parameter names from your Exhibition class.
  Exhibition _toExhibition(WishlistItem item) {
    final w   = item.exhibition;
    final now = DateTime.now();

    DateTime parseDate(String? raw) =>
        raw != null ? (DateTime.tryParse(raw) ?? now) : now;

    return Exhibition(
      id:                w.id,
      exhibitionName:    w.exhibitionName,
      addedBy:           '',                        // not in wishlist response
      exhibitionAddress: w.city        ?? '',
      category:          w.category    ?? '',
      venue:             w.venue       ?? '',
      startingDate:      parseDate(w.startingDate),
      endingDate:        parseDate(w.endingDate),
      createdBy:         '',                        // not in wishlist response
      aboutExhibition:   w.aboutExhibition ?? '',
      createdAt:         now,                       // not in wishlist response
      updatedAt:         now,                       // not in wishlist response
      v:                 0,                         // not in wishlist response
      exhibitionUrl:     w.exhibitionUrl,
      layoutUrl:         null,
      speakers:          null,
      session:           null,
      sponsor:           null,
      privacyPolicy:     null,
      partners:          null,
      termsOfService:    null,
      support:           null,
      email:             w.email ?? '', aboutOrganiser: w.aboutOrganiser ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme       = context.appTheme;
    ref.listen(wishlistViewModelProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        AppToast.error(context, next.error!);
      }
    });
    final state       = ref.watch(wishlistViewModelProvider);
    final exhibitions = state.items.map(_toExhibition).toList();
    print('[WishlistScreen] build() — isLoading=${state.isLoading}, '
        'error=${state.error}, items.length=${state.items.length}, '
        'savedIds.length=${state.savedIds.length}');

    return Scaffold(
      backgroundColor: theme.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [

          // ── APP BAR — identical to AllEventsScreen ───────
          SliverAppBar(
            expandedHeight:  110.h,
            pinned:          true,
            backgroundColor: theme.primary,
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: EdgeInsets.all(8.w),
              child: GestureDetector(
                onTap: () {
                  SystemChrome.setSystemUIOverlayStyle(
                    const SystemUiOverlayStyle(
                        statusBarIconBrightness: Brightness.light),
                  );
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color:  Colors.white.withOpacity(0.12),
                    shape:  BoxShape.circle,
                    border: Border.all(
                        color: Colors.white.withOpacity(0.25), width: 1),
                  ),
                  child: Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 15.sp),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: GestureDetector(
                  onTap: _fetch,
                  child: Container(
                    margin:  EdgeInsets.all(8.w),
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color:  Colors.white.withOpacity(0.12),
                      shape:  BoxShape.circle,
                      border: Border.all(
                          color: Colors.white.withOpacity(0.25), width: 1),
                    ),
                    child: Icon(Icons.refresh_rounded,
                        color: Colors.white, size: 15.sp),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                    gradient: theme.navyGradient),
                child: SafeArea(
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 14.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('My Wishlist',
                                  style: TextStyle(
                                    fontSize:   21.sp,
                                    fontWeight: FontWeight.w700,
                                    color:      Colors.white,
                                  )),
                              SizedBox(height: 5.h),
                              Container(
                                width:  34.w,
                                height: 2.h,
                                decoration: BoxDecoration(
                                  gradient:     theme.goldGradient,
                                  borderRadius: BorderRadius.circular(1),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          if (!state.isLoading)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.w, vertical: 6.h),
                              decoration: BoxDecoration(
                                color:        theme.accentGold,
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Text(
                                '${state.items.length} Saved',
                                style: TextStyle(
                                  fontSize:    10.sp,
                                  fontWeight:  FontWeight.w800,
                                  color:       theme.primary,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── LOADING shimmer grid ──────────────────────────
          if (state.isLoading)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (_, __) => const _ShimmerCard(),
                  childCount: 6,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:   2,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing:  12.h,
                  childAspectRatio: 0.95,
                ),
              ),
            ),

          // ── EMPTY ─────────────────────────────────────────
          if (!state.isLoading &&
              state.error == null &&
              state.items.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bookmark_border_rounded,
                        size: 46, color: theme.border),
                    SizedBox(height: 12.h),
                    Text('No saved exhibitions',
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: theme.textSecondary)),
                    SizedBox(height: 6.h),
                    Text(
                      'Tap the bookmark on any card to save it here.',
                      style: TextStyle(
                          fontSize: 12.sp, color: theme.textMuted),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

          // ── ERROR ─────────────────────────────────────────
          if (!state.isLoading && state.error != null)
            SliverFillRemaining(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.wifi_off_rounded,
                          size: 44.sp, color: theme.textMuted),
                      SizedBox(height: 16.h),
                      Text(state.error!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: theme.textSecondary)),
                      SizedBox(height: 20.h),
                      GestureDetector(
                        onTap: _fetch,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 28.w, vertical: 13.h),
                          decoration: BoxDecoration(
                            gradient: theme.navyGradient,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text('Retry',
                              style: TextStyle(
                                  fontSize:   13.sp,
                                  color:      Colors.white,
                                  fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // ── GRID — same as AllEventsScreen ────────────────
          if (!state.isLoading &&
              state.error == null &&
              state.items.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 32.h),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (_, i) => EventGridCard(
                    event: exhibitions[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ExhibitionDetailScreen(
                          exhibitionId: state.items[i].exhibition.id,
                          event:   exhibitions[i],
                        ),
                      ),
                    ),
                  ),
                  childCount: exhibitions.length,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:   2,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing:  12.h,
                  childAspectRatio: 0.95,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SHIMMER CARD
// ──────────────────────────────────────────────────────────
class _ShimmerCard extends StatefulWidget {
  const _ShimmerCard();

  @override
  State<_ShimmerCard> createState() => _ShimmerCardState();
}

class _ShimmerCardState extends State<_ShimmerCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ctrl,
    builder: (_, __) {
      final theme = context.appTheme;
      final g = LinearGradient(
        colors: [
          theme.border,
          theme.surfaceAlt,
          theme.border,
        ],
        stops: [
          (_ctrl.value - 0.3).clamp(0.0, 1.0),
          _ctrl.value.clamp(0.0, 1.0),
          (_ctrl.value + 0.3).clamp(0.0, 1.0),
        ],
        begin: Alignment.centerLeft,
        end:   Alignment.centerRight,
      );
      return Container(
        decoration: BoxDecoration(
          gradient:     g,
          borderRadius: BorderRadius.circular(13.r),
        ),
      );
    },
  );
}
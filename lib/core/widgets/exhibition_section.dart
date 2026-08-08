// ============================================================
//  exhibition_section.dart  (UPDATED)
//  Path: lib/core/widgets/exhibition_section.dart
//
//  CHANGE: Bookmark icon is now larger and more prominent —
//  shown as a rounded box with gold fill when saved,
//  cream/border box when unsaved. Works on both:
//    • Horizontal scroll cards (ExploreScreen)
//    • Grid cards (AllEventsScreen)
// ============================================================

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_bookmark_buttoon.dart';
//
// class ExhibitionSection extends StatelessWidget {
//   final String title;
//   final List<Exhibition> events;
//   final Color accentColor;
//   final VoidCallback onViewAll;
//
//   const ExhibitionSection({
//     super.key,
//     required this.title,
//     required this.events,
//     required this.accentColor,
//     required this.onViewAll,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 22.h),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 11.h),
//             child: Row(
//               children: [
//                 Container(
//                   width: 3.w,
//                   height: 20.h,
//                   decoration: BoxDecoration(
//                     color: accentColor,
//                     borderRadius: BorderRadius.circular(2),
//                   ),
//                 ),
//                 SizedBox(width: 9.w),
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 17.sp,
//                     fontWeight: FontWeight.w700,
//                     color: AppColorsNew.primary,
//                   ),
//                 ),
//                 const Spacer(),
//                 GestureDetector(
//                   onTap: onViewAll,
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         'View All',
//                         style: TextStyle(
//                           fontSize: 11.sp,
//                           fontWeight: FontWeight.w700,
//                           color: accentColor,
//                         ),
//                       ),
//                       SizedBox(width: 2.w),
//                       Icon(Icons.arrow_forward_rounded,
//                           size: 13, color: accentColor),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(
//             height: 185.h, // slightly taller to fit bigger bookmark
//             child: ListView.separated(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//               scrollDirection: Axis.horizontal,
//               physics: const BouncingScrollPhysics(),
//               itemCount: events.length,
//               separatorBuilder: (_, __) => SizedBox(width: 12.w),
//               itemBuilder: (_, i) => ExhibitionCard(
//                 event: events[i],
//                 accentColor: accentColor,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ──────────────────────────────────────────────────────────
// // HORIZONTAL SCROLL CARD  (ExploreScreen)
// // ──────────────────────────────────────────────────────────
// class ExhibitionCard extends StatefulWidget {
//   final Exhibition event;
//   final Color accentColor;
//
//   const ExhibitionCard({
//     super.key,
//     required this.event,
//     this.accentColor = AppColorsNew.primary,
//   });
//
//   @override
//   State<ExhibitionCard> createState() => _ExhibitionCardState();
// }
//
// class _ExhibitionCardState extends State<ExhibitionCard>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 80),
//       reverseDuration: const Duration(milliseconds: 220),
//     );
//     _scale = Tween<double>(begin: 1.0, end: 0.96)
//         .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//   }
//
//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) => _ctrl.reverse(),
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) =>
//             Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           width: 160.w,
//           decoration: BoxDecoration(
//             color: AppColorsNew.surface,
//             borderRadius: BorderRadius.circular(13.r),
//             border: Border.all(color: AppColorsNew.border, width: 1),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.07),
//                 blurRadius: 12,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//
//               // ── IMAGE ──────────────────────────────────
//               ClipRRect(
//                 borderRadius:
//                 BorderRadius.vertical(top: Radius.circular(13.r)),
//                 child: SizedBox(
//                   width: double.infinity,
//                   height: 110.h,
//                   child: Image.network(
//                     widget.event.exhibitionUrl ?? '',
//                     fit: BoxFit.cover,
//                     alignment: Alignment.center,
//                     errorBuilder: (_, __, ___) => Container(
//                       color: AppColorsNew.surfaceAlt,
//                       child: Center(
//                         child: Icon(Icons.image_outlined,
//                             color: AppColorsNew.rule, size: 26),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               // ── INFO PANEL ─────────────────────────────
//               Padding(
//                 padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 10.h),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//
//                     // Exhibition name
//                     Text(
//                       widget.event.exhibitionName ?? '',
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 11.sp,
//                         fontWeight: FontWeight.w600,
//                         color: AppColorsNew.dark,
//                         height: 1.3,
//                       ),
//                     ),
//
//                     SizedBox(height: 8.h),
//
//                     // Date + large bookmark
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Icon(Icons.calendar_today_rounded,
//                             size: 9, color: AppColorsNew.gold),
//                         SizedBox(width: 4.w),
//                         Expanded(
//                           child: Text(
//                             widget.event.startingDate
//                                 ?.toString()
//                                 .split(' ')
//                                 .first ??
//                                 'TBC',
//                             style: TextStyle(
//                               fontSize: 9.5.sp,
//                               color: AppColorsNew.textLight,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//
//                         // ✅ LARGE BOOKMARK BUTTON
//                         LargeBookmarkButton(
//                           exhibitionId: widget.event.id ?? '',
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // ──────────────────────────────────────────────────────────
// // GRID CARD  (AllEventsScreen — after View All)
// // ──────────────────────────────────────────────────────────
// class EventGridCard extends StatefulWidget {
//   final Exhibition event;
//   final VoidCallback? onTap;
//
//   const EventGridCard({super.key, required this.event, this.onTap});
//
//   @override
//   State<EventGridCard> createState() => _EventGridCardState();
// }
//
// class _EventGridCardState extends State<EventGridCard>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 80),
//       reverseDuration: const Duration(milliseconds: 200),
//     );
//     _scale = Tween<double>(begin: 1.0, end: 0.96).animate(
//         CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//   }
//
//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) => _ctrl.reverse(),
//       onTapCancel: () => _ctrl.reverse(),
//       onTap: widget.onTap,
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) =>
//             Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           decoration: BoxDecoration(
//             color: AppColorsNew.surface,
//             borderRadius: BorderRadius.circular(13.r),
//             border: Border.all(color: AppColorsNew.border, width: 1),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.07),
//                 blurRadius: 12,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               // ── IMAGE ──────────────────────────────────
//               Expanded(
//                 flex: 58,
//                 child: ClipRRect(
//                   borderRadius:
//                   BorderRadius.vertical(top: Radius.circular(13.r)),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: Image.network(
//                       widget.event.exhibitionUrl ?? '',
//                       fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) => Container(
//                         color: AppColorsNew.surfaceAlt,
//                         child: Center(
//                           child: Icon(Icons.image_outlined,
//                               color: AppColorsNew.rule, size: 24),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               // ── INFO PANEL ─────────────────────────────
//               Expanded(
//                 flex: 42,
//                 child: Container(
//                   width: double.infinity,
//                   padding: EdgeInsets.fromLTRB(9.w, 7.h, 9.w, 8.h),
//                   decoration: BoxDecoration(
//                     color: AppColorsNew.surface,
//                     borderRadius: BorderRadius.vertical(
//                         bottom: Radius.circular(13.r)),
//                     border: Border(
//                       top: BorderSide(
//                           color: AppColorsNew.border, width: 0.8),
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//
//                       // Name
//                       Text(
//                         widget.event.exhibitionName,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontSize: 10.5.sp,
//                           fontWeight: FontWeight.w600,
//                           color: AppColorsNew.dark,
//                           height: 1.25,
//                         ),
//                       ),
//
//                       // Date + large bookmark
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Icon(Icons.calendar_today_rounded,
//                               size: 9, color: AppColorsNew.gold),
//                           SizedBox(width: 4.w),
//                           Expanded(
//                             child: Text(
//                               widget.event.startingDate
//                                   .toString()
//                                   .split(' ')
//                                   .first,
//                               style: TextStyle(
//                                 fontSize: 9.sp,
//                                 color: AppColorsNew.textLight,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//
//                           // ✅ LARGE BOOKMARK BUTTON
//                           LargeBookmarkButton(
//                             exhibitionId: widget.event.id ?? '',
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// typedef PremiumSection   = ExhibitionSection;
// typedef PremiumEventCard = ExhibitionCard;




// ============================================================
//  exhibition_section.dart  (UPDATED)
//  Cards replaced with flat list rows — no images.
//  Each row: event name + venue + date + bookmark + chevron
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_bookmark_buttoon.dart';

class ExhibitionSection extends StatelessWidget {
  final String title;
  final List<Exhibition> events;
  final Color accentColor;
  final VoidCallback onViewAll;
  final void Function(Exhibition)? onEventTap;

  const ExhibitionSection({
    super.key,
    required this.title,
    required this.events,
    required this.accentColor,
    required this.onViewAll,
    this.onEventTap,
  });

  @override



  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.only(bottom: 22.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── HEADER ────────────────────────────────────────
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 11.h),
            child: Row(
              children: [
                Container(
                  width: 3.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(width: 9.w),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: theme.primaryAccent,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: onViewAll,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View All',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                      SizedBox(width: 2.w),
                      Icon(Icons.arrow_forward_rounded,
                          size: 13, color: accentColor),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── LIST ROWS ─────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),


              child: SizedBox(
                height: 230.h,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  padding:
                  EdgeInsets.symmetric(horizontal: 16.w),

                  physics:
                  const BouncingScrollPhysics(),

                  itemCount:
                  events.length > 10 ? 10 : events.length,

                  itemBuilder: (_, index) {

                    final event = events[index];

                    return EventListRow(
                      event: event,
                      accentColor: accentColor,
                      onTap: () => onEventTap?.call(event),
                    );
                  },
                ),
              ),
            // child: Column(
            //   children: events
            //       .take(3) // show max 3 on explore screen
            //       .map(
            //         (e) => EventListRow(
            //       event: e,
            //       accentColor: accentColor,
            //       onTap: () => onEventTap?.call(e),
            //     ),
            //   )
            //       .toList(),
            // ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// FLAT LIST ROW  (used in ExploreScreen sections)
// ──────────────────────────────────────────────────────────
// class EventListRow extends StatefulWidget {
//   final Exhibition event;
//   final Color accentColor;
//   final VoidCallback? onTap;
//
//   const EventListRow({
//     super.key,
//     required this.event,
//     this.accentColor = AppColorsNew.primary,
//     this.onTap,
//   });
//
//   @override
//   State<EventListRow> createState() => _EventListRowState();
// }
//
// class _EventListRowState extends State<EventListRow>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 80),
//       reverseDuration: const Duration(milliseconds: 200),
//     );
//     _scale = Tween<double>(begin: 1.0, end: 0.97)
//         .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//   }
//
//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) {
//         _ctrl.reverse();
//         widget.onTap?.call();
//       },
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) =>
//             Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           margin: EdgeInsets.only(bottom: 10.h),
//           padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
//           decoration: BoxDecoration(
//             color: AppColorsNew.surface,
//             borderRadius: BorderRadius.circular(12.r),
//             border: Border.all(color: AppColorsNew.border, width: 1),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.04),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               // Left accent bar
//               Container(
//                 width: 3.w,
//                 height: 40.h,
//                 decoration: BoxDecoration(
//                   color: widget.accentColor,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//
//               // Event info
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.event.exhibitionName ?? '',
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 13.sp,
//                         fontWeight: FontWeight.w600,
//                         color: AppColorsNew.dark,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Row(
//                       children: [
//                         Icon(Icons.location_on_outlined,
//                             size: 11, color: AppColorsNew.textMuted),
//                         SizedBox(width: 3.w),
//                         Expanded(
//                           child: Text(
//                             widget.event.venue ?? '',
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               fontSize: 11.sp,
//                               color: AppColorsNew.textLight,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 3.h),
//                     Row(
//                       children: [
//                         Icon(Icons.calendar_today_rounded,
//                             size: 10, color: AppColorsNew.gold),
//                         SizedBox(width: 3.w),
//                         Text(
//                           widget.event.startingDate
//                               ?.toString()
//                               .split(' ')
//                               .first ??
//                               'TBC',
//                           style: TextStyle(
//                             fontSize: 10.sp,
//                             color: AppColorsNew.textLight,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Bookmark + chevron
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   LargeBookmarkButton(
//                     exhibitionId: widget.event.id ?? '',
//                   ),
//                   SizedBox(width: 4.w),
//                   Icon(
//                     Icons.arrow_forward_ios_rounded,
//                     size: 12,
//                     color: AppColorsNew.textMuted,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


class EventListRow extends StatelessWidget {
  final Exhibition event;
  final Color accentColor;
  final VoidCallback? onTap;

  const EventListRow({
    super.key,
    required this.event,
    required this.accentColor,
    this.onTap,
  });

  @override


  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: 170.w,
        margin: EdgeInsets.only(right: 14.w),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22.r),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(22.r),

          child: Stack(
            children: [




              /// IMAGE
              Positioned.fill(
                child: EventImageWidget(
                  imageUrl: event.exhibitionUrl ?? '',
                ),
              ),

              /// DARK OVERLAY
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(.85),
                      ],
                    ),
                  ),
                ),
              ),

              /// BOOKMARK
              Positioned(
                top: 10.h,
                right: 10.w,
                child: LargeBookmarkButton(
                  exhibitionId: event.id ?? '',
                ),
              ),

              /// BADGE
              Positioned(
                top: 10.h,
                left: 10.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius:
                    BorderRadius.circular(30.r),
                  ),
                  child: Text(
                    "LIVE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              /// BOTTOM CONTENT
              Positioned(
                left: 12.w,
                right: 12.w,
                bottom: 12.h,
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    Flexible(
                      child: Text(
                        event.exhibitionName ?? '',
                        maxLines: 2,
                        overflow:
                        TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                    ),

                  //  SizedBox(height: 1.h),

                    Row(
                      children: [

                        Icon(
                          Icons.calendar_today,
                          color: Colors.white70,
                          size: 18.sp,
                        ),

                        SizedBox(width: 4.w),

                        Expanded(
                          child: Text(
                            event.startingDate
                                ?.toString()
                                .split(' ')
                                .first ??
                                '',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ──────────────────────────────────────────────────────────
// ALL EVENTS LIST ROW  (AllEventsScreen — after View All)
// ──────────────────────────────────────────────────────────






class EventGridCard extends StatelessWidget {
  final Exhibition event;
  final VoidCallback? onTap;

  final bool isMyExhibition;

  final VoidCallback? onEdit;
  final VoidCallback? onPreview;
  final VoidCallback? onDelete;

  const EventGridCard({
    super.key,
    required this.event,
    this.onTap,

    this.isMyExhibition = false,

    this.onEdit,
    this.onPreview,
    this.onDelete,
  });


  Widget _placeholder(AppTheme theme) {
    final firstLetter =
    (event.exhibitionName?.isNotEmpty ?? false)
        ? event.exhibitionName![0].toUpperCase()
        : 'E';

    return Container(
      color: theme.primary,
      child: Center(
        child: Text(
          firstLetter,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 42,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
  @override


  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final imageUrl = event.exhibitionUrl ?? '';

    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: theme.border,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            /// IMAGE
            SizedBox(
              height: 150.h,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20.r),
                ),
                child: Stack(
                  children: [

                    Positioned.fill(
                      child: imageUrl.isNotEmpty
                          ? Image.network(
                        imageUrl,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        errorBuilder: (_, __, ___) => _placeholder(theme),
                      )
                          : _placeholder(theme),
                    ),

                    Positioned(
                      top: 10,
                      right: 10,
                      child: isMyExhibition
                          ? PopupMenuButton<String>(
                        icon: const Icon(
                          Icons.more_vert,
                          color: Colors.white,
                        ),
                        onSelected: (value) {
                          switch (value) {
                            case "preview":
                              onPreview?.call();
                              break;

                            case "edit":
                              onEdit?.call();
                              break;

                            case "delete":
                              onDelete?.call();
                              break;
                          }
                        },
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: "preview",
                            child: Text("Preview"),
                          ),
                          PopupMenuItem(
                            value: "edit",
                            child: Text("Edit"),
                          ),
                          PopupMenuItem(
                            value: "delete",
                            child: Text("Delete"),
                          ),
                        ],
                      )
                          : LargeBookmarkButton(
                        exhibitionId: event.id ?? '',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// CONTENT
            Expanded(
              flex: 4,
              child: Padding(
                padding: EdgeInsets.all(10.w),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    Text(
                      event.exhibitionName ??
                          '',
                      maxLines: 2,
                      overflow:
                      TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight:
                        FontWeight.w700,
                        color:
                        AppThemeColors
                            .textPrimary,
                      ),
                    ),

                    SizedBox(height: 6.h),

                    Row(
                      children: [

                        Icon(
                          Icons.location_on,
                          size: 12,
                          color:
                          AppThemeColors
                              .accent,
                        ),

                        SizedBox(width: 3.w),

                        Expanded(
                          child: Text(
                            event.venue ?? '',
                            maxLines: 1,
                            overflow:
                            TextOverflow
                                .ellipsis,
                            style: TextStyle(
                              fontSize: 10.sp,
                              color:
                              AppThemeColors
                                  .textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),

                   // const Spacer(),
                    SizedBox(height: 6.h),

                    Container(
                      padding:
                      EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration:
                      BoxDecoration(
                        color: AppThemeColors
                            .gold
                            .withOpacity(.15),
                        borderRadius:
                        BorderRadius
                            .circular(30),
                      ),
                      child: Text(
                        event.startingDate
                            ?.toString()
                            .split(' ')
                            .first ??
                            '',
                        style: TextStyle(
                          fontSize: 9.sp,
                          fontWeight:
                          FontWeight.w700,
                          color:
                          AppThemeColors
                              .gold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


}



// class EventGridCard extends StatefulWidget {
//   final Exhibition event;
//   final VoidCallback? onTap;
//
//   const EventGridCard({super.key, required this.event, this.onTap});
//
//   @override
//   State<EventGridCard> createState() => _EventGridCardState();
// }
//
// class _EventGridCardState extends State<EventGridCard>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 80),
//       reverseDuration: const Duration(milliseconds: 200),
//     );
//     _scale = Tween<double>(begin: 1.0, end: 0.97).animate(
//         CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//   }
//
//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) {
//         _ctrl.reverse();
//         widget.onTap?.call();
//       },
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) =>
//             Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           margin: EdgeInsets.only(bottom: 10.h),
//           padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
//           decoration: BoxDecoration(
//             color: AppColorsNew.surface,
//             borderRadius: BorderRadius.circular(12.r),
//             border: Border.all(color: AppColorsNew.border, width: 1),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.04),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               // Left accent bar
//               Container(
//                 width: 3.w,
//                 height: 44.h,
//                 decoration: BoxDecoration(
//                   color: AppColorsNew.primary,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//
//               // Info
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.event.exhibitionName,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 13.sp,
//                         fontWeight: FontWeight.w600,
//                         color: AppColorsNew.dark,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Row(
//                       children: [
//                         Icon(Icons.location_on_outlined,
//                             size: 11, color: AppColorsNew.textMuted),
//                         SizedBox(width: 3.w),
//                         Expanded(
//                           child: Text(
//                             widget.event.venue ?? '',
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               fontSize: 11.sp,
//                               color: AppColorsNew.textLight,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 3.h),
//                     Row(
//                       children: [
//                         Icon(Icons.calendar_today_rounded,
//                             size: 10, color: AppColorsNew.gold),
//                         SizedBox(width: 3.w),
//                         Text(
//                           widget.event.startingDate
//                               .toString()
//                               .split(' ')
//                               .first,
//                           style: TextStyle(
//                             fontSize: 10.sp,
//                             color: AppColorsNew.textLight,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Bookmark + chevron
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   LargeBookmarkButton(
//                     exhibitionId: widget.event.id ?? '',
//                   ),
//                   SizedBox(width: 4.w),
//                   Icon(
//                     Icons.arrow_forward_ios_rounded,
//                     size: 12,
//                     color: AppColorsNew.textMuted,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

typedef PremiumSection   = ExhibitionSection;
typedef PremiumEventCard = EventListRow;





class EventImageWidget extends StatefulWidget {
  final String imageUrl;
  final double borderRadius;

  const EventImageWidget({
    super.key,
    required this.imageUrl,
    this.borderRadius = 20,
  });

  @override
  State<EventImageWidget> createState() =>
      _EventImageWidgetState();
}

class _EventImageWidgetState
    extends State<EventImageWidget> {

  Color? bgColor;

  @override
  void initState() {
    super.initState();

    if (widget.imageUrl.isNotEmpty) {
      _extractColor();
    }
  }

  Future<void> _extractColor() async {
    try {
      final palette =
      await PaletteGenerator.fromImageProvider(
        NetworkImage(widget.imageUrl),
      );

      if (!mounted) return;

      setState(() {
        bgColor =
            palette.vibrantColor?.color ??
                palette.lightVibrantColor?.color ??
                palette.darkVibrantColor?.color ??
                palette.dominantColor?.color ??
                context.appTheme.primary;
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return ClipRRect(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(widget.borderRadius),
      ),

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        color: bgColor ?? theme.primary,
        child: widget.imageUrl.isNotEmpty
            ? Image.network(
          widget.imageUrl,
          fit: BoxFit.contain,
          width: double.infinity,
          errorBuilder: (_, __, ___) {
            return _placeholder(theme);
          },
        )
            : _placeholder(theme),
      ),
    );
  }

  Widget _placeholder(AppTheme theme) {
    return Container(
      color: theme.primary,
      child: const Center(
        child: Icon(
          Icons.image_outlined,
          color: Colors.white,
          size: 40,
        ),
      ),
    );
  }
}


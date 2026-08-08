
// //                              stops: const [0.7, 1.0],
// //                           begin: Alignment.topCenter,
// //                           end: Alignment.bottomCenter,
// //                         ),
// //                       ),
// //                     ),
// //                     Positioned(
// //                       top: 12.h,
// //                       right: 12.w,
// //                       child: Container(
// //                         decoration: BoxDecoration(
// //                           color: Colors.black.withOpacity(0.3),
// //                           shape: BoxShape.circle,
// //                         ),
// //                         child: LargeBookmarkButton(exhibitionId: event.id ?? ''),
// //                       ),
// //                     ),
// //                     Positioned(
// //                       bottom: 12.h,
// //                       left: 12.w,
// //                       child: Container(
// //                         padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
// //                         decoration: BoxDecoration(
// //                           color: widget.theme.accent,
// //                           borderRadius: BorderRadius.circular(8.r),
// //                         ),
// //                         child: Text(
// //                           'TRENDING',
// //                           style: TextStyle(
// //                             fontSize: 9.sp,
// //                             fontWeight: FontWeight.w800,
// //                             color: Colors.white,
// //                             letterSpacing: 1,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               Padding(
// //                 padding: EdgeInsets.all(14.w),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(
// //                       event.exhibitionName ?? '',
// //                       maxLines: 1,
// //                       overflow: TextOverflow.ellipsis,
// //                       style: TextStyle(
// //                         fontSize: 15.sp,
// //                         fontWeight: FontWeight.w700,
// //                         color: widget.theme.textMain,
// //                       ),
// //                     ),
// //                     SizedBox(height: 6.h),
// //                     Row(
// //                       children: [
// //                         Icon(Icons.location_on_outlined, size: 12, color: widget.theme.textSecondary),
// //                         SizedBox(width: 4.w),
// //                         Expanded(
// //                           child: Text(
// //                             event.venue ?? '',
// //                             maxLines: 1,
// //                             overflow: TextOverflow.ellipsis,
// //                             style: TextStyle(fontSize: 11.sp, color: widget.theme.textSecondary),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // // =============================================================================
// // // PROMO BANNER
// // // =============================================================================
// // class _PromoBanner extends StatelessWidget {
// //   final _AppTheme theme;
// //   const _PromoBanner({required this.theme});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
// //       child: Container(
// //         padding: EdgeInsets.all(20.w),
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [theme.primary, theme.secondary],
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //           borderRadius: BorderRadius.circular(20.r),
// //           boxShadow: [
// //             BoxShadow(
// //               color: theme.primary.withOpacity(0.3),
// //               blurRadius: 20,
// //               offset: const Offset(0, 10),
// //             ),
// //           ],
// //         ),
// //         child: Row(
// //           children: [
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     'EARLY BIRD',
// //                     style: TextStyle(
// //                       fontSize: 10.sp,
// //                       fontWeight: FontWeight.w800,
// //                       color: theme.accentSoft,
// //                       letterSpacing: 2,
// //                     ),
// //                   ),
// //                   SizedBox(height: 8.h),
// //                   Text(
// //                     'Get 30% Off on\nPremium Passes',
// //                     style: TextStyle(
// //                       fontSize: 20.sp,
// //                       fontWeight: FontWeight.w700,
// //                       color: Colors.white,
// //                       height: 1.3,
// //                     ),
// //                   ),
// //                   SizedBox(height: 12.h),
// //                   Container(
// //                     padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
// //                     decoration: BoxDecoration(
// //                       color: theme.accent,
// //                       borderRadius: BorderRadius.circular(12.r),
// //                     ),
// //                     child: Text(
// //                       'Book Now',
// //                       style: TextStyle(
// //                         fontSize: 12.sp,
// //                         fontWeight: FontWeight.w700,
// //                         color: Colors.white,
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             SizedBox(width: 12.w),
// //             Icon(Icons.local_offer_rounded, size: 56, color: Colors.white.withOpacity(0.2)),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // // =============================================================================
// // // SPOTLIGHT SECTION
// // // =============================================================================
// // class _SpotlightSection extends StatelessWidget {
// //   final List<Exhibition> events;
// //   final _AppTheme theme;
// //   final void Function(Exhibition) onEventTap;
// //
// //   const _SpotlightSection({
// //     required this.events,
// //     required this.theme,
// //     required this.onEventTap,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Padding(
// //           padding: EdgeInsets.symmetric(horizontal: 24.w),
// //           child: Text(
// //             'In the Spotlight'.toUpperCase(),
// //             style: TextStyle(
// //               fontSize: 13.sp,
// //               fontWeight: FontWeight.w800,
// //               color: theme.textMain,
// //               letterSpacing: 2,
// //             ),
// //           ),
// //         ),
// //         SizedBox(height: 16.h),
// //         SizedBox(
// //           height: 280.h,
// //           child: ListView.separated(
// //             padding: EdgeInsets.symmetric(horizontal: 24.w),
// //             scrollDirection: Axis.horizontal,
// //             physics: const BouncingScrollPhysics(),
// //             itemCount: events.take(4).length,
// //             separatorBuilder: (_, __) => SizedBox(width: 14.w),
// //             itemBuilder: (_, i) => _SpotlightCard(
// //               event: events[i],
// //               theme: theme,
// //               onTap: () => onEventTap(events[i]),
// //             ),
// //           ),
// //         ),
// //         SizedBox(height: 8.h),
// //       ],
// //     );
// //   }
// // }
// //
// // class _SpotlightCard extends StatefulWidget {
// //   final Exhibition event;
// //   final _AppTheme theme;
// //   final VoidCallback onTap;
// //
// //   const _SpotlightCard({required this.event, required this.theme, required this.onTap});
// //
// //   @override
// //   State<_SpotlightCard> createState() => _SpotlightCardState();
// // }
// //
// // class _SpotlightCardState extends State<_SpotlightCard> with SingleTickerProviderStateMixin {
// //   late AnimationController _ctrl;
// //   late Animation<double> _scale;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _ctrl = AnimationController(
// //       vsync: this,
// //       duration: const Duration(milliseconds: 120),
// //       reverseDuration: const Duration(milliseconds: 200),
// //     );
// //     _scale = Tween<double>(begin: 1.0, end: 0.97).animate(
// //       CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     _ctrl.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final event = widget.event;
// //     return GestureDetector(
// //       onTapDown: (_) => _ctrl.forward(),
// //       onTapUp: (_) {
// //         _ctrl.reverse();
// //         widget.onTap();
// //       },
// //       onTapCancel: () => _ctrl.reverse(),
// //       child: AnimatedBuilder(
// //         animation: _scale,
// //         builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
// //         child: Container(
// //           width: 220.w,
// //           decoration: BoxDecoration(
// //             color: widget.theme.cardBg,
// //             borderRadius: BorderRadius.circular(20.r),
// //             boxShadow: [
// //               BoxShadow(
// //                 color: widget.theme.shadow,
// //                 blurRadius: 16,
// //                 offset: const Offset(0, 8),
// //               ),
// //             ],
// //           ),
// //           child: ClipRRect(
// //             borderRadius: BorderRadius.circular(20.r),
// //             child: Stack(
// //               children: [
// //                 Image.network(
// //                   event.exhibitionUrl ?? '',
// //                   height: 280.h,
// //                   width: 220.w,
// //                   fit: BoxFit.cover,
// //                   errorBuilder: (_, __, ___) => Container(
// //                     height: 280.h,
// //                     color: widget.theme.surfaceWarm,
// //                   ),
// //                 ),
// //                 Container(
// //                   height: 280.h,
// //                   decoration: BoxDecoration(
// //                     gradient: LinearGradient(
// //                       colors: [Colors.transparent, Colors.black.withOpacity(0.75)],
// //                       stops: const [0.4, 1.0],
// //                       begin: Alignment.topCenter,
// //                       end: Alignment.bottomCenter,
// //                     ),
// //                   ),
// //                 ),
// //                 Positioned(
// //                   top: 12.h,
// //                   right: 12.w,
// //                   child: Container(
// //                     decoration: BoxDecoration(
// //                       color: Colors.black.withOpacity(0.3),
// //                       shape: BoxShape.circle,
// //                     ),
// //                     child: LargeBookmarkButton(exhibitionId: event.id ?? ''),
// //                   ),
// //                 ),
// //                 Positioned(
// //                   left: 14.w,
// //                   right: 14.w,
// //                   bottom: 16.h,
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         event.exhibitionName ?? '',
// //                         maxLines: 2,
// //                         overflow: TextOverflow.ellipsis,
// //                         style: TextStyle(
// //                           fontSize: 16.sp,
// //                           fontWeight: FontWeight.w700,
// //                           color: Colors.white,
// //                           height: 1.2,
// //                         ),
// //                       ),
// //                       SizedBox(height: 8.h),
// //                       Row(
// //                         children: [
// //                           Icon(Icons.location_on_outlined, size: 11, color: widget.theme.accentSoft),
// //                           SizedBox(width: 4.w),
// //                           Expanded(
// //                             child: Text(
// //                               event.venue ?? '',
// //                               maxLines: 1,
// //                               overflow: TextOverflow.ellipsis,
// //                               style: TextStyle(
// //                                 fontSize: 11.sp,
// //                                 color: Colors.white.withOpacity(0.8),
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // // =============================================================================
// // // OFFERS SECTION
// // // =============================================================================
// // class _OffersSection extends StatelessWidget {
// //   final _AppTheme theme;
// //   const _OffersSection({required this.theme});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
// //       child: Container(
// //         padding: EdgeInsets.all(18.w),
// //         decoration: BoxDecoration(
// //           color: theme.surface,
// //           borderRadius: BorderRadius.circular(20.r),
// //           border: Border.all(color: theme.border, width: 1),
// //           boxShadow: [
// //             BoxShadow(color: theme.shadow, blurRadius: 16, offset: const Offset(0, 6)),
// //           ],
// //         ),
// //         child: Row(
// //           children: [
// //             Container(
// //               width: 56.w,
// //               height: 56.w,
// //               decoration: BoxDecoration(
// //                 gradient: LinearGradient(
// //                   colors: [theme.accent, theme.accentSoft],
// //                   begin: Alignment.topLeft,
// //                   end: Alignment.bottomRight,
// //                 ),
// //                 borderRadius: BorderRadius.circular(16.r),
// //               ),
// //               child: Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 28),
// //             ),
// //             SizedBox(width: 14.w),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     'Exclusive Offers',
// //                     style: TextStyle(
// //                       fontSize: 15.sp,
// //                       fontWeight: FontWeight.w700,
// //                       color: theme.textMain,
// //                     ),
// //                   ),
// //                   SizedBox(height: 4.h),
// //                   Text(
// //                     'Unlock benefits with partner exhibitions',
// //                     style: TextStyle(
// //                       fontSize: 12.sp,
// //                       color: theme.textSecondary,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Container(
// //               padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
// //               decoration: BoxDecoration(
// //                 color: theme.accent.withOpacity(0.1),
// //                 borderRadius: BorderRadius.circular(12.r),
// //               ),
// //               child: Text(
// //                 'Explore',
// //                 style: TextStyle(
// //                   fontSize: 12.sp,
// //                   fontWeight: FontWeight.w700,
// //                   color: theme.accent,
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // // =============================================================================
// // // NEWS WITH IMAGES - Redesigned with actual images
// // // =============================================================================
// // class _NewsWithImagesSection extends ConsumerWidget {
// //   final _AppTheme theme;
// //   const _NewsWithImagesSection({required this.theme});
// //
// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final newsState = ref.watch(newsProvider);
// //     if (newsState.newsList.isEmpty) return const SizedBox.shrink();
// //
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Padding(
// //           padding: EdgeInsets.symmetric(horizontal: 24.w),
// //           child: Row(
// //             children: [
// //               Text(
// //                 'LATEST NEWS'.toUpperCase(),
// //                 style: TextStyle(
// //                   fontSize: 13.sp,
// //                   fontWeight: FontWeight.w800,
// //                   color: theme.textMain,
// //                   letterSpacing: 2,
// //                 ),
// //               ),
// //               const Spacer(),
// //               Text(
// //                 'See all',
// //                 style: TextStyle(
// //                   fontSize: 12.sp,
// //                   fontWeight: FontWeight.w600,
// //                   color: theme.accent,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //         SizedBox(height: 16.h),
// //         SizedBox(
// //           height: 200.h,
// //           child: ListView.separated(
// //             padding: EdgeInsets.symmetric(horizontal: 24.w),
// //             scrollDirection: Axis.horizontal,
// //             physics: const BouncingScrollPhysics(),
// //             itemCount: newsState.newsList.take(5).length,
// //             separatorBuilder: (_, __) => SizedBox(width: 12.w),
// //             itemBuilder: (_, i) {
// //               final news = newsState.newsList[i];
// //               return Container(
// //                 width: 300.w,
// //                 decoration: BoxDecoration(
// //                   color: theme.cardBg,
// //                   borderRadius: BorderRadius.circular(20.r),
// //                   border: Border.all(color: theme.border, width: 1),
// //                   boxShadow: [
// //                     BoxShadow(color: theme.shadow, blurRadius: 12, offset: const Offset(0, 6)),
// //                   ],
// //                 ),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     ClipRRect(
// //                       borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
// //                       child: Image.network(
// //                         'https://images.unsplash.com/photo-1504711434969-e33886168db5?w=400&q=80',
// //                         height: 110.h,
// //                         width: 300.w,
// //                         fit: BoxFit.cover,
// //                         errorBuilder: (_, __, ___) => Container(
// //                           height: 110.h,
// //                           color: theme.surfaceWarm,
// //                           child: Center(
// //                             child: Icon(Icons.article_rounded, color: theme.textMuted, size: 32),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                     Padding(
// //                       padding: EdgeInsets.all(14.w),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Container(
// //                             padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
// //                             decoration: BoxDecoration(
// //                               color: theme.accent.withOpacity(0.1),
// //                               borderRadius: BorderRadius.circular(6.r),
// //                             ),
// //                             child: Text(
// //                               'NEWS',
// //                               style: TextStyle(
// //                                 fontSize: 9.sp,
// //                                 fontWeight: FontWeight.w800,
// //                                 color: theme.accent,
// //                                 letterSpacing: 1,
// //                               ),
// //                             ),
// //                           ),
// //                           SizedBox(height: 8.h),
// //                           Text(
// //                             news.title ?? 'News',
// //                             maxLines: 2,
// //                             overflow: TextOverflow.ellipsis,
// //                             style: TextStyle(
// //                               fontSize: 14.sp,
// //                               fontWeight: FontWeight.w700,
// //                               color: theme.textMain,
// //                               height: 1.3,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //         SizedBox(height: 16.h),
// //       ],
// //     );
// //   }
// // }
// //
// // // =============================================================================
// // // WHY EXHIBIT CARD
// // // =============================================================================
// // class _WhyExhibitCard extends StatelessWidget {
// //   final _AppTheme theme;
// //   const _WhyExhibitCard({required this.theme});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
// //       child: Container(
// //         padding: EdgeInsets.all(24.w),
// //         decoration: BoxDecoration(
// //           color: theme.primary,
// //           borderRadius: BorderRadius.circular(24.r),
// //           boxShadow: [
// //             BoxShadow(
// //               color: theme.primary.withOpacity(0.25),
// //               blurRadius: 24,
// //               offset: const Offset(0, 12),
// //             ),
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               'ABOUT ONEXHIB',
// //               style: TextStyle(
// //                 fontSize: 10.sp,
// //                 fontWeight: FontWeight.w800,
// //                 color: theme.accentSoft,
// //                 letterSpacing: 2,
// //               ),
// //             ),
// //             SizedBox(height: 12.h),
// //             Text(
// //               'Discover World-Class Exhibitions',
// //               style: TextStyle(
// //                 fontSize: 22.sp,
// //                 fontWeight: FontWeight.w300,
// //                 color: Colors.white,
// //                 height: 1.2,
// //               ),
// //             ),
// //             SizedBox(height: 12.h),
// //             Text(
// //               "Your centralized platform to discover, explore, and participate in exhibitions worldwide.",
// //               style: TextStyle(
// //                 fontSize: 13.sp,
// //                 height: 1.6,
// //                 color: Colors.white.withOpacity(0.75),
// //               ),
// //             ),
// //             SizedBox(height: 20.h),
// //             GestureDetector(
// //               onTap: () => Navigator.push(
// //                 context,
// //                 PageRouteBuilder(
// //                   pageBuilder: (_, a, __) => const WhyExhibitDetailScreen(),
// //                   transitionsBuilder: (_, anim, __, child) => SlideTransition(
// //                     position: Tween(begin: const Offset(1, 0), end: Offset.zero)
// //                         .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
// //                     child: child,
// //                   ),
// //                   transitionDuration: const Duration(milliseconds: 350),
// //                 ),
// //               ),
// //               child: Container(
// //                 padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
// //                 decoration: BoxDecoration(
// //                   color: theme.accent,
// //                   borderRadius: BorderRadius.circular(14.r),
// //                 ),
// //                 child: Text(
// //                   'LEARN MORE',
// //                   style: TextStyle(
// //                     fontSize: 11.sp,
// //                     fontWeight: FontWeight.w800,
// //                     color: Colors.white,
// //                     letterSpacing: 1.5,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // // =============================================================================
// // // SLEEK BOTTOM NAV - Clean, minimal, no floating pill
// // // =============================================================================
// // class _SleekBottomNav extends StatelessWidget {
// //   final int selectedIndex;
// //   final _AppTheme theme;
// //   final Function(int) onTap;
// //
// //   const _SleekBottomNav({
// //     required this.selectedIndex,
// //     required this.theme,
// //     required this.onTap,
// //   });
// //
// //   static const _items = [
// //     _NavItem(icon: Icons.explore_outlined, active: Icons.explore_rounded, label: 'Explore'),
// //     _NavItem(icon: Icons.calendar_today_outlined, active: Icons.calendar_month_rounded, label: 'Events'),
// //     _NavItem(icon: Icons.location_on_outlined, active: Icons.location_on_rounded, label: 'Nearby'),
// //     _NavItem(icon: Icons.person_outline_rounded, active: Icons.person_rounded, label: 'Profile'),
// //   ];
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: theme.surface,
// //         border: Border(top: BorderSide(color: theme.border, width: 0.5)),
// //         boxShadow: [
// //           BoxShadow(
// //             color: theme.shadow,
// //             blurRadius: 20,
// //             offset: const Offset(0, -4),
// //           ),
// //         ],
// //       ),
// //       child: SafeArea(
// //         top: false,
// //         child: Padding(
// //           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
// //           child: Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceAround,
// //             children: List.generate(
// //               _items.length,
// //                   (i) => _SleekNavTile(
// //                 item: _items[i],
// //                 selected: selectedIndex == i,
// //                 theme: theme,
// //                 onTap: () => onTap(i),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // class _NavItem {
// //   final IconData icon, active;
// //   final String label;
// //   const _NavItem({required this.icon, required this.active, required this.label});
// // }
// //
// // class _SleekNavTile extends StatelessWidget {
// //   final _NavItem item;
// //   final bool selected;
// //   final _AppTheme theme;
// //   final VoidCallback onTap;
// //
// //   const _SleekNavTile({
// //     required this.item,
// //     required this.selected,
// //     required this.theme,
// //     required this.onTap,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return GestureDetector(
// //       onTap: onTap,
// //       behavior: HitTestBehavior.opaque,
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 250),
// //         curve: Curves.easeOutCubic,
// //         padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
// //         decoration: BoxDecoration(
// //           color: selected ? theme.accent.withOpacity(0.12) : Colors.transparent,
// //           borderRadius: BorderRadius.circular(14.r),
// //         ),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             AnimatedScale(
// //               scale: selected ? 1.15 : 1.0,
// //               duration: const Duration(milliseconds: 200),
// //               child: Icon(
// //                 selected ? item.active : item.icon,
// //                 size: 24,
// //                 color: selected ? theme.accent : theme.textMuted,
// //               ),
// //             ),
// //             SizedBox(height: 4.h),
// //             Text(
// //               item.label,
// //               style: TextStyle(
// //                 fontSize: 10.sp,
// //                 fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
// //                 color: selected ? theme.accent : theme.textMuted,
// //               ),
// //             ),
// //             SizedBox(height: 2.h),
// //             AnimatedContainer(
// //               duration: const Duration(milliseconds: 250),
// //               width: selected ? 20.w : 0,
// //               height: 3,
// //               decoration: BoxDecoration(
// //                 color: theme.accent,
// //                 borderRadius: BorderRadius.circular(2.r),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // // =============================================================================
// // // SHIMMER LOADER
// // // =============================================================================
// // class _ShimmerLoader extends StatelessWidget {
// //   final _AppTheme theme;
// //   final AnimationController controller;
// //   const _ShimmerLoader({required this.theme, required this.controller});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return AnimatedBuilder(
// //       animation: controller,
// //       builder: (_, __) {
// //         final g = LinearGradient(
// //           colors: [theme.shimmerBase, theme.shimmerHighlight, theme.shimmerBase],
// //           stops: [
// //             (controller.value - 0.3).clamp(0.0, 1.0),
// //             controller.value.clamp(0.0, 1.0),
// //             (controller.value + 0.3).clamp(0.0, 1.0),
// //           ],
// //           begin: Alignment.centerLeft,
// //           end: Alignment.centerRight,
// //         );
// //         return Padding(
// //           padding: EdgeInsets.all(24.w),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               _sb(40.h, 200.w, g),
// //               SizedBox(height: 20.h),
// //               _sb(160.h, double.infinity, g),
// //               SizedBox(height: 20.h),
// //               _sb(170.h, double.infinity, g),
// //               SizedBox(height: 20.h),
// //               _sb(160.h, double.infinity, g),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// //
// //   Widget _sb(double h, double w, LinearGradient g) => Container(
// //     height: h,
// //     width: w,
// //     decoration: BoxDecoration(gradient: g, borderRadius: BorderRadius.circular(16.r)),
// //   );
// // }
// //
// // // =============================================================================
// // // SEARCH OVERLAY
// // // =============================================================================
// // class _SearchOverlay extends ConsumerWidget {
// //   final LayerLink link;
// //   final WidgetRef ref;
// //   final _AppTheme theme;
// //   final void Function(String type, Map<String, dynamic> item) onTap;
// //   final VoidCallback onClose;
// //
// //   const _SearchOverlay({
// //     required this.link,
// //     required this.ref,
// //     required this.theme,
// //     required this.onTap,
// //     required this.onClose,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final searchState = ref.watch(searchProvider);
// //     final screenWidth = MediaQuery.of(context).size.width;
// //
// //     return GestureDetector(
// //       onTap: onClose,
// //       behavior: HitTestBehavior.translucent,
// //       child: Stack(
// //         children: [
// //           CompositedTransformFollower(
// //             link: link,
// //             showWhenUnlinked: false,
// //             offset: Offset(0, 56.h),
// //             child: GestureDetector(
// //               onTap: () {},
// //               child: Material(
// //                 color: Colors.transparent,
// //                 child: Container(
// //                   width: screenWidth - 48.w,
// //                   constraints: BoxConstraints(maxHeight: 400.h),
// //                   decoration: BoxDecoration(
// //                     color: theme.surface,
// //                     borderRadius: BorderRadius.circular(20.r),
// //                     border: Border.all(color: theme.border),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: theme.shadow,
// //                         blurRadius: 32,
// //                         offset: const Offset(0, 12),
// //                       ),
// //                     ],
// //                   ),
// //                   child: ClipRRect(
// //                     borderRadius: BorderRadius.circular(20.r),
// //                     child: _buildBody(searchState),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildBody(SearchState state) {
// //     if (state.isLoading) {
// //       return Padding(
// //         padding: EdgeInsets.symmetric(vertical: 32.h),
// //         child: Center(
// //           child: CircularProgressIndicator(strokeWidth: 2, color: theme.accent),
// //         ),
// //       );
// //     }
// //
// //     if (state.error != null) {
// //       return Padding(
// //         padding: EdgeInsets.all(16.w),
// //         child: Row(
// //           children: [
// //             Icon(Icons.wifi_off_rounded, size: 16, color: theme.textSecondary),
// //             SizedBox(width: 8.w),
// //             Text(
// //               'Could not connect. Try again.',
// //               style: TextStyle(fontSize: 12.sp, color: theme.textSecondary),
// //             ),
// //           ],
// //         ),
// //       );
// //     }
// //
// //     if (state.result == null || state.result!.isEmpty) {
// //       return Padding(
// //         padding: EdgeInsets.all(16.w),
// //         child: Row(
// //           children: [
// //             Icon(Icons.search_off_rounded, size: 16, color: theme.textSecondary),
// //             SizedBox(width: 8.w),
// //             Expanded(
// //               child: Text(
// //                 'No results found for "${state.query}"',
// //                 style: TextStyle(fontSize: 12.sp, color: theme.textSecondary),
// //               ),
// //             ),
// //           ],
// //         ),
// //       );
// //     }
// //
// //     final List<Widget> rows = [];
// //
// //     if (state.result!.exhibitions.isNotEmpty) {
// //       rows.add(_SearchSectionHeader(
// //         icon: Icons.event_rounded,
// //         label: 'Exhibitions',
// //         count: state.result!.exhibitions.length,
// //         theme: theme,
// //       ));
// //       for (final ex in state.result!.exhibitions) {
// //         rows.add(_SearchExhibitionRow(item: ex, onTap: () => onTap('exhibition', ex), theme: theme));
// //       }
// //     }
// //
// //     if (state.result!.companies.isNotEmpty) {
// //       rows.add(_SearchSectionHeader(
// //         icon: Icons.business_rounded,
// //         label: 'Companies',
// //         count: state.result!.companies.length,
// //         theme: theme,
// //       ));
// //       for (final co in state.result!.companies) {
// //         rows.add(_SearchCompanyRow(item: co, onTap: () => onTap('company', co), theme: theme));
// //       }
// //     }
// //
// //     if (state.result!.products.isNotEmpty) {
// //       rows.add(_SearchSectionHeader(
// //         icon: Icons.inventory_2_rounded,
// //         label: 'Products',
// //         count: state.result!.products.length,
// //         theme: theme,
// //       ));
// //       for (final pr in state.result!.products) {
// //         rows.add(_SearchProductRow(item: pr, onTap: () => onTap('product', pr), theme: theme));
// //       }
// //     }
// //
// //     return ListView.builder(
// //       shrinkWrap: true,
// //       physics: const BouncingScrollPhysics(),
// //       padding: EdgeInsets.symmetric(vertical: 6.h),
// //       itemCount: rows.length,
// //       itemBuilder: (_, i) => rows[i],
// //     );
// //   }
// // }
// //
// // class _SearchSectionHeader extends StatelessWidget {
// //   final IconData icon;
// //   final String label;
// //   final int count;
// //   final _AppTheme theme;
// //
// //   const _SearchSectionHeader({
// //     required this.icon,
// //     required this.label,
// //     required this.count,
// //     required this.theme,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, 8.h),
// //       color: theme.surfaceWarm,
// //       child: Row(
// //         children: [
// //           Icon(icon, size: 12.sp, color: theme.accent),
// //           SizedBox(width: 6.w),
// //           Text(
// //             label.toUpperCase(),
// //             style: TextStyle(
// //               fontSize: 9.sp,
// //               fontWeight: FontWeight.w800,
// //               color: theme.accent,
// //               letterSpacing: 1.2,
// //             ),
// //           ),
// //           const Spacer(),
// //           Text(
// //             '$count found',
// //             style: TextStyle(
// //               fontSize: 9.sp,
// //               fontWeight: FontWeight.w600,
// //               color: theme.textSecondary,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// // class _SearchExhibitionRow extends StatelessWidget {
// //   final Map<String, dynamic> item;
// //   final VoidCallback onTap;
// //   final _AppTheme theme;
// //
// //   const _SearchExhibitionRow({required this.item, required this.onTap, required this.theme});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final name = item['exhibition_name'] ?? 'Unknown';
// //     final venue = item['venue'] ?? '';
// //     final city = item['city'] ?? '';
// //     final country = item['country'] ?? '';
// //     final category = item['category'] ?? '';
// //     final imageUrl = item['exhibtion_url'] ?? '';
// //     final startDate = item['starting_date'] != null
// //         ? item['starting_date'].toString().split('T').first
// //         : '';
// //     final endDate = item['ending_date'] != null
// //         ? item['ending_date'].toString().split('T').first
// //         : '';
// //
// //     return InkWell(
// //       onTap: onTap,
// //       splashColor: theme.accent.withOpacity(0.05),
// //       child: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
// //         child: Row(
// //           children: [
// //             ClipRRect(
// //               borderRadius: BorderRadius.circular(10.r),
// //               child: imageUrl.isNotEmpty
// //                   ? Image.network(
// //                 imageUrl,
// //                 width: 44.w,
// //                 height: 44.w,
// //                 fit: BoxFit.cover,
// //                 errorBuilder: (_, __, ___) => _imgPlaceholder(Icons.event_rounded, theme.accent),
// //               )
// //                   : _imgPlaceholder(Icons.event_rounded, theme.accent),
// //             ),
// //             SizedBox(width: 12.w),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     name,
// //                     maxLines: 1,
// //                     overflow: TextOverflow.ellipsis,
// //                     style: TextStyle(
// //                       fontSize: 13.sp,
// //                       fontWeight: FontWeight.w600,
// //                       color: theme.textMain,
// //                     ),
// //                   ),
// //                   SizedBox(height: 4.h),
// //                   if (category.isNotEmpty)
// //                     Text(
// //                       category.toUpperCase(),
// //                       style: TextStyle(
// //                         fontSize: 8.sp,
// //                         fontWeight: FontWeight.w800,
// //                         color: theme.accent,
// //                         letterSpacing: 1,
// //                       ),
// //                     ),
// //                   SizedBox(height: 4.h),
// //                   if (venue.isNotEmpty)
// //                     Row(
// //                       children: [
// //                         Icon(Icons.location_on_outlined, size: 10.sp, color: theme.textSecondary),
// //                         SizedBox(width: 3.w),
// //                         Expanded(
// //                           child: Text(
// //                             [venue, city, country].where((e) => e.isNotEmpty).join(', '),
// //                             maxLines: 1,
// //                             overflow: TextOverflow.ellipsis,
// //                             style: TextStyle(fontSize: 10.sp, color: theme.textSecondary),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   SizedBox(height: 3.h),
// //                   if (startDate.isNotEmpty)
// //                     Row(
// //                       children: [
// //                         Icon(Icons.calendar_today_rounded, size: 10.sp, color: theme.accent),
// //                         SizedBox(width: 3.w),
// //                         Text(
// //                           endDate.isNotEmpty ? '$startDate → $endDate' : startDate,
// //                           style: TextStyle(fontSize: 10.sp, color: theme.textSecondary),
// //                         ),
// //                       ],
// //                     ),
// //                 ],
// //               ),
// //             ),
// //             SizedBox(width: 6.w),
// //             Icon(Icons.arrow_forward_ios_rounded, size: 11.sp, color: theme.textSecondary),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // class _SearchCompanyRow extends StatelessWidget {
// //   final Map<String, dynamic> item;
// //   final VoidCallback onTap;
// //   final _AppTheme theme;
// //
// //   const _SearchCompanyRow({required this.item, required this.onTap, required this.theme});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final name = item['name'] ?? item['company_name'] ?? 'Unknown';
// //     final nature = item['nature'] ?? '';
// //     final address = item['address'] ?? '';
// //     final category = item['category'] ?? '';
// //     final imageUrl = item['company_url'] ?? '';
// //
// //     return InkWell(
// //       onTap: onTap,
// //       splashColor: theme.accent.withOpacity(0.05),
// //       child: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
// //         child: Row(
// //           children: [
// //             ClipRRect(
// //               borderRadius: BorderRadius.circular(10.r),
// //               child: imageUrl.isNotEmpty
// //                   ? Image.network(
// //                 imageUrl,
// //                 width: 44.w,
// //                 height: 44.w,
// //                 fit: BoxFit.cover,
// //                 errorBuilder: (_, __, ___) => _imgPlaceholder(Icons.business_rounded, theme.secondary),
// //               )
// //                   : _imgPlaceholder(Icons.business_rounded, theme.secondary),
// //             ),
// //             SizedBox(width: 12.w),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     name,
// //                     maxLines: 1,
// //                     overflow: TextOverflow.ellipsis,
// //                     style: TextStyle(
// //                       fontSize: 13.sp,
// //                       fontWeight: FontWeight.w600,
// //                       color: theme.textMain,
// //                     ),
// //                   ),
// //                   SizedBox(height: 4.h),
// //                   Row(
// //                     children: [
// //                       if (nature.isNotEmpty)
// //                         Text(
// //                           nature.toUpperCase(),
// //                           style: TextStyle(
// //                             fontSize: 8.sp,
// //                             fontWeight: FontWeight.w800,
// //                             color: theme.secondary,
// //                             letterSpacing: 1,
// //                           ),
// //                         ),
// //                       if (nature.isNotEmpty && category.isNotEmpty)
// //                         Text('  •  ', style: TextStyle(fontSize: 9.sp, color: theme.textSecondary)),
// //                       if (category.isNotEmpty)
// //                         Text(
// //                           category.toUpperCase(),
// //                           style: TextStyle(
// //                             fontSize: 8.sp,
// //                             fontWeight: FontWeight.w800,
// //                             color: theme.accent,
// //                             letterSpacing: 1,
// //                           ),
// //                         ),
// //                     ],
// //                   ),
// //                   if (address.isNotEmpty) ...[
// //                     SizedBox(height: 4.h),
// //                     Row(
// //                       children: [
// //                         Icon(Icons.location_on_outlined, size: 10.sp, color: theme.textSecondary),
// //                         SizedBox(width: 3.w),
// //                         Expanded(
// //                           child: Text(
// //                             address,
// //                             maxLines: 1,
// //                             overflow: TextOverflow.ellipsis,
// //                             style: TextStyle(fontSize: 10.sp, color: theme.textSecondary),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ],
// //               ),
// //             ),
// //             SizedBox(width: 6.w),
// //             Icon(Icons.arrow_forward_ios_rounded, size: 11.sp, color: theme.textSecondary),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // class _SearchProductRow extends StatelessWidget {
// //   final Map<String, dynamic> item;
// //   final VoidCallback onTap;
// //   final _AppTheme theme;
// //
// //   const _SearchProductRow({required this.item, required this.onTap, required this.theme});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final name = item['name'] ?? item['product_name'] ?? 'Unknown';
// //     final price = item['price'];
// //     final category = item['category'] ?? '';
// //     final details = item['details'] ?? '';
// //     final imageUrl = item['product_url'] ?? '';
// //
// //     return InkWell(
// //       onTap: onTap,
// //       splashColor: theme.accent.withOpacity(0.05),
// //       child: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
// //         child: Row(
// //           children: [
// //             ClipRRect(
// //               borderRadius: BorderRadius.circular(10.r),
// //               child: imageUrl.isNotEmpty
// //                   ? Image.network(
// //                 imageUrl,
// //                 width: 44.w,
// //                 height: 44.w,
// //                 fit: BoxFit.cover,
// //                 errorBuilder: (_, __, ___) => _imgPlaceholder(Icons.inventory_2_rounded, theme.textMuted),
// //               )
// //                   : _imgPlaceholder(Icons.inventory_2_rounded, theme.textMuted),
// //             ),
// //             SizedBox(width: 12.w),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     name,
// //                     maxLines: 1,
// //                     overflow: TextOverflow.ellipsis,
// //                     style: TextStyle(
// //                       fontSize: 13.sp,
// //                       fontWeight: FontWeight.w600,
// //                       color: theme.textMain,
// //                     ),
// //                   ),
// //                   SizedBox(height: 4.h),
// //                   if (category.isNotEmpty)
// //                     Text(
// //                       category.toUpperCase(),
// //                       style: TextStyle(
// //                         fontSize: 8.sp,
// //                         fontWeight: FontWeight.w800,
// //                         color: theme.textMuted,
// //                         letterSpacing: 1,
// //                       ),
// //                     ),
// //                   SizedBox(height: 4.h),
// //                   Row(
// //                     children: [
// //                       if (price != null)
// //                         Text(
// //                           '₹${price.toString()}',
// //                           style: TextStyle(
// //                             fontSize: 12.sp,
// //                             fontWeight: FontWeight.w700,
// //                             color: const Color(0xFF059669),
// //                           ),
// //                         ),
// //                       if (price != null && details.isNotEmpty)
// //                         Text('  •  ', style: TextStyle(fontSize: 9.sp, color: theme.textSecondary)),
// //                       if (details.isNotEmpty)
// //                         Expanded(
// //                           child: Text(
// //                             details,
// //                             maxLines: 1,
// //                             overflow: TextOverflow.ellipsis,
// //                             style: TextStyle(fontSize: 10.sp, color: theme.textSecondary),
// //                           ),
// //                         ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             SizedBox(width: 6.w),
// //             Icon(Icons.arrow_forward_ios_rounded, size: 11.sp, color: theme.textSecondary),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // Widget _imgPlaceholder(IconData icon, Color color) {
// //   return Container(
// //     width: 44.w,
// //     height: 44.w,
// //     decoration: BoxDecoration(
// //       color: color.withOpacity(0.08),
// //       borderRadius: BorderRadius.circular(10.r),
// //     ),
// //     child: Icon(icon, size: 20, color: color.withOpacity(0.4)),
// //   );
// // }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// import 'dart:async';
// import 'dart:math';
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/core/widgets/app_side_drawer.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/all_events_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/location_filter_sheet.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/why_exhibit_detail_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/news_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_bookmark_buttoon.dart';
// import 'package:riverpod_sm_practise/features/search_bar/search_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/CompanyDetailScreen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/product_detail_screen.dart';
//
// // =============================================================================
// // THEME - Rich Cream / Warm Ivory Palette
// // =============================================================================
// class _AppTheme {
//   final bool isDark;
//   const _AppTheme(this.isDark);
//
//   // Backgrounds
//   Color get bg => isDark ? const Color(0xFF0F0D0B) : const Color(0xFFFBF7F0);
//   Color get surface => isDark ? const Color(0xFF1A1714) : const Color(0xFFFFFDF8);
//   Color get surfaceWarm => isDark ? const Color(0xFF252019) : const Color(0xFFF5EDD8);
//   Color get cardBg => isDark ? const Color(0xFF1E1A16) : const Color(0xFFFFFDF8);
//   Color get cardWarm => isDark ? const Color(0xFF252019) : const Color(0xFFFAF3E4);
//
//   // Brand
//   Color get primary => const Color(0xFF1A3A2A);
//   Color get primaryLight => const Color(0xFF2E5E45);
//   Color get accent => const Color(0xFFD4622A);          // terracotta
//   Color get accentSoft => const Color(0xFFE8944A);       // warm amber
//   Color get accentGold => const Color(0xFFC4973A);       // antique gold
//   Color get cream => const Color(0xFFF5E6C8);
//   Color get creamDeep => const Color(0xFFEDD8A8);
//
//   // Text
//   Color get textMain => isDark ? const Color(0xFFF2EDE4) : const Color(0xFF1A1410);
//   Color get textSecondary => isDark ? const Color(0xFFAA9E8E) : const Color(0xFF6B5D4E);
//   Color get textMuted => isDark ? const Color(0xFF7A6E60) : const Color(0xFF9C8E7E);
//
//   // Structural
//   Color get border => isDark ? const Color(0xFF2E2820) : const Color(0xFFE8D8C0);
//   Color get divider => isDark ? const Color(0xFF2E2820) : const Color(0xFFEEE0C6);
//   Color get glass => isDark ? const Color(0xFF1A1714).withOpacity(0.92) : const Color(0xFFFFFDF8).withOpacity(0.92);
//   Color get shadow => isDark ? Colors.black.withOpacity(0.6) : const Color(0xFF7A5C3A).withOpacity(0.12);
//   Color get shimmerBase => isDark ? const Color(0xFF252019) : const Color(0xFFEEE0C6);
//   Color get shimmerHighlight => isDark ? const Color(0xFF352C24) : const Color(0xFFFAF0DC);
//
//   // Counter row
//   Color get counterBg => isDark ? const Color(0xFF1E1A16) : const Color(0xFFF0E8D4);
// }
//
// // =============================================================================
// // MAIN SCREEN
// // =============================================================================
// class ExploreScreen extends ConsumerStatefulWidget {
//   const ExploreScreen({super.key});
//
//   @override
//   ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
// }
//
// class _ExploreScreenState extends ConsumerState<ExploreScreen>
//     with TickerProviderStateMixin, WidgetsBindingObserver {
//   int _selectedIndex = 0;
//   late AnimationController _shimmerController;
//   late AnimationController _entranceController;
//   late AnimationController _counterController;
//   bool _keyboardWasOpen = false;
//   final FocusScopeNode _focusScopeNode = FocusScopeNode();
//   final ScrollController _scrollController = ScrollController();
//   bool _isScrolled = false;
//
//   @override
//   void didChangeMetrics() {
//     super.didChangeMetrics();
//     final bottomInset =
//         WidgetsBinding.instance.platformDispatcher.views.first.viewInsets.bottom;
//     final isKeyboardOpen = bottomInset > 0.0;
//     if (!isKeyboardOpen && _keyboardWasOpen) {
//       Future.delayed(
//           const Duration(milliseconds: 100), () => _hardDismissKeyboard());
//     }
//     _keyboardWasOpen = isKeyboardOpen;
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     _scrollController.addListener(() {
//       if (_scrollController.offset > 20 && !_isScrolled) {
//         setState(() => _isScrolled = true);
//       } else if (_scrollController.offset <= 20 && _isScrolled) {
//         setState(() => _isScrolled = false);
//       }
//     });
//     Future.microtask(() => ref.read(newsProvider.notifier).fetchNews());
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//     ));
//     _shimmerController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     )..repeat();
//     _counterController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 2000),
//     )..repeat(reverse: true);
//     _entranceController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1600),
//     );
//     Future.microtask(
//             () => ref.read(exhibitionProvider.notifier).fetchExhibitions());
//     Future.delayed(const Duration(milliseconds: 300), () {
//       if (mounted) _entranceController.forward();
//     });
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _shimmerController.dispose();
//     _entranceController.dispose();
//     _counterController.dispose();
//     _focusScopeNode.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _hardDismissKeyboard() {
//     FocusManager.instance.primaryFocus?.unfocus();
//     FocusScope.of(context).unfocus();
//     _focusScopeNode.requestFocus();
//     _focusScopeNode.unfocus();
//   }
//
//   void _dismissKeyboard() {
//     FocusScope.of(context).unfocus();
//     FocusManager.instance.primaryFocus?.unfocus();
//   }
//
//   PageRouteBuilder _route(Widget page) => PageRouteBuilder(
//     pageBuilder: (_, a, __) => page,
//     transitionsBuilder: (_, a, __, child) => FadeTransition(
//       opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
//       child: child,
//     ),
//     transitionDuration: const Duration(milliseconds: 280),
//   );
//
//   void _navigateToDetail(Exhibition e) {
//     Navigator.push(
//         context,
//         _route(ExhibitionDetailScreen(
//           exhibitionId: e.id.toString(),
//           event: e,
//         )));
//   }
//
//   void _navigateToAll(String title, List<Exhibition> events) {
//     _dismissKeyboard();
//     Navigator.push(
//         context, _route(AllEventsScreen(title: title, events: events)));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final brightness = MediaQuery.of(context).platformBrightness;
//     final isDark = brightness == Brightness.dark;
//     final theme = _AppTheme(isDark);
//     final state = ref.watch(exhibitionProvider);
//     final vm = ref.read(exhibitionProvider.notifier);
//
//     return Scaffold(
//       backgroundColor: theme.bg,
//       extendBody: true,
//       extendBodyBehindAppBar: true,
//       appBar: _WarmAppBar(isScrolled: _isScrolled, theme: theme),
//       drawer: const AppSideDrawer(),
//       body: state.isLoading
//           ? _ShimmerLoader(theme: theme, controller: _shimmerController)
//           : RefreshIndicator(
//         color: theme.accent,
//         backgroundColor: theme.surface,
//         displacement: 20,
//         onRefresh: () => vm.fetchExhibitions(),
//         child: GestureDetector(
//           onTap: _dismissKeyboard,
//           behavior: HitTestBehavior.translucent,
//           child: CustomScrollView(
//             controller: _scrollController,
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               SliverToBoxAdapter(child: SizedBox(height: 90.h)),
//
//               // Location + Search
//               SliverToBoxAdapter(
//                 child: _EntranceAnim(
//                   controller: _entranceController,
//                   delay: 0.0,
//                   child: _LocationSearchHeader(theme: theme),
//                 ),
//               ),
//
//               // COUNTER ROW
//               SliverToBoxAdapter(
//                 child: _EntranceAnim(
//                   controller: _entranceController,
//                   delay: 0.06,
//                   child: _CounterRow(
//                     theme: theme,
//                     controller: _counterController,
//                     totalEvents: vm.upcomingEvents.length +
//                         vm.ongoingEvents.length,
//                     citiesCount: 48,
//                     exhibitorsCount: 1240,
//                     attendeesCount: 86500,
//                   ),
//                 ),
//               ),
//
//               // ELEGANT BANNER - 5 events max
//               if (vm.upcomingEvents.isNotEmpty)
//                 SliverToBoxAdapter(
//                   child: _EntranceAnim(
//                     controller: _entranceController,
//                     delay: 0.12,
//                     child: _ElegantBanner(
//                       events: vm.upcomingEvents.take(5).toList(),
//                       theme: theme,
//                     ),
//                   ),
//                 ),
//
//               // VIDEO BANNER
//               SliverToBoxAdapter(
//                 child: _EntranceAnim(
//                   controller: _entranceController,
//                   delay: 0.20,
//                   child: _VideoBannerSection(theme: theme),
//                 ),
//               ),
//
//               // TRENDING
//               if (vm.ongoingEvents.isNotEmpty)
//                 SliverToBoxAdapter(
//                   child: _EntranceAnim(
//                     controller: _entranceController,
//                     delay: 0.30,
//                     child: _TrendingSection(
//                       title: 'Trending Now',
//                       events: vm.ongoingEvents,
//                       theme: theme,
//                       onEventTap: _navigateToDetail,
//                       onViewAll: () => _navigateToAll(
//                           'Ongoing Events', vm.ongoingEvents),
//                     ),
//                   ),
//                 ),
//
//               // PROMO BANNER
//               SliverToBoxAdapter(
//                 child: _EntranceAnim(
//                   controller: _entranceController,
//                   delay: 0.38,
//                   child: _PromoBanner(theme: theme),
//                 ),
//               ),
//
//               // IN THE SPOTLIGHT
//               if (vm.upcomingEvents.isNotEmpty)
//                 SliverToBoxAdapter(
//                   child: _EntranceAnim(
//                     controller: _entranceController,
//                     delay: 0.46,
//                     child: _SpotlightSection(
//                       events: vm.upcomingEvents,
//                       theme: theme,
//                       onEventTap: _navigateToDetail,
//                     ),
//                   ),
//                 ),
//
//               // OFFERS
//               SliverToBoxAdapter(
//                 child: _EntranceAnim(
//                   controller: _entranceController,
//                   delay: 0.54,
//                   child: _OffersSection(theme: theme),
//                 ),
//               ),
//
//               // NEWS WITH IMAGES
//               SliverToBoxAdapter(
//                 child: _EntranceAnim(
//                   controller: _entranceController,
//                   delay: 0.62,
//                   child: _NewsWithImagesSection(theme: theme),
//                 ),
//               ),
//
//               // WHY EXHIBIT
//               SliverToBoxAdapter(
//                 child: _EntranceAnim(
//                   controller: _entranceController,
//                   delay: 0.72,
//                   child: _WhyExhibitCard(theme: theme),
//                 ),
//               ),
//
//               SliverToBoxAdapter(child: SizedBox(height: 120.h)),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: _WarmBottomNav(
//         selectedIndex: _selectedIndex,
//         theme: theme,
//         onTap: (i) {
//           _hardDismissKeyboard();
//           if (i == 2) {
//             showModalBottomSheet(
//               context: context,
//               isScrollControlled: true,
//               backgroundColor: Colors.transparent,
//               builder: (_) => const LocationFilterSheet(),
//             ).then((_) => _hardDismissKeyboard());
//             return;
//           }
//           setState(() => _selectedIndex = i);
//         },
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // ENTRANCE ANIMATION
// // =============================================================================
// class _EntranceAnim extends StatelessWidget {
//   final AnimationController controller;
//   final double delay;
//   final Widget child;
//   const _EntranceAnim(
//       {required this.controller, required this.delay, required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     final start = delay.clamp(0.0, 0.85);
//     final end = (delay + 0.18).clamp(0.0, 1.0);
//     final slide = Tween<double>(begin: 40, end: 0).animate(
//       CurvedAnimation(
//           parent: controller,
//           curve: Interval(start, end, curve: Curves.easeOutCubic)),
//     );
//     final opacity = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(
//           parent: controller, curve: Interval(start, end, curve: Curves.easeOut)),
//     );
//     return AnimatedBuilder(
//       animation: controller,
//       builder: (_, __) => Opacity(
//         opacity: opacity.value,
//         child: Transform.translate(offset: Offset(0, slide.value), child: child),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // WARM APP BAR - Redesigned with gold accent line + logo treatment
// // =============================================================================
// class _WarmAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final bool isScrolled;
//   final _AppTheme theme;
//   const _WarmAppBar({required this.isScrolled, required this.theme});
//
//   @override
//   Size get preferredSize => Size.fromHeight(68.h);
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       decoration: BoxDecoration(
//         color: isScrolled ? theme.glass : Colors.transparent,
//         border: isScrolled
//             ? Border(
//             bottom: BorderSide(color: theme.creamDeep.withOpacity(0.6), width: 1))
//             : null,
//         boxShadow: isScrolled
//             ? [BoxShadow(color: theme.shadow, blurRadius: 20, offset: const Offset(0, 4))]
//             : null,
//       ),
//       child: ClipRRect(
//         child: BackdropFilter(
//           filter: isScrolled
//               ? ImageFilter.blur(sigmaX: 20, sigmaY: 20)
//               : ImageFilter.blur(sigmaX: 0, sigmaY: 0),
//           child: SafeArea(
//             bottom: false,
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
//               child: Row(
//                 children: [
//                   // Hamburger with warm border
//                   Builder(
//                     builder: (ctx) => GestureDetector(
//                       onTap: () => Scaffold.of(ctx).openDrawer(),
//                       child: Container(
//                         width: 40.w,
//                         height: 40.w,
//                         decoration: BoxDecoration(
//                           color: isScrolled
//                               ? theme.cardWarm
//                               : theme.cardWarm.withOpacity(0.85),
//                           borderRadius: BorderRadius.circular(12.r),
//                           border: Border.all(color: theme.border, width: 1),
//                           boxShadow: [
//                             BoxShadow(
//                                 color: theme.shadow,
//                                 blurRadius: 8,
//                                 offset: const Offset(0, 2))
//                           ],
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             _menuLine(theme, 18),
//                             SizedBox(height: 4.h),
//                             _menuLine(theme, 13),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 14.w),
//
//                   // Logo / title
//                   Expanded(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Text(
//                               'ONE',
//                               style: TextStyle(
//                                 fontSize: 18.sp,
//                                 fontWeight: FontWeight.w900,
//                                 color: theme.primary,
//                                 letterSpacing: 1,
//                                 height: 1,
//                               ),
//                             ),
//                             Text(
//                               'XHIB',
//                               style: TextStyle(
//                                 fontSize: 18.sp,
//                                 fontWeight: FontWeight.w300,
//                                 color: theme.accent,
//                                 letterSpacing: 1,
//                                 height: 1,
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 3.h),
//                         Container(
//                           height: 2.h,
//                           width: 50.w,
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: [theme.accentGold, theme.accent],
//                             ),
//                             borderRadius: BorderRadius.circular(1.r),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // Notification bell
//                   GestureDetector(
//                     onTap: () {},
//                     child: Container(
//                       width: 40.w,
//                       height: 40.w,
//                       decoration: BoxDecoration(
//                         color: isScrolled
//                             ? theme.cardWarm
//                             : theme.cardWarm.withOpacity(0.85),
//                         borderRadius: BorderRadius.circular(12.r),
//                         border: Border.all(color: theme.border, width: 1),
//                         boxShadow: [
//                           BoxShadow(
//                               color: theme.shadow,
//                               blurRadius: 8,
//                               offset: const Offset(0, 2))
//                         ],
//                       ),
//                       child: Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           Icon(Icons.notifications_none_rounded,
//                               size: 20, color: theme.textMain),
//                           Positioned(
//                             top: 9.h,
//                             right: 9.w,
//                             child: Container(
//                               width: 7.w,
//                               height: 7.w,
//                               decoration: BoxDecoration(
//                                 color: theme.accent,
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                     color: theme.cardWarm, width: 1.2),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _menuLine(_AppTheme theme, double width) => Container(
//     height: 2.h,
//     width: width.w,
//     decoration: BoxDecoration(
//       color: theme.textMain,
//       borderRadius: BorderRadius.circular(1.r),
//     ),
//   );
// }
//
// // =============================================================================
// // LOCATION + SEARCH HEADER
// // =============================================================================
// class _LocationSearchHeader extends ConsumerStatefulWidget {
//   final _AppTheme theme;
//   const _LocationSearchHeader({required this.theme});
//
//   @override
//   ConsumerState<_LocationSearchHeader> createState() =>
//       _LocationSearchHeaderState();
// }
//
// class _LocationSearchHeaderState
//     extends ConsumerState<_LocationSearchHeader> {
//   final TextEditingController _controller = TextEditingController();
//   final FocusNode _focusNode = FocusNode();
//   final LayerLink _layerLink = LayerLink();
//   Timer? _debounce;
//   OverlayEntry? _overlayEntry;
//
//   @override
//   void initState() {
//     super.initState();
//     _focusNode.addListener(() {
//       if (!_focusNode.hasFocus && _controller.text.trim().isEmpty) {
//         _removeOverlay();
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _removeOverlay();
//     _debounce?.cancel();
//     _controller.dispose();
//     _focusNode.dispose();
//     super.dispose();
//   }
//
//   void _showOverlay() {
//     _removeOverlay();
//     final overlay = Overlay.of(context);
//     _overlayEntry = OverlayEntry(
//       builder: (_) => _SearchOverlay(
//         link: _layerLink,
//         ref: ref,
//         theme: widget.theme,
//         onTap: _onResultTap,
//         onClose: _removeOverlay,
//       ),
//     );
//     overlay.insert(_overlayEntry!);
//   }
//
//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }
//
//   void _onSearchChanged(String value) {
//     _debounce?.cancel();
//     if (value.trim().isEmpty) {
//       ref.read(searchProvider.notifier).clear();
//       _removeOverlay();
//       return;
//     }
//     _debounce = Timer(const Duration(milliseconds: 400), () {
//       ref.read(searchProvider.notifier).search(value.trim());
//       _showOverlay();
//     });
//   }
//
//   void _clearSearch() {
//     _controller.clear();
//     _debounce?.cancel();
//     ref.read(searchProvider.notifier).clear();
//     _removeOverlay();
//     FocusManager.instance.primaryFocus?.unfocus();
//   }
//
//   void _onResultTap(String type, Map<String, dynamic> item) {
//     _removeOverlay();
//     _controller.clear();
//     _debounce?.cancel();
//     ref.read(searchProvider.notifier).clear();
//     FocusManager.instance.primaryFocus?.unfocus();
//     Future.delayed(const Duration(milliseconds: 50), () {
//       if (!mounted) return;
//       switch (type) {
//         case 'exhibition':
//           final exhibition = Exhibition(
//             id: item['_id'] ?? '',
//             exhibitionName: item['exhibition_name'] ?? '',
//             addedBy: item['addedBy'] ?? '',
//             exhibitionAddress: item['exhibition_address'] ?? '',
//             category: item['category'] ?? '',
//             venue: item['venue'] ?? '',
//             startingDate: item['starting_date'] != null
//                 ? DateTime.tryParse(item['starting_date']) ?? DateTime.now()
//                 : DateTime.now(),
//             endingDate: item['ending_date'] != null
//                 ? DateTime.tryParse(item['ending_date']) ?? DateTime.now()
//                 : DateTime.now(),
//             createdBy: item['createdby'] ?? '',
//             aboutExhibition: item['about_exhibition'] ?? '',
//             exhibitionUrl: item['exhibtion_url'],
//             layoutUrl: item['layout_url'],
//             speakers: item['speakers'],
//             session: item['session'],
//             sponsor: item['sponsor'],
//             privacyPolicy: item['privacy_policy'],
//             partners: item['partners'],
//             termsOfService: item['terms_of_service'],
//             support: item['Support'],
//             email: item['email'],
//             createdAt: item['createdAt'] != null
//                 ? DateTime.tryParse(item['createdAt']) ?? DateTime.now()
//                 : DateTime.now(),
//             updatedAt: item['updatedAt'] != null
//                 ? DateTime.tryParse(item['updatedAt']) ?? DateTime.now()
//                 : DateTime.now(),
//             v: item['__v'] ?? 0,
//           );
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => ExhibitionDetailScreen(
//                   exhibitionId: exhibition.id, event: exhibition),
//             ),
//           );
//           break;
//         case 'company':
//           final companyId = item['_id'] ?? '';
//           if (companyId.isNotEmpty) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (_) => CompanyDetailScreen(companyId: companyId)),
//             );
//           }
//           break;
//         case 'product':
//           final productId = item['_id'] ?? '';
//           if (productId.isNotEmpty) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (_) => ProductDetailScreen(productId: productId)),
//             );
//           }
//           break;
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final searchState = ref.watch(searchProvider);
//     if (searchState.isVisible &&
//         _controller.text.trim().isNotEmpty &&
//         _overlayEntry == null) {
//       WidgetsBinding.instance
//           .addPostFrameCallback((_) => _showOverlay());
//     }
//     if (!searchState.isVisible && _overlayEntry != null) {
//       WidgetsBinding.instance
//           .addPostFrameCallback((_) => _removeOverlay());
//     }
//
//     return Padding(
//       padding: EdgeInsets.fromLTRB(22.w, 14.h, 22.w, 0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Greeting + location
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Good morning 👋',
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: widget.theme.textSecondary,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     SizedBox(height: 2.h),
//                     Text(
//                       'Discover Exhibitions',
//                       style: TextStyle(
//                         fontSize: 22.sp,
//                         fontWeight: FontWeight.w800,
//                         color: widget.theme.textMain,
//                         height: 1.1,
//                         letterSpacing: -0.5,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () => showModalBottomSheet(
//                   context: context,
//                   isScrollControlled: true,
//                   backgroundColor: Colors.transparent,
//                   builder: (_) => const LocationFilterSheet(),
//                 ),
//                 child: Container(
//                   padding:
//                   EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
//                   decoration: BoxDecoration(
//                     color: widget.theme.cardWarm,
//                     borderRadius: BorderRadius.circular(12.r),
//                     border: Border.all(
//                         color: widget.theme.accentGold.withOpacity(0.4),
//                         width: 1),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(Icons.location_on_rounded,
//                           size: 13, color: widget.theme.accent),
//                       SizedBox(width: 4.w),
//                       Text(
//                         'Ludhiana',
//                         style: TextStyle(
//                           fontSize: 11.sp,
//                           fontWeight: FontWeight.w700,
//                           color: widget.theme.textMain,
//                         ),
//                       ),
//                       SizedBox(width: 3.w),
//                       Icon(Icons.keyboard_arrow_down_rounded,
//                           size: 13, color: widget.theme.textSecondary),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 16.h),
//
//           // Search bar
//           CompositedTransformTarget(
//             link: _layerLink,
//             child: Container(
//               height: 50.h,
//               decoration: BoxDecoration(
//                 color: widget.theme.surface,
//                 borderRadius: BorderRadius.circular(16.r),
//                 border: Border.all(color: widget.theme.border, width: 1.2),
//                 boxShadow: [
//                   BoxShadow(
//                     color: widget.theme.shadow,
//                     blurRadius: 20,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   SizedBox(width: 16.w),
//                   searchState.isLoading
//                       ? SizedBox(
//                     width: 18,
//                     height: 18,
//                     child: CircularProgressIndicator(
//                         strokeWidth: 2, color: widget.theme.accent),
//                   )
//                       : Icon(Icons.search_rounded,
//                       size: 20, color: widget.theme.accentGold),
//                   SizedBox(width: 12.w),
//                   Expanded(
//                     child: TextField(
//                       controller: _controller,
//                       focusNode: _focusNode,
//                       textInputAction: TextInputAction.search,
//                       onChanged: _onSearchChanged,
//                       style: TextStyle(
//                           fontSize: 14.sp, color: widget.theme.textMain),
//                       decoration: InputDecoration(
//                         hintText: 'Search exhibitions, companies...',
//                         hintStyle: TextStyle(
//                             fontSize: 14.sp, color: widget.theme.textMuted),
//                         border: InputBorder.none,
//                         isDense: true,
//                         contentPadding: EdgeInsets.zero,
//                       ),
//                     ),
//                   ),
//                   if (_controller.text.isNotEmpty)
//                     GestureDetector(
//                       onTap: _clearSearch,
//                       child: Padding(
//                         padding: EdgeInsets.only(right: 14.w),
//                         child: Icon(Icons.close_rounded,
//                             size: 18, color: widget.theme.textMuted),
//                       ),
//                     )
//                   else
//                     Container(
//                       margin: EdgeInsets.only(right: 10.w),
//                       padding: EdgeInsets.symmetric(
//                           horizontal: 10.w, vertical: 5.h),
//                       decoration: BoxDecoration(
//                         color: widget.theme.accent.withOpacity(0.08),
//                         borderRadius: BorderRadius.circular(8.r),
//                         border: Border.all(
//                             color: widget.theme.accent.withOpacity(0.2),
//                             width: 0.8),
//                       ),
//                       child: Text(
//                         '⌘ K',
//                         style: TextStyle(
//                           fontSize: 10.sp,
//                           color: widget.theme.accent,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // COUNTER ROW - Animated stats with pulsing icons
// // =============================================================================
// class _CounterRow extends StatefulWidget {
//   final _AppTheme theme;
//   final AnimationController controller;
//   final int totalEvents;
//   final int citiesCount;
//   final int exhibitorsCount;
//   final int attendeesCount;
//
//   const _CounterRow({
//     required this.theme,
//     required this.controller,
//     required this.totalEvents,
//     required this.citiesCount,
//     required this.exhibitorsCount,
//     required this.attendeesCount,
//   });
//
//   @override
//   State<_CounterRow> createState() => _CounterRowState();
// }
//
// class _CounterRowState extends State<_CounterRow>
//     with TickerProviderStateMixin {
//   late List<AnimationController> _pulseControllers;
//
//   @override
//   void initState() {
//     super.initState();
//     _pulseControllers = List.generate(
//       4,
//           (i) => AnimationController(
//         vsync: this,
//         duration: Duration(milliseconds: 1200 + i * 200),
//       )..repeat(reverse: true),
//     );
//     // Stagger the starts
//     for (int i = 1; i < 4; i++) {
//       Future.delayed(Duration(milliseconds: i * 150), () {
//         if (mounted) _pulseControllers[i].repeat(reverse: true);
//       });
//     }
//   }
//
//   @override
//   void dispose() {
//     for (final c in _pulseControllers) {
//       c.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final items = [
//       _CounterItem(
//         icon: Icons.event_available_rounded,
//         value: '${widget.totalEvents}+',
//         label: 'Events',
//         color: widget.theme.accent,
//         bgColor: widget.theme.accent.withOpacity(0.1),
//       ),
//       _CounterItem(
//         icon: Icons.location_city_rounded,
//         value: '${widget.citiesCount}+',
//         label: 'Cities',
//         color: widget.theme.primary,
//         bgColor: widget.theme.primary.withOpacity(0.1),
//       ),
//       _CounterItem(
//         icon: Icons.storefront_rounded,
//         value: '${(widget.exhibitorsCount / 1000).toStringAsFixed(1)}K',
//         label: 'Exhibitors',
//         color: widget.theme.accentGold,
//         bgColor: widget.theme.accentGold.withOpacity(0.1),
//       ),
//       _CounterItem(
//         icon: Icons.people_alt_rounded,
//         value:
//         '${(widget.attendeesCount / 1000).toStringAsFixed(0)}K+',
//         label: 'Visitors',
//         color: const Color(0xFF6B9E8A),
//         bgColor: const Color(0xFF6B9E8A).withOpacity(0.1),
//       ),
//     ];
//
//     return Padding(
//       padding: EdgeInsets.fromLTRB(22.w, 20.h, 22.w, 0),
//       child: Container(
//         padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
//         decoration: BoxDecoration(
//           color: widget.theme.counterBg,
//           borderRadius: BorderRadius.circular(18.r),
//           border: Border.all(color: widget.theme.border, width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: widget.theme.shadow,
//               blurRadius: 16,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: List.generate(items.length, (i) {
//             return _AnimatedCounterTile(
//               item: items[i],
//               theme: widget.theme,
//               controller: _pulseControllers[i],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
//
// class _CounterItem {
//   final IconData icon;
//   final String value;
//   final String label;
//   final Color color;
//   final Color bgColor;
//   const _CounterItem({
//     required this.icon,
//     required this.value,
//     required this.label,
//     required this.color,
//     required this.bgColor,
//   });
// }
//
// class _AnimatedCounterTile extends StatelessWidget {
//   final _CounterItem item;
//   final _AppTheme theme;
//   final AnimationController controller;
//   const _AnimatedCounterTile(
//       {required this.item, required this.theme, required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: controller,
//       builder: (_, __) {
//         final scale = 1.0 + 0.06 * controller.value;
//         final opacity = 0.7 + 0.3 * controller.value;
//         return Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Icon with animated glow ring
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 // Outer glow ring
//                 Container(
//                   width: 40.w,
//                   height: 40.w,
//                   decoration: BoxDecoration(
//                     color: item.color.withOpacity(0.06 * controller.value),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//                 // Icon container
//                 Transform.scale(
//                   scale: scale,
//                   child: Container(
//                     width: 32.w,
//                     height: 32.w,
//                     decoration: BoxDecoration(
//                       color: item.bgColor,
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color:
//                         item.color.withOpacity(0.2 + 0.2 * controller.value),
//                         width: 1.2,
//                       ),
//                     ),
//                     child: Icon(item.icon, size: 15, color: item.color),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 6.h),
//             Text(
//               item.value,
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w800,
//                 color: item.color,
//                 height: 1,
//               ),
//             ),
//             SizedBox(height: 2.h),
//             Text(
//               item.label,
//               style: TextStyle(
//                 fontSize: 9.sp,
//                 fontWeight: FontWeight.w600,
//                 color: theme.textSecondary,
//                 letterSpacing: 0.3,
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
//
// // =============================================================================
// // ELEGANT BANNER - Max 5 events, rich cream styling
// // =============================================================================
// class _ElegantBanner extends StatefulWidget {
//   final List<Exhibition> events; // already limited to 5 by caller
//   final _AppTheme theme;
//   const _ElegantBanner({required this.events, required this.theme});
//
//   @override
//   State<_ElegantBanner> createState() => _ElegantBannerState();
// }
//
// class _ElegantBannerState extends State<_ElegantBanner> {
//   int _currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(height: 22.h),
//         CarouselSlider.builder(
//           itemCount: widget.events.length,
//           options: CarouselOptions(
//             height: 168.h,
//             autoPlay: true,
//             autoPlayInterval: const Duration(seconds: 5),
//             autoPlayAnimationDuration: const Duration(milliseconds: 900),
//             autoPlayCurve: Curves.easeInOutCubic,
//             enlargeCenterPage: false,
//             viewportFraction: 0.92,
//             onPageChanged: (i, _) => setState(() => _currentIndex = i),
//           ),
//           itemBuilder: (_, index, __) {
//             final event = widget.events[index];
//             return _ElegantBannerCard(event: event, theme: widget.theme);
//           },
//         ),
//         SizedBox(height: 14.h),
//         // Pill dot indicators
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(widget.events.length, (i) {
//             final active = i == _currentIndex;
//             return AnimatedContainer(
//               duration: const Duration(milliseconds: 350),
//               curve: Curves.easeOutCubic,
//               margin: EdgeInsets.symmetric(horizontal: 3.w),
//               width: active ? 22.w : 6.w,
//               height: 6.h,
//               decoration: BoxDecoration(
//                 color: active ? widget.theme.accent : widget.theme.creamDeep,
//                 borderRadius: BorderRadius.circular(3.r),
//               ),
//             );
//           }),
//         ),
//       ],
//     );
//   }
// }
//
// class _ElegantBannerCard extends StatelessWidget {
//   final Exhibition event;
//   final _AppTheme theme;
//   const _ElegantBannerCard({required this.event, required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => ExhibitionDetailScreen(
//               exhibitionId: event.id.toString(),
//               event: event,
//             ),
//           ),
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 6.w),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20.r),
//           boxShadow: [
//             BoxShadow(
//               color: theme.shadow,
//               blurRadius: 16,
//               offset: const Offset(0, 8),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(20.r),
//           child: Stack(
//             children: [
//               // Image
//               Image.network(
//                 event.exhibitionUrl ?? '',
//                 height: 168.h,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) => Container(
//                   height: 168.h,
//                   color: theme.surfaceWarm,
//                   child: Center(
//                     child: Icon(Icons.image_outlined,
//                         color: theme.textMuted, size: 36),
//                   ),
//                 ),
//               ),
//               // Warm cream gradient overlay
//               Container(
//                 height: 168.h,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.transparent,
//                       const Color(0xFF1A1410).withOpacity(0.72),
//                     ],
//                     stops: const [0.4, 1.0],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//               ),
//               // Top-right: bookmark
//               Positioned(
//                 top: 12.h,
//                 right: 12.w,
//                 child: Container(
//                   width: 32.w,
//                   height: 32.w,
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.25),
//                     borderRadius: BorderRadius.circular(10.r),
//                   ),
//                   child: LargeBookmarkButton(exhibitionId: event.id ?? ''),
//                 ),
//               ),
//               // Bottom content
//               Positioned(
//                 left: 16.w,
//                 right: 60.w,
//                 bottom: 14.h,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: 8.w, vertical: 3.h),
//                       decoration: BoxDecoration(
//                         color: theme.accentGold,
//                         borderRadius: BorderRadius.circular(6.r),
//                       ),
//                       child: Text(
//                         'FEATURED',
//                         style: TextStyle(
//                           fontSize: 8.sp,
//                           fontWeight: FontWeight.w800,
//                           color: Colors.white,
//                           letterSpacing: 1.5,
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 6.h),
//                     Text(
//                       event.exhibitionName ?? '',
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.w700,
//                         color: Colors.white,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Row(
//                       children: [
//                         Icon(Icons.calendar_today_rounded,
//                             size: 11, color: theme.cream),
//                         SizedBox(width: 4.w),
//                         Text(
//                           event.startingDate
//                               ?.toString()
//                               .split(' ')
//                               .first ??
//                               '',
//                           style: TextStyle(
//                             color: Colors.white.withOpacity(0.8),
//                             fontSize: 11.sp,
//                             fontWeight: FontWeight.w500,
//                           ),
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
// // =============================================================================
// // VIDEO BANNER - Fixed with network image + functional play overlay
// // =============================================================================
// class _VideoBannerSection extends StatefulWidget {
//   final _AppTheme theme;
//   const _VideoBannerSection({required this.theme});
//
//   @override
//   State<_VideoBannerSection> createState() => _VideoBannerSectionState();
// }
//
// class _VideoBannerSectionState extends State<_VideoBannerSection>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _pulseCtrl;
//   bool _isPressed = false;
//
//   // Cycle through different banners for visual richness
//   final List<String> _bannerImages = [
//     'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=900&q=80',
//     'https://images.unsplash.com/photo-1475721027785-f74eccf877e2?w=900&q=80',
//   ];
//   int _imgIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _pulseCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1200),
//     )..repeat(reverse: true);
//   }
//
//   @override
//   void dispose() {
//     _pulseCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 18.h),
//       child: GestureDetector(
//         onTapDown: (_) => setState(() => _isPressed = true),
//         onTapUp: (_) => setState(() => _isPressed = false),
//         onTapCancel: () => setState(() => _isPressed = false),
//         child: AnimatedScale(
//           scale: _isPressed ? 0.97 : 1.0,
//           duration: const Duration(milliseconds: 150),
//           child: Container(
//             height: 176.h,
//             decoration: BoxDecoration(
//               color: widget.theme.surface,
//               borderRadius: BorderRadius.circular(22.r),
//               boxShadow: [
//                 BoxShadow(
//                   color: widget.theme.shadow,
//                   blurRadius: 24,
//                   offset: const Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(22.r),
//               child: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   // Background image (cached)
//                   Image.network(
//                     _bannerImages[_imgIndex],
//                     fit: BoxFit.cover,
//                     loadingBuilder: (_, child, progress) {
//                       if (progress == null) return child;
//                       return Container(
//                         color: widget.theme.surfaceWarm,
//                         child: Center(
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: widget.theme.accentGold,
//                           ),
//                         ),
//                       );
//                     },
//                     errorBuilder: (_, __, ___) => Container(
//                       color: widget.theme.surfaceWarm,
//                       child: Center(
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Icon(Icons.videocam_rounded,
//                                 size: 40, color: widget.theme.accentGold),
//                             SizedBox(height: 8.h),
//                             Text('Expo 2026 Live',
//                                 style: TextStyle(
//                                     color: widget.theme.textSecondary,
//                                     fontSize: 12.sp)),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   // Warm gradient
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           Colors.transparent,
//                           const Color(0xFF1A1410).withOpacity(0.68),
//                         ],
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                       ),
//                     ),
//                   ),
//
//                   // Animated play button
//                   Center(
//                     child: AnimatedBuilder(
//                       animation: _pulseCtrl,
//                       builder: (_, __) {
//                         return Stack(
//                           alignment: Alignment.center,
//                           children: [
//                             // Outer pulse ring
//                             Container(
//                               width: (68 + 14 * _pulseCtrl.value).w,
//                               height: (68 + 14 * _pulseCtrl.value).w,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: Colors.white.withOpacity(
//                                     0.06 * (1 - _pulseCtrl.value)),
//                                 border: Border.all(
//                                   color: Colors.white.withOpacity(
//                                       0.15 * (1 - _pulseCtrl.value)),
//                                   width: 1,
//                                 ),
//                               ),
//                             ),
//                             // Inner button
//                             Container(
//                               width: 54.w,
//                               height: 54.w,
//                               decoration: BoxDecoration(
//                                 color:
//                                 Colors.white.withOpacity(0.18 + 0.07 * _pulseCtrl.value),
//                                 shape: BoxShape.circle,
//                                 border:
//                                 Border.all(color: Colors.white.withOpacity(0.6), width: 1.5),
//                               ),
//                               child: const Icon(Icons.play_arrow_rounded,
//                                   size: 30, color: Colors.white),
//                             ),
//                           ],
//                         );
//                       },
//                     ),
//                   ),
//
//                   // Bottom info row
//                   Positioned(
//                     left: 14.w,
//                     right: 14.w,
//                     bottom: 14.h,
//                     child: Row(
//                       children: [
//                         // LIVE badge with blinking dot
//                         AnimatedBuilder(
//                           animation: _pulseCtrl,
//                           builder: (_, __) => Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 10.w, vertical: 5.h),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFD4290A),
//                               borderRadius: BorderRadius.circular(8.r),
//                             ),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Container(
//                                   width: 6.w,
//                                   height: 6.w,
//                                   decoration: BoxDecoration(
//                                     color: Colors.white.withOpacity(
//                                         0.5 + 0.5 * _pulseCtrl.value),
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                                 SizedBox(width: 5.w),
//                                 Text(
//                                   'LIVE',
//                                   style: TextStyle(
//                                     fontSize: 9.sp,
//                                     fontWeight: FontWeight.w800,
//                                     color: Colors.white,
//                                     letterSpacing: 1,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 10.w),
//                         Expanded(
//                           child: Text(
//                             'Expo 2026 Live Coverage',
//                             style: TextStyle(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                         Container(
//                           padding: EdgeInsets.symmetric(
//                               horizontal: 8.w, vertical: 4.h),
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.3),
//                             borderRadius: BorderRadius.circular(8.r),
//                           ),
//                           child: Row(
//                             children: [
//                               Icon(Icons.remove_red_eye_outlined,
//                                   size: 11, color: Colors.white70),
//                               SizedBox(width: 4.w),
//                               Text('12.4K',
//                                   style: TextStyle(
//                                       fontSize: 10.sp, color: Colors.white70)),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // TRENDING SECTION
// // =============================================================================
// class _TrendingSection extends StatelessWidget {
//   final String title;
//   final List<Exhibition> events;
//   final _AppTheme theme;
//   final void Function(Exhibition) onEventTap;
//   final VoidCallback onViewAll;
//
//   const _TrendingSection({
//     required this.title,
//     required this.events,
//     required this.theme,
//     required this.onEventTap,
//     required this.onViewAll,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _SectionHeader(
//           title: title,
//           theme: theme,
//           onViewAll: onViewAll,
//           showAccentBar: true,
//         ),
//         SizedBox(height: 16.h),
//         SizedBox(
//           height: 360.h,
//           child: ListView.separated(
//             padding: EdgeInsets.symmetric(horizontal: 22.w),
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: events.take(5).length,
//             separatorBuilder: (_, __) => SizedBox(width: 14.w),
//             itemBuilder: (_, i) => _TrendingCard(
//               event: events[i],
//               theme: theme,
//               onTap: () => onEventTap(events[i]),
//             ),
//           ),
//         ),
//         SizedBox(height: 8.h),
//       ],
//     );
//   }
// }
//
// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final _AppTheme theme;
//   final VoidCallback? onViewAll;
//   final bool showAccentBar;
//
//   const _SectionHeader({
//     required this.title,
//     required this.theme,
//     this.onViewAll,
//     this.showAccentBar = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 22.w),
//       child: Row(
//         children: [
//           if (showAccentBar) ...[
//             Container(
//               width: 4.w,
//               height: 20.h,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [theme.accent, theme.accentSoft],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//                 borderRadius: BorderRadius.circular(2.r),
//               ),
//             ),
//             SizedBox(width: 10.w),
//           ],
//           Text(
//             title.toUpperCase(),
//             style: TextStyle(
//               fontSize: 13.sp,
//               fontWeight: FontWeight.w800,
//               color: theme.textMain,
//               letterSpacing: 1.8,
//             ),
//           ),
//           const Spacer(),
//           if (onViewAll != null)
//             GestureDetector(
//               onTap: onViewAll,
//               child: Container(
//                 padding:
//                 EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
//                 decoration: BoxDecoration(
//                   color: theme.accent.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//                 child: Row(
//                   children: [
//                     Text(
//                       'View all',
//                       style: TextStyle(
//                         fontSize: 11.sp,
//                         fontWeight: FontWeight.w700,
//                         color: theme.accent,
//                       ),
//                     ),
//                     SizedBox(width: 3.w),
//                     Icon(Icons.arrow_forward_rounded,
//                         size: 12, color: theme.accent),
//                   ],
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
//
// class _TrendingCard extends StatefulWidget {
//   final Exhibition event;
//   final _AppTheme theme;
//   final VoidCallback onTap;
//   const _TrendingCard(
//       {required this.event, required this.theme, required this.onTap});
//
//   @override
//   State<_TrendingCard> createState() => _TrendingCardState();
// }
//
// class _TrendingCardState extends State<_TrendingCard>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//         vsync: this,
//         duration: const Duration(milliseconds: 120),
//         reverseDuration: const Duration(milliseconds: 200));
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
//     final event = widget.event;
//     final cardWidth = MediaQuery.of(context).size.width * 0.58;
//
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) {
//         _ctrl.reverse();
//         widget.onTap();
//       },
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) =>
//             Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           width: cardWidth,
//           decoration: BoxDecoration(
//             color: widget.theme.cardBg,
//             borderRadius: BorderRadius.circular(22.r),
//             border: Border.all(color: widget.theme.border, width: 1),
//             boxShadow: [
//               BoxShadow(
//                 color: widget.theme.shadow,
//                 blurRadius: 20,
//                 offset: const Offset(0, 10),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
//                 child: Stack(
//                   children: [
//                     Image.network(
//                       event.exhibitionUrl ?? '',
//                       height: 260.h,
//                       width: cardWidth,
//                       fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) => Container(
//                         height: 260.h,
//                         color: widget.theme.surfaceWarm,
//                         child: Center(
//                           child: Icon(Icons.image_outlined,
//                               color: widget.theme.textMuted, size: 40),
//                         ),
//                       ),
//                     ),
//                     Container(
//                       height: 260.h,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.42),
//                           ],
//                           stops: const [0.65, 1.0],
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       top: 12.h,
//                       right: 12.w,
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.25),
//                           shape: BoxShape.circle,
//                         ),
//                         child:
//                         LargeBookmarkButton(exhibitionId: event.id ?? ''),
//                       ),
//                     ),
//                     Positioned(
//                       bottom: 12.h,
//                       left: 12.w,
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                             horizontal: 10.w, vertical: 4.h),
//                         decoration: BoxDecoration(
//                           color: widget.theme.accent,
//                           borderRadius: BorderRadius.circular(8.r),
//                         ),
//                         child: Text(
//                           'TRENDING',
//                           style: TextStyle(
//                             fontSize: 9.sp,
//                             fontWeight: FontWeight.w800,
//                             color: Colors.white,
//                             letterSpacing: 1,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsets.all(14.w),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       event.exhibitionName ?? '',
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 15.sp,
//                         fontWeight: FontWeight.w700,
//                         color: widget.theme.textMain,
//                       ),
//                     ),
//                     SizedBox(height: 6.h),
//                     Row(
//                       children: [
//                         Icon(Icons.location_on_outlined,
//                             size: 12, color: widget.theme.textSecondary),
//                         SizedBox(width: 4.w),
//                         Expanded(
//                           child: Text(
//                             event.venue ?? '',
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                                 fontSize: 11.sp,
//                                 color: widget.theme.textSecondary),
//                           ),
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
// // =============================================================================
// // PROMO BANNER - Richer, warm gold gradient
// // =============================================================================
// class _PromoBanner extends StatelessWidget {
//   final _AppTheme theme;
//   const _PromoBanner({required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 10.h),
//       child: Container(
//         padding: EdgeInsets.all(22.w),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xFF1A3A2A), Color(0xFF2E5E45)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(22.r),
//           boxShadow: [
//             BoxShadow(
//               color: theme.primary.withOpacity(0.35),
//               blurRadius: 24,
//               offset: const Offset(0, 12),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
//                     decoration: BoxDecoration(
//                       color: theme.accentGold.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(6.r),
//                       border: Border.all(
//                           color: theme.accentGold.withOpacity(0.4), width: 1),
//                     ),
//                     child: Text(
//                       '🎟  EARLY BIRD',
//                       style: TextStyle(
//                         fontSize: 9.sp,
//                         fontWeight: FontWeight.w800,
//                         color: theme.accentGold,
//                         letterSpacing: 1.5,
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10.h),
//                   Text(
//                     'Get 30% Off on\nPremium Passes',
//                     style: TextStyle(
//                       fontSize: 20.sp,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.white,
//                       height: 1.3,
//                     ),
//                   ),
//                   SizedBox(height: 14.h),
//                   GestureDetector(
//                     child: Container(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: 18.w, vertical: 10.h),
//                       decoration: BoxDecoration(
//                         color: theme.accent,
//                         borderRadius: BorderRadius.circular(12.r),
//                         boxShadow: [
//                           BoxShadow(
//                             color: theme.accent.withOpacity(0.4),
//                             blurRadius: 12,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Text(
//                         'Book Now →',
//                         style: TextStyle(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(width: 10.w),
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 Container(
//                   width: 80.w,
//                   height: 80.w,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.06),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//                 Icon(Icons.local_offer_rounded,
//                     size: 48, color: Colors.white.withOpacity(0.18)),
//                 Text(
//                   '30%',
//                   style: TextStyle(
//                     fontSize: 20.sp,
//                     fontWeight: FontWeight.w900,
//                     color: theme.accentGold,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // SPOTLIGHT SECTION
// // =============================================================================
// class _SpotlightSection extends StatelessWidget {
//   final List<Exhibition> events;
//   final _AppTheme theme;
//   final void Function(Exhibition) onEventTap;
//
//   const _SpotlightSection(
//       {required this.events, required this.theme, required this.onEventTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _SectionHeader(title: 'In The Spotlight', theme: theme),
//         SizedBox(height: 16.h),
//         SizedBox(
//           height: 280.h,
//           child: ListView.separated(
//             padding: EdgeInsets.symmetric(horizontal: 22.w),
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: events.take(4).length,
//             separatorBuilder: (_, __) => SizedBox(width: 14.w),
//             itemBuilder: (_, i) => _SpotlightCard(
//               event: events[i],
//               theme: theme,
//               onTap: () => onEventTap(events[i]),
//             ),
//           ),
//         ),
//         SizedBox(height: 10.h),
//       ],
//     );
//   }
// }
//
// class _SpotlightCard extends StatefulWidget {
//   final Exhibition event;
//   final _AppTheme theme;
//   final VoidCallback onTap;
//   const _SpotlightCard(
//       {required this.event, required this.theme, required this.onTap});
//
//   @override
//   State<_SpotlightCard> createState() => _SpotlightCardState();
// }
//
// class _SpotlightCardState extends State<_SpotlightCard>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//         vsync: this,
//         duration: const Duration(milliseconds: 120),
//         reverseDuration: const Duration(milliseconds: 200));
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
//     final event = widget.event;
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) {
//         _ctrl.reverse();
//         widget.onTap();
//       },
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) =>
//             Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           width: 220.w,
//           decoration: BoxDecoration(
//             color: widget.theme.cardBg,
//             borderRadius: BorderRadius.circular(20.r),
//             border: Border.all(color: widget.theme.border, width: 1),
//             boxShadow: [
//               BoxShadow(
//                   color: widget.theme.shadow,
//                   blurRadius: 16,
//                   offset: const Offset(0, 8)),
//             ],
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(20.r),
//             child: Stack(
//               children: [
//                 Image.network(
//                   event.exhibitionUrl ?? '',
//                   height: 280.h,
//                   width: 220.w,
//                   fit: BoxFit.cover,
//                   errorBuilder: (_, __, ___) => Container(
//                     height: 280.h,
//                     color: widget.theme.surfaceWarm,
//                   ),
//                 ),
//                 Container(
//                   height: 280.h,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withOpacity(0.72),
//                       ],
//                       stops: const [0.4, 1.0],
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   top: 12.h,
//                   right: 12.w,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.3),
//                       shape: BoxShape.circle,
//                     ),
//                     child: LargeBookmarkButton(exhibitionId: event.id ?? ''),
//                   ),
//                 ),
//                 Positioned(
//                   left: 14.w,
//                   right: 14.w,
//                   bottom: 16.h,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         event.exhibitionName ?? '',
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                           height: 1.2,
//                         ),
//                       ),
//                       SizedBox(height: 8.h),
//                       Row(
//                         children: [
//                           Icon(Icons.location_on_outlined,
//                               size: 11, color: widget.theme.cream),
//                           SizedBox(width: 4.w),
//                           Expanded(
//                             child: Text(
//                               event.venue ?? '',
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                 fontSize: 11.sp,
//                                 color: Colors.white.withOpacity(0.8),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // OFFERS SECTION
// // =============================================================================
// class _OffersSection extends StatelessWidget {
//   final _AppTheme theme;
//   const _OffersSection({required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 12.h),
//       child: Container(
//         padding: EdgeInsets.all(18.w),
//         decoration: BoxDecoration(
//           color: theme.surface,
//           borderRadius: BorderRadius.circular(20.r),
//           border: Border.all(color: theme.border, width: 1),
//           boxShadow: [
//             BoxShadow(
//                 color: theme.shadow, blurRadius: 16, offset: const Offset(0, 6)),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 56.w,
//               height: 56.w,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [theme.accentGold, theme.accent],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(16.r),
//               ),
//               child: const Icon(Icons.card_giftcard_rounded,
//                   color: Colors.white, size: 28),
//             ),
//             SizedBox(width: 14.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Exclusive Offers',
//                     style: TextStyle(
//                       fontSize: 15.sp,
//                       fontWeight: FontWeight.w700,
//                       color: theme.textMain,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   Text(
//                     'Unlock benefits with partner exhibitions',
//                     style:
//                     TextStyle(fontSize: 12.sp, color: theme.textSecondary),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               padding:
//               EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
//               decoration: BoxDecoration(
//                 color: theme.accent.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12.r),
//                 border: Border.all(
//                     color: theme.accent.withOpacity(0.25), width: 1),
//               ),
//               child: Text(
//                 'Explore',
//                 style: TextStyle(
//                   fontSize: 12.sp,
//                   fontWeight: FontWeight.w700,
//                   color: theme.accent,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // NEWS WITH IMAGES
// // =============================================================================
// class _NewsWithImagesSection extends ConsumerWidget {
//   final _AppTheme theme;
//   const _NewsWithImagesSection({required this.theme});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final newsState = ref.watch(newsProvider);
//     if (newsState.newsList.isEmpty) return const SizedBox.shrink();
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 22.w),
//           child: Row(
//             children: [
//               Text(
//                 'LATEST NEWS',
//                 style: TextStyle(
//                   fontSize: 13.sp,
//                   fontWeight: FontWeight.w800,
//                   color: theme.textMain,
//                   letterSpacing: 1.8,
//                 ),
//               ),
//               const Spacer(),
//               GestureDetector(
//                 child: Text(
//                   'See all',
//                   style: TextStyle(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w600,
//                     color: theme.accent,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         SizedBox(height: 16.h),
//         SizedBox(
//           height: 210.h,
//           child: ListView.separated(
//             padding: EdgeInsets.symmetric(horizontal: 22.w),
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: newsState.newsList.take(5).length,
//             separatorBuilder: (_, __) => SizedBox(width: 12.w),
//             itemBuilder: (_, i) {
//               final news = newsState.newsList[i];
//               final newsImages = [
//                 'https://images.unsplash.com/photo-1504711434969-e33886168db5?w=400&q=80',
//                 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=400&q=80',
//                 'https://images.unsplash.com/photo-1475721027785-f74eccf877e2?w=400&q=80',
//               ];
//               return Container(
//                 width: 290.w,
//                 decoration: BoxDecoration(
//                   color: theme.cardBg,
//                   borderRadius: BorderRadius.circular(20.r),
//                   border: Border.all(color: theme.border, width: 1),
//                   boxShadow: [
//                     BoxShadow(
//                         color: theme.shadow,
//                         blurRadius: 12,
//                         offset: const Offset(0, 6)),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ClipRRect(
//                       borderRadius:
//                       BorderRadius.vertical(top: Radius.circular(20.r)),
//                       child: Image.network(
//                         newsImages[i % newsImages.length],
//                         height: 110.h,
//                         width: 290.w,
//                         fit: BoxFit.cover,
//                         loadingBuilder: (_, child, progress) {
//                           if (progress == null) return child;
//                           return Container(
//                             height: 110.h,
//                             color: theme.surfaceWarm,
//                             child: Center(
//                               child: CircularProgressIndicator(
//                                 strokeWidth: 2,
//                                 color: theme.accentGold,
//                               ),
//                             ),
//                           );
//                         },
//                         errorBuilder: (_, __, ___) => Container(
//                           height: 110.h,
//                           color: theme.surfaceWarm,
//                           child: Center(
//                             child: Icon(Icons.article_rounded,
//                                 color: theme.textMuted, size: 32),
//                           ),
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(14.w),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 8.w, vertical: 3.h),
//                             decoration: BoxDecoration(
//                               color: theme.accentGold.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(6.r),
//                               border: Border.all(
//                                   color: theme.accentGold.withOpacity(0.3),
//                                   width: 0.8),
//                             ),
//                             child: Text(
//                               'NEWS',
//                               style: TextStyle(
//                                 fontSize: 9.sp,
//                                 fontWeight: FontWeight.w800,
//                                 color: theme.accentGold,
//                                 letterSpacing: 1,
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 8.h),
//                           Text(
//                             news.title ?? 'News',
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w700,
//                               color: theme.textMain,
//                               height: 1.3,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//         SizedBox(height: 16.h),
//       ],
//     );
//   }
// }
//
// // =============================================================================
// // WHY EXHIBIT CARD
// // =============================================================================
// class _WhyExhibitCard extends StatelessWidget {
//   final _AppTheme theme;
//   const _WhyExhibitCard({required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 8.h),
//       child: Container(
//         padding: EdgeInsets.all(26.w),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               const Color(0xFF1A3A2A),
//               const Color(0xFF0F2318),
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(26.r),
//           boxShadow: [
//             BoxShadow(
//               color: theme.primary.withOpacity(0.3),
//               blurRadius: 28,
//               offset: const Offset(0, 14),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   padding:
//                   EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
//                   decoration: BoxDecoration(
//                     color: theme.accentGold.withOpacity(0.15),
//                     borderRadius: BorderRadius.circular(8.r),
//                     border: Border.all(
//                         color: theme.accentGold.withOpacity(0.4), width: 1),
//                   ),
//                   child: Text(
//                     'ABOUT ONEXHIB',
//                     style: TextStyle(
//                       fontSize: 9.sp,
//                       fontWeight: FontWeight.w800,
//                       color: theme.accentGold,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 14.h),
//             Text(
//               'Discover World-Class Exhibitions',
//               style: TextStyle(
//                 fontSize: 22.sp,
//                 fontWeight: FontWeight.w300,
//                 color: Colors.white,
//                 height: 1.25,
//                 letterSpacing: -0.3,
//               ),
//             ),
//             SizedBox(height: 12.h),
//             Text(
//               'Your centralized platform to discover, explore, and participate in exhibitions worldwide.',
//               style: TextStyle(
//                 fontSize: 13.sp,
//                 height: 1.65,
//                 color: Colors.white.withOpacity(0.65),
//               ),
//             ),
//             SizedBox(height: 22.h),
//             GestureDetector(
//               onTap: () => Navigator.push(
//                 context,
//                 PageRouteBuilder(
//                   pageBuilder: (_, a, __) => const WhyExhibitDetailScreen(),
//                   transitionsBuilder: (_, anim, __, child) => SlideTransition(
//                     position: Tween(
//                         begin: const Offset(1, 0), end: Offset.zero)
//                         .animate(CurvedAnimation(
//                         parent: anim, curve: Curves.easeOutCubic)),
//                     child: child,
//                   ),
//                   transitionDuration: const Duration(milliseconds: 350),
//                 ),
//               ),
//               child: Container(
//                 padding:
//                 EdgeInsets.symmetric(horizontal: 24.w, vertical: 13.h),
//                 decoration: BoxDecoration(
//                   color: theme.accent,
//                   borderRadius: BorderRadius.circular(14.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: theme.accent.withOpacity(0.45),
//                       blurRadius: 14,
//                       offset: const Offset(0, 6),
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   'LEARN MORE  →',
//                   style: TextStyle(
//                     fontSize: 11.sp,
//                     fontWeight: FontWeight.w800,
//                     color: Colors.white,
//                     letterSpacing: 1.5,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // WARM BOTTOM NAV - Redesigned with pill indicator + warm styling
// // =============================================================================
// class _WarmBottomNav extends StatelessWidget {
//   final int selectedIndex;
//   final _AppTheme theme;
//   final Function(int) onTap;
//
//   const _WarmBottomNav({
//     required this.selectedIndex,
//     required this.theme,
//     required this.onTap,
//   });
//
//   static const _items = [
//     _NavItem(
//         icon: Icons.explore_outlined,
//         active: Icons.explore_rounded,
//         label: 'Explore'),
//     _NavItem(
//         icon: Icons.calendar_today_outlined,
//         active: Icons.calendar_month_rounded,
//         label: 'Events'),
//     _NavItem(
//         icon: Icons.location_on_outlined,
//         active: Icons.location_on_rounded,
//         label: 'Nearby'),
//     _NavItem(
//         icon: Icons.bookmark_border_rounded,
//         active: Icons.bookmark_rounded,
//         label: 'Saved'),
//     _NavItem(
//         icon: Icons.person_outline_rounded,
//         active: Icons.person_rounded,
//         label: 'Profile'),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: theme.surface,
//         border: Border(top: BorderSide(color: theme.border, width: 1)),
//         boxShadow: [
//           BoxShadow(
//             color: theme.shadow,
//             blurRadius: 24,
//             offset: const Offset(0, -6),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         top: false,
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: List.generate(
//               _items.length,
//                   (i) => _WarmNavTile(
//                 item: _items[i],
//                 selected: selectedIndex == i,
//                 theme: theme,
//                 onTap: () => onTap(i),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _NavItem {
//   final IconData icon, active;
//   final String label;
//   const _NavItem(
//       {required this.icon, required this.active, required this.label});
// }
//
// class _WarmNavTile extends StatefulWidget {
//   final _NavItem item;
//   final bool selected;
//   final _AppTheme theme;
//   final VoidCallback onTap;
//
//   const _WarmNavTile({
//     required this.item,
//     required this.selected,
//     required this.theme,
//     required this.onTap,
//   });
//
//   @override
//   State<_WarmNavTile> createState() => _WarmNavTileState();
// }
//
// class _WarmNavTileState extends State<_WarmNavTile>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _bounceCtrl;
//   late Animation<double> _bounceAnim;
//
//   @override
//   void initState() {
//     super.initState();
//     _bounceCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//     _bounceAnim = Tween<double>(begin: 1.0, end: 1.2).animate(
//       CurvedAnimation(parent: _bounceCtrl, curve: Curves.elasticOut),
//     );
//   }
//
//   @override
//   void didUpdateWidget(_WarmNavTile oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (widget.selected && !oldWidget.selected) {
//       _bounceCtrl.forward(from: 0);
//     }
//   }
//
//   @override
//   void dispose() {
//     _bounceCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final selected = widget.selected;
//     final theme = widget.theme;
//
//     return GestureDetector(
//       onTap: widget.onTap,
//       behavior: HitTestBehavior.opaque,
//       child: SizedBox(
//         width: 58.w,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Icon container
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 280),
//               curve: Curves.easeOutCubic,
//               width: selected ? 50.w : 40.w,
//               height: selected ? 36.h : 36.h,
//               decoration: BoxDecoration(
//                 color: selected
//                     ? theme.accent.withOpacity(0.12)
//                     : Colors.transparent,
//                 borderRadius: BorderRadius.circular(14.r),
//                 border: selected
//                     ? Border.all(
//                     color: theme.accent.withOpacity(0.22), width: 1)
//                     : null,
//               ),
//               child: Center(
//                 child: AnimatedBuilder(
//                   animation: _bounceAnim,
//                   builder: (_, child) => Transform.scale(
//                     scale: selected ? _bounceAnim.value : 1.0,
//                     child: child,
//                   ),
//                   child: Icon(
//                     selected ? widget.item.active : widget.item.icon,
//                     size: selected ? 22 : 22,
//                     color: selected ? theme.accent : theme.textMuted,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 4.h),
//             // Label
//             AnimatedDefaultTextStyle(
//               duration: const Duration(milliseconds: 200),
//               style: TextStyle(
//                 fontSize: 9.5.sp,
//                 fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
//                 color: selected ? theme.accent : theme.textMuted,
//               ),
//               child: Text(widget.item.label),
//             ),
//             SizedBox(height: 3.h),
//             // Dot indicator
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeOutBack,
//               width: selected ? 5.w : 0,
//               height: selected ? 5.w : 0,
//               decoration: BoxDecoration(
//                 color: theme.accent,
//                 shape: BoxShape.circle,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // SHIMMER LOADER
// // =============================================================================
// class _ShimmerLoader extends StatelessWidget {
//   final _AppTheme theme;
//   final AnimationController controller;
//   const _ShimmerLoader(
//       {required this.theme, required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: controller,
//       builder: (_, __) {
//         final g = LinearGradient(
//           colors: [
//             theme.shimmerBase,
//             theme.shimmerHighlight,
//             theme.shimmerBase,
//           ],
//           stops: [
//             (controller.value - 0.3).clamp(0.0, 1.0),
//             controller.value.clamp(0.0, 1.0),
//             (controller.value + 0.3).clamp(0.0, 1.0),
//           ],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//         );
//         return Padding(
//           padding: EdgeInsets.all(22.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _sb(40.h, 200.w, g),
//               SizedBox(height: 20.h),
//               _sb(80.h, double.infinity, g),
//               SizedBox(height: 20.h),
//               _sb(168.h, double.infinity, g),
//               SizedBox(height: 20.h),
//               _sb(176.h, double.infinity, g),
//               SizedBox(height: 20.h),
//               _sb(160.h, double.infinity, g),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _sb(double h, double w, LinearGradient g) => Container(
//     height: h,
//     width: w,
//     decoration: BoxDecoration(
//         gradient: g, borderRadius: BorderRadius.circular(16.r)),
//   );
// }
//
// // =============================================================================
// // SEARCH OVERLAY
// // =============================================================================
// class _SearchOverlay extends ConsumerWidget {
//   final LayerLink link;
//   final WidgetRef ref;
//   final _AppTheme theme;
//   final void Function(String type, Map<String, dynamic> item) onTap;
//   final VoidCallback onClose;
//
//   const _SearchOverlay({
//     required this.link,
//     required this.ref,
//     required this.theme,
//     required this.onTap,
//     required this.onClose,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final searchState = ref.watch(searchProvider);
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return GestureDetector(
//       onTap: onClose,
//       behavior: HitTestBehavior.translucent,
//       child: Stack(
//         children: [
//           CompositedTransformFollower(
//             link: link,
//             showWhenUnlinked: false,
//             offset: Offset(0, 58.h),
//             child: GestureDetector(
//               onTap: () {},
//               child: Material(
//                 color: Colors.transparent,
//                 child: Container(
//                   width: screenWidth - 44.w,
//                   constraints: BoxConstraints(maxHeight: 400.h),
//                   decoration: BoxDecoration(
//                     color: theme.surface,
//                     borderRadius: BorderRadius.circular(20.r),
//                     border: Border.all(color: theme.border, width: 1),
//                     boxShadow: [
//                       BoxShadow(
//                         color: theme.shadow,
//                         blurRadius: 32,
//                         offset: const Offset(0, 12),
//                       ),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(20.r),
//                     child: _buildBody(searchState),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBody(SearchState state) {
//     if (state.isLoading) {
//       return Padding(
//         padding: EdgeInsets.symmetric(vertical: 32.h),
//         child: Center(
//           child: CircularProgressIndicator(
//               strokeWidth: 2, color: theme.accent),
//         ),
//       );
//     }
//     if (state.error != null) {
//       return Padding(
//         padding: EdgeInsets.all(16.w),
//         child: Row(
//           children: [
//             Icon(Icons.wifi_off_rounded,
//                 size: 16, color: theme.textSecondary),
//             SizedBox(width: 8.w),
//             Text('Could not connect. Try again.',
//                 style: TextStyle(
//                     fontSize: 12.sp, color: theme.textSecondary)),
//           ],
//         ),
//       );
//     }
//     if (state.result == null || state.result!.isEmpty) {
//       return Padding(
//         padding: EdgeInsets.all(16.w),
//         child: Row(
//           children: [
//             Icon(Icons.search_off_rounded,
//                 size: 16, color: theme.textSecondary),
//             SizedBox(width: 8.w),
//             Expanded(
//               child: Text(
//                 'No results found for "${state.query}"',
//                 style: TextStyle(
//                     fontSize: 12.sp, color: theme.textSecondary),
//               ),
//             ),
//           ],
//         ),
//       );
//     }
//
//     final List<Widget> rows = [];
//     if (state.result!.exhibitions.isNotEmpty) {
//       rows.add(_SearchSectionHeader(
//           icon: Icons.event_rounded,
//           label: 'Exhibitions',
//           count: state.result!.exhibitions.length,
//           theme: theme));
//       for (final ex in state.result!.exhibitions) {
//         rows.add(
//             _SearchExhibitionRow(item: ex, onTap: () => onTap('exhibition', ex), theme: theme));
//       }
//     }
//     if (state.result!.companies.isNotEmpty) {
//       rows.add(_SearchSectionHeader(
//           icon: Icons.business_rounded,
//           label: 'Companies',
//           count: state.result!.companies.length,
//           theme: theme));
//       for (final co in state.result!.companies) {
//         rows.add(
//             _SearchCompanyRow(item: co, onTap: () => onTap('company', co), theme: theme));
//       }
//     }
//     if (state.result!.products.isNotEmpty) {
//       rows.add(_SearchSectionHeader(
//           icon: Icons.inventory_2_rounded,
//           label: 'Products',
//           count: state.result!.products.length,
//           theme: theme));
//       for (final pr in state.result!.products) {
//         rows.add(
//             _SearchProductRow(item: pr, onTap: () => onTap('product', pr), theme: theme));
//       }
//     }
//
//     return ListView.builder(
//       shrinkWrap: true,
//       physics: const BouncingScrollPhysics(),
//       padding: EdgeInsets.symmetric(vertical: 6.h),
//       itemCount: rows.length,
//       itemBuilder: (_, i) => rows[i],
//     );
//   }
// }
//
// class _SearchSectionHeader extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final int count;
//   final _AppTheme theme;
//   const _SearchSectionHeader(
//       {required this.icon,
//         required this.label,
//         required this.count,
//         required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, 8.h),
//       color: theme.surfaceWarm,
//       child: Row(
//         children: [
//           Icon(icon, size: 12.sp, color: theme.accent),
//           SizedBox(width: 6.w),
//           Text(
//             label.toUpperCase(),
//             style: TextStyle(
//               fontSize: 9.sp,
//               fontWeight: FontWeight.w800,
//               color: theme.accent,
//               letterSpacing: 1.2,
//             ),
//           ),
//           const Spacer(),
//           Text(
//             '$count found',
//             style: TextStyle(fontSize: 9.sp, color: theme.textSecondary),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _SearchExhibitionRow extends StatelessWidget {
//   final Map<String, dynamic> item;
//   final VoidCallback onTap;
//   final _AppTheme theme;
//   const _SearchExhibitionRow(
//       {required this.item, required this.onTap, required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     final name = item['exhibition_name'] ?? 'Unknown';
//     final venue = item['venue'] ?? '';
//     final city = item['city'] ?? '';
//     final country = item['country'] ?? '';
//     final category = item['category'] ?? '';
//     final imageUrl = item['exhibtion_url'] ?? '';
//     final startDate = item['starting_date'] != null
//         ? item['starting_date'].toString().split('T').first
//         : '';
//     final endDate = item['ending_date'] != null
//         ? item['ending_date'].toString().split('T').first
//         : '';
//
//     return InkWell(
//       onTap: onTap,
//       splashColor: theme.accent.withOpacity(0.05),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(10.r),
//               child: imageUrl.isNotEmpty
//                   ? Image.network(imageUrl,
//                   width: 44.w,
//                   height: 44.w,
//                   fit: BoxFit.cover,
//                   errorBuilder: (_, __, ___) =>
//                       _imgPlaceholder(Icons.event_rounded, theme.accent))
//                   : _imgPlaceholder(Icons.event_rounded, theme.accent),
//             ),
//             SizedBox(width: 12.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(name,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                           fontSize: 13.sp,
//                           fontWeight: FontWeight.w600,
//                           color: theme.textMain)),
//                   SizedBox(height: 3.h),
//                   if (category.isNotEmpty)
//                     Text(category.toUpperCase(),
//                         style: TextStyle(
//                             fontSize: 8.sp,
//                             fontWeight: FontWeight.w800,
//                             color: theme.accent,
//                             letterSpacing: 1)),
//                   if (venue.isNotEmpty) ...[
//                     SizedBox(height: 3.h),
//                     Row(children: [
//                       Icon(Icons.location_on_outlined,
//                           size: 10.sp, color: theme.textSecondary),
//                       SizedBox(width: 3.w),
//                       Expanded(
//                         child: Text(
//                           [venue, city, country]
//                               .where((e) => e.isNotEmpty)
//                               .join(', '),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                               fontSize: 10.sp, color: theme.textSecondary),
//                         ),
//                       ),
//                     ]),
//                   ],
//                   if (startDate.isNotEmpty) ...[
//                     SizedBox(height: 3.h),
//                     Row(children: [
//                       Icon(Icons.calendar_today_rounded,
//                           size: 10.sp, color: theme.accentGold),
//                       SizedBox(width: 3.w),
//                       Text(
//                           endDate.isNotEmpty
//                               ? '$startDate → $endDate'
//                               : startDate,
//                           style: TextStyle(
//                               fontSize: 10.sp, color: theme.textSecondary)),
//                     ]),
//                   ],
//                 ],
//               ),
//             ),
//             SizedBox(width: 6.w),
//             Icon(Icons.arrow_forward_ios_rounded,
//                 size: 11.sp, color: theme.textSecondary),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _SearchCompanyRow extends StatelessWidget {
//   final Map<String, dynamic> item;
//   final VoidCallback onTap;
//   final _AppTheme theme;
//   const _SearchCompanyRow(
//       {required this.item, required this.onTap, required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     final name = item['name'] ?? item['company_name'] ?? 'Unknown';
//     final nature = item['nature'] ?? '';
//     final address = item['address'] ?? '';
//     final category = item['category'] ?? '';
//     final imageUrl = item['company_url'] ?? '';
//     return InkWell(
//       onTap: onTap,
//       splashColor: theme.accent.withOpacity(0.05),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(10.r),
//               child: imageUrl.isNotEmpty
//                   ? Image.network(imageUrl,
//                   width: 44.w,
//                   height: 44.w,
//                   fit: BoxFit.cover,
//                   errorBuilder: (_, __, ___) => _imgPlaceholder(
//                       Icons.business_rounded, theme.primaryLight))
//                   : _imgPlaceholder(Icons.business_rounded, theme.primaryLight),
//             ),
//             SizedBox(width: 12.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(name,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                           fontSize: 13.sp,
//                           fontWeight: FontWeight.w600,
//                           color: theme.textMain)),
//                   SizedBox(height: 4.h),
//                   Row(children: [
//                     if (nature.isNotEmpty)
//                       Text(nature.toUpperCase(),
//                           style: TextStyle(
//                               fontSize: 8.sp,
//                               fontWeight: FontWeight.w800,
//                               color: theme.primaryLight,
//                               letterSpacing: 1)),
//                     if (nature.isNotEmpty && category.isNotEmpty)
//                       Text('  •  ',
//                           style: TextStyle(
//                               fontSize: 9.sp, color: theme.textSecondary)),
//                     if (category.isNotEmpty)
//                       Text(category.toUpperCase(),
//                           style: TextStyle(
//                               fontSize: 8.sp,
//                               fontWeight: FontWeight.w800,
//                               color: theme.accent,
//                               letterSpacing: 1)),
//                   ]),
//                   if (address.isNotEmpty) ...[
//                     SizedBox(height: 4.h),
//                     Row(children: [
//                       Icon(Icons.location_on_outlined,
//                           size: 10.sp, color: theme.textSecondary),
//                       SizedBox(width: 3.w),
//                       Expanded(
//                         child: Text(address,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                                 fontSize: 10.sp, color: theme.textSecondary)),
//                       ),
//                     ]),
//                   ],
//                 ],
//               ),
//             ),
//             SizedBox(width: 6.w),
//             Icon(Icons.arrow_forward_ios_rounded,
//                 size: 11.sp, color: theme.textSecondary),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _SearchProductRow extends StatelessWidget {
//   final Map<String, dynamic> item;
//   final VoidCallback onTap;
//   final _AppTheme theme;
//   const _SearchProductRow(
//       {required this.item, required this.onTap, required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     final name = item['name'] ?? item['product_name'] ?? 'Unknown';
//     final price = item['price'];
//     final category = item['category'] ?? '';
//     final details = item['details'] ?? '';
//     final imageUrl = item['product_url'] ?? '';
//     return InkWell(
//       onTap: onTap,
//       splashColor: theme.accent.withOpacity(0.05),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(10.r),
//               child: imageUrl.isNotEmpty
//                   ? Image.network(imageUrl,
//                   width: 44.w,
//                   height: 44.w,
//                   fit: BoxFit.cover,
//                   errorBuilder: (_, __, ___) => _imgPlaceholder(
//                       Icons.inventory_2_rounded, theme.textMuted))
//                   : _imgPlaceholder(Icons.inventory_2_rounded, theme.textMuted),
//             ),
//             SizedBox(width: 12.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(name,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                           fontSize: 13.sp,
//                           fontWeight: FontWeight.w600,
//                           color: theme.textMain)),
//                   SizedBox(height: 4.h),
//                   if (category.isNotEmpty)
//                     Text(category.toUpperCase(),
//                         style: TextStyle(
//                             fontSize: 8.sp,
//                             fontWeight: FontWeight.w800,
//                             color: theme.textMuted,
//                             letterSpacing: 1)),
//                   SizedBox(height: 4.h),
//                   Row(children: [
//                     if (price != null)
//                       Text('₹${price.toString()}',
//                           style: TextStyle(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w700,
//                               color: const Color(0xFF2E7D5B))),
//                     if (price != null && details.isNotEmpty)
//                       Text('  •  ',
//                           style: TextStyle(
//                               fontSize: 9.sp, color: theme.textSecondary)),
//                     if (details.isNotEmpty)
//                       Expanded(
//                         child: Text(details,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                                 fontSize: 10.sp, color: theme.textSecondary)),
//                       ),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(width: 6.w),
//             Icon(Icons.arrow_forward_ios_rounded,
//                 size: 11.sp, color: theme.textSecondary),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// Widget _imgPlaceholder(IconData icon, Color color) {
//   return Container(
//     width: 44.w,
//     height: 44.w,
//     decoration: BoxDecoration(
//       color: color.withOpacity(0.08),
//       borderRadius: BorderRadius.circular(10.r),
//     ),
//     child: Icon(icon, size: 20, color: color.withOpacity(0.4)),
//   );
// }



















import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';

///////////////// our current original code

// import 'dart:async';
// import 'dart:math';
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/core/widgets/app_side_drawer.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/News_deatil_Screen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/all_events_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/location_filter_sheet.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/why_exhibit_detail_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/news_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_bookmark_buttoon.dart';
// import 'package:riverpod_sm_practise/features/search_bar/search_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/CompanyDetailScreen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/product_detail_screen.dart';
// import 'package:video_player/video_player.dart';
// import 'package:visibility_detector/visibility_detector.dart';
//
// // =============================================================================
// // THEME
// // =============================================================================
// class _AppTheme {
//   final bool isDark;
//   const _AppTheme(this.isDark);
//
//   Color get bg => isDark ? const Color(0xFF0F0D0B) : const Color(0xFFFBF7F0);
//   Color get surface => isDark ? const Color(0xFF1A1714) : const Color(0xFFFFFDF8);
//   Color get surfaceWarm => isDark ? const Color(0xFF252019) : const Color(0xFFF5EDD8);
//   Color get cardBg => isDark ? const Color(0xFF1E1A16) : const Color(0xFFFFFDF8);
//   Color get cardWarm => isDark ? const Color(0xFF252019) : const Color(0xFFFAF3E4);
//   Color get primary => const Color(0xFF1A3A2A);
//   Color get primaryLight => const Color(0xFF2E5E45);
//   Color get accent => const Color(0xFFD4622A);
//   Color get accentSoft => const Color(0xFFE8944A);
//   Color get accentGold => const Color(0xFFC4973A);
//   Color get cream => const Color(0xFFF5E6C8);
//   Color get creamDeep => const Color(0xFFEDD8A8);
//   Color get textMain => isDark ? const Color(0xFFF2EDE4) : const Color(0xFF1A1410);
//   Color get textSecondary => isDark ? const Color(0xFFAA9E8E) : const Color(0xFF6B5D4E);
//   Color get textMuted => isDark ? const Color(0xFF7A6E60) : const Color(0xFF9C8E7E);
//   Color get border => isDark ? const Color(0xFF2E2820) : const Color(0xFFE8D8C0);
//   Color get divider => isDark ? const Color(0xFF2E2820) : const Color(0xFFEEE0C6);
//   Color get glass => isDark ? const Color(0xFF1A1714).withOpacity(0.94) : const Color(0xFFFFFDF8).withOpacity(0.94);
//   Color get shadow => isDark ? Colors.black.withOpacity(0.55) : const Color(0xFF7A5C3A).withOpacity(0.10);
//   Color get shimmerBase => isDark ? const Color(0xFF252019) : const Color(0xFFEEE0C6);
//   Color get shimmerHighlight => isDark ? const Color(0xFF352C24) : const Color(0xFFFAF0DC);
//   Color get counterBg => isDark ? const Color(0xFF1E1A16) : const Color(0xFFF0E8D4);
//   Color get tabActiveBg => isDark ? const Color(0xFF2A2218) : const Color(0xFFEDD8A8);
// }
//
// // =============================================================================
// // SHOW DATA MODEL
// // =============================================================================
// class _ShowData {
//   final String title;
//   final String venue;
//   final String date;
//   final String time;
//   final Color color;
//   final String? imageUrl;
//   const _ShowData({
//     required this.title,
//     required this.venue,
//     required this.date,
//     required this.time,
//     required this.color,
//     this.imageUrl,
//   });
// }
//
// // =============================================================================
// // MAIN SCREEN
// // =============================================================================
// class ExploreScreen extends ConsumerStatefulWidget {
//   const ExploreScreen({super.key});
//
//   @override
//   ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
// }
//
// class _ExploreScreenState extends ConsumerState<ExploreScreen>
//     with TickerProviderStateMixin, WidgetsBindingObserver {
//   int _selectedIndex = 0;
//   late AnimationController _shimmerController;
//   late AnimationController _entranceController;
//   late AnimationController _counterPulseController;
//   bool _keyboardWasOpen = false;
//   final FocusScopeNode _focusScopeNode = FocusScopeNode();
//   final ScrollController _scrollController = ScrollController();
//   bool _isScrolled = false;
//
//   @override
//   void didChangeMetrics() {
//     super.didChangeMetrics();
//     final bottomInset =
//         WidgetsBinding.instance.platformDispatcher.views.first.viewInsets.bottom;
//     final isKeyboardOpen = bottomInset > 0.0;
//     if (!isKeyboardOpen && _keyboardWasOpen) {
//       Future.delayed(const Duration(milliseconds: 100), _hardDismissKeyboard);
//     }
//     _keyboardWasOpen = isKeyboardOpen;
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     _scrollController.addListener(() {
//       final scrolled = _scrollController.offset > 20;
//       if (scrolled != _isScrolled) setState(() => _isScrolled = scrolled);
//     });
//     Future.microtask(() => ref.read(newsProvider.notifier).fetchNews());
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//     ));
//     _shimmerController =
//     AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))
//       ..repeat();
//     _counterPulseController =
//     AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))
//       ..repeat(reverse: true);
//     _entranceController =
//         AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));
//     Future.microtask(() => ref.read(exhibitionProvider.notifier).fetchExhibitions());
//     Future.delayed(const Duration(milliseconds: 300), () {
//       if (mounted) _entranceController.forward();
//     });
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _shimmerController.dispose();
//     _entranceController.dispose();
//     _counterPulseController.dispose();
//     _focusScopeNode.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _hardDismissKeyboard() {
//     FocusManager.instance.primaryFocus?.unfocus();
//     FocusScope.of(context).unfocus();
//     _focusScopeNode.requestFocus();
//     _focusScopeNode.unfocus();
//   }
//
//   void _dismissKeyboard() {
//     FocusScope.of(context).unfocus();
//     FocusManager.instance.primaryFocus?.unfocus();
//   }
//
//   PageRouteBuilder _route(Widget page) => PageRouteBuilder(
//     pageBuilder: (_, a, __) => page,
//     transitionsBuilder: (_, a, __, child) => FadeTransition(
//       opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
//       child: child,
//     ),
//     transitionDuration: const Duration(milliseconds: 280),
//   );
//
//   void _navigateToDetail(Exhibition e) => Navigator.push(
//     context,
//     _route(ExhibitionDetailScreen(exhibitionId: e.id.toString(), event: e)),
//   );
//
//   void _navigateToAll(String title, List<Exhibition> events) {
//     _dismissKeyboard();
//     Navigator.push(context, _route(AllEventsScreen(title: title, events: events)));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
//     final theme = _AppTheme(isDark);
//     final state = ref.watch(exhibitionProvider);
//     final vm = ref.read(exhibitionProvider.notifier);
//
//     return Scaffold(
//       backgroundColor: theme.bg,
//       extendBody: true,
//       extendBodyBehindAppBar: true,
//       appBar: _WarmAppBar(isScrolled: _isScrolled, theme: theme),
//       drawer: const AppSideDrawer(),
//       body: state.isLoading
//           ? _ShimmerLoader(theme: theme, controller: _shimmerController)
//           : RefreshIndicator(
//         color: theme.accent,
//         backgroundColor: theme.surface,
//         displacement: 20,
//         onRefresh: () => vm.fetchExhibitions(),
//         child: GestureDetector(
//           onTap: _dismissKeyboard,
//           behavior: HitTestBehavior.translucent,
//           child: CustomScrollView(
//             controller: _scrollController,
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               SliverToBoxAdapter(child: SizedBox(height: 88.h)),
//
//               // ── Location + Search
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.00,
//                     child: _LocationSearchHeader(theme: theme)),
//               ),
//
//               // ── Counter Row
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.05,
//                     child: _CounterRow(
//                       theme: theme,
//                       pulseCtrl: _counterPulseController, ongoingCount: vm.ongoingEvents.length,
//                       upcomingCount: vm.upcomingEvents.length, previousCount: vm.previousEvents.length,
//
//                     )),
//               ),
//
//               // ── Auto-scroll banner (max 5)
//               if (vm.upcomingEvents.isNotEmpty)
//                 SliverToBoxAdapter(
//                   child: _Entrance(c: _entranceController, d: 0.10,
//                       child: _HeroBanner(
//                         events: vm.upcomingEvents.take(5).toList(),
//                         theme: theme,
//                       )),
//                 ),
//
//               // ── Video Banner
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.18,
//                     child: _VideoBanner(theme: theme)),
//               ),
//
//               // ── Trending (ongoing)
//               if (vm.ongoingEvents.isNotEmpty)
//                 SliverToBoxAdapter(
//                   child: _Entrance(c: _entranceController, d: 0.26,
//                       child: _HorizontalEventSection(
//                         title: 'Trending Now',
//                         badge: 'LIVE',
//                         badgeColor: const Color(0xFFD4290A),
//                         events: vm.ongoingEvents,
//                         theme: theme,
//                         cardHeight: 360.h,
//                         imageHeight: 260.h,
//                         cardWidth: 0.78,
//                         onTap: _navigateToDetail,
//                         onViewAll: () =>
//                             _navigateToAll('Trending Now', vm.ongoingEvents),
//                       )),
//                 ),
//
//               // ── Promo
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.34,
//                     child: _PromoBanner(theme: theme)),
//               ),
//
//               // ── Upcoming exhibitions
//               if (vm.upcomingEvents.isNotEmpty)
//                 SliverToBoxAdapter(
//                   child: _Entrance(c: _entranceController, d: 0.40,
//                       child: _HorizontalEventSection(
//                         title: 'Upcoming Exhibitions',
//                         badge: 'UPCOMING',
//                         badgeColor: const Color(0xFF2E7D5B),
//                         events: vm.upcomingEvents,
//                         theme: theme,
//                         cardHeight: 300.h,
//                         imageHeight: 200.h,
//                         cardWidth: 0.78,
//                         onTap: _navigateToDetail,
//                         onViewAll: () =>
//                             _navigateToAll('Upcoming Exhibitions', vm.upcomingEvents),
//                       )),
//                 ),
//
//               // ── Previous exhibitions (past events re-used as "previous")
//               if (vm.ongoingEvents.isNotEmpty)
//                 SliverToBoxAdapter(
//                   child: _Entrance(c: _entranceController, d: 0.46,
//                       child: _PreviousExhibitionsSection(
//                         events: vm.ongoingEvents,
//                         theme: theme,
//                         onTap: _navigateToDetail,
//                         onViewAll: () =>
//                             _navigateToAll('Previous Exhibitions', vm.ongoingEvents),
//                       )),
//                 ),
//
//               // ── Shows section
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.52,
//                     child: _ShowsSection(theme: theme)),
//               ),
//
//               // ── Offers
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.58,
//                     child: _OffersSection(theme: theme)),
//               ),
//
//               SliverToBoxAdapter(
//                 child: PremiumAdvertisementVideo(
//                   theme: theme,
//                 ),
//               ),
//
//               // ── News
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.64,
//                     child: _NewsSection(theme: theme)),
//               ),
//
//               // ── Why Exhibit
//               SliverToBoxAdapter(
//                 child: _Entrance(c: _entranceController, d: 0.72,
//                     child: _WhyExhibitCard(theme: theme)),
//               ),
//
//               SliverToBoxAdapter(child: SizedBox(height: 120.h)),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar:
//       _WarmBottomNav(selectedIndex: _selectedIndex, theme: theme, onTap: (i) {
//         _hardDismissKeyboard();
//         if (i == 2) {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             backgroundColor: Colors.transparent,
//             builder: (_) => const LocationFilterSheet(),
//           ).then((_) => _hardDismissKeyboard());
//           return;
//         }
//         setState(() => _selectedIndex = i);
//       }),
//     );
//   }
// }
//
// // =============================================================================
// // ENTRANCE ANIMATION WRAPPER
// // =============================================================================
// class _Entrance extends StatelessWidget {
//   final AnimationController c;
//   final double d;
//   final Widget child;
//   const _Entrance({required this.c, required this.d, required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     final s = d.clamp(0.0, 0.85);
//     final e = (d + 0.18).clamp(0.0, 1.0);
//     final slide = Tween<double>(begin: 40, end: 0).animate(
//         CurvedAnimation(parent: c, curve: Interval(s, e, curve: Curves.easeOutCubic)));
//     final opacity = Tween<double>(begin: 0, end: 1).animate(
//         CurvedAnimation(parent: c, curve: Interval(s, e, curve: Curves.easeOut)));
//     return AnimatedBuilder(
//       animation: c,
//       builder: (_, __) => Opacity(
//         opacity: opacity.value,
//         child: Transform.translate(offset: Offset(0, slide.value), child: child),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // WARM APP BAR
// // =============================================================================
// class _WarmAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final bool isScrolled;
//   final _AppTheme theme;
//   const _WarmAppBar({required this.isScrolled, required this.theme});
//
//   @override
//   Size get preferredSize => Size.fromHeight(68.h);
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       decoration: BoxDecoration(
//         color: isScrolled ? theme.glass : Colors.transparent,
//         border: isScrolled
//             ? Border(bottom: BorderSide(color: theme.creamDeep.withOpacity(0.5), width: 1))
//             : null,
//         boxShadow: isScrolled
//             ? [BoxShadow(color: theme.shadow, blurRadius: 20, offset: const Offset(0, 4))]
//             : null,
//       ),
//       child: ClipRRect(
//         child: BackdropFilter(
//           filter: isScrolled
//               ? ImageFilter.blur(sigmaX: 20, sigmaY: 20)
//               : ImageFilter.blur(sigmaX: 0, sigmaY: 0),
//           child: SafeArea(
//             bottom: false,
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
//               child: Row(
//                 children: [
//                   Builder(
//                     builder: (ctx) => GestureDetector(
//                       onTap: () => Scaffold.of(ctx).openDrawer(),
//                       child: _AppBarBtn(
//                         theme: theme,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             _bar(theme, 18), SizedBox(height: 4.h), _bar(theme, 12),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 14.w),
//                   Expanded(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Text('ONE',
//                                 style: TextStyle(
//                                     fontSize: 20.sp, fontWeight: FontWeight.w900,
//                                     color: theme.primary, letterSpacing: 0.5, height: 1)),
//                             Text('XHIB',
//                                 style: TextStyle(
//                                     fontSize: 20.sp, fontWeight: FontWeight.w300,
//                                     color: theme.accent, letterSpacing: 0.5, height: 1)),
//                           ],
//                         ),
//                         SizedBox(height: 3.h),
//                         Container(
//                           height: 2.h,
//                           width: 52.w,
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(colors: [theme.accentGold, theme.accent]),
//                             borderRadius: BorderRadius.circular(1.r),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   _AppBarBtn(
//                     theme: theme,
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         Icon(Icons.notifications_none_rounded, size: 20, color: theme.textMain),
//                         Positioned(
//                           top: 9.h, right: 9.w,
//                           child: Container(
//                             width: 7.w, height: 7.w,
//                             decoration: BoxDecoration(
//                               color: theme.accent, shape: BoxShape.circle,
//                               border: Border.all(color: theme.cardWarm, width: 1.2),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _bar(_AppTheme t, double w) => Container(
//       height: 2.h, width: w.w,
//       decoration: BoxDecoration(
//           color: t.textMain, borderRadius: BorderRadius.circular(1.r)));
// }
//
// class _AppBarBtn extends StatelessWidget {
//   final _AppTheme theme;
//   final Widget child;
//   const _AppBarBtn({required this.theme, required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 40.w, height: 40.w,
//       decoration: BoxDecoration(
//         color: theme.cardWarm,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: theme.border, width: 1),
//         boxShadow: [BoxShadow(color: theme.shadow, blurRadius: 8, offset: const Offset(0, 2))],
//       ),
//       child: child,
//     );
//   }
// }
//
// // =============================================================================
// // SECTION HEADER with animated "View All" / "See All" button
// // =============================================================================
// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final String buttonLabel;
//   final _AppTheme theme;
//   final VoidCallback? onTap;
//   final bool showAccentBar;
//   final IconData? prefixIcon;
//
//   const _SectionHeader({
//     required this.title,
//     required this.theme,
//     this.buttonLabel = 'View All',
//     this.onTap,
//     this.showAccentBar = true,
//     this.prefixIcon,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20.w),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           if (showAccentBar) ...[
//             Container(
//               width: 3.5.w, height: 22.h,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [theme.accent, theme.accentSoft],
//                   begin: Alignment.topCenter, end: Alignment.bottomCenter,
//                 ),
//                 borderRadius: BorderRadius.circular(2.r),
//               ),
//             ),
//             SizedBox(width: 10.w),
//           ],
//           if (prefixIcon != null) ...[
//             Icon(prefixIcon, size: 16, color: theme.accent),
//             SizedBox(width: 6.w),
//           ],
//           Text(
//             title.toUpperCase(),
//             style: TextStyle(
//               fontSize: 13.sp, fontWeight: FontWeight.w800,
//               color: theme.textMain, letterSpacing: 1.8,
//             ),
//           ),
//           const Spacer(),
//           if (onTap != null) _AnimatedViewAllBtn(label: buttonLabel, theme: theme, onTap: onTap!),
//         ],
//       ),
//     );
//   }
// }
//
// class _AnimatedViewAllBtn extends StatefulWidget {
//   final String label;
//   final _AppTheme theme;
//   final VoidCallback onTap;
//   const _AnimatedViewAllBtn({required this.label, required this.theme, required this.onTap});
//
//   @override
//   State<_AnimatedViewAllBtn> createState() => _AnimatedViewAllBtnState();
// }
//
// class _AnimatedViewAllBtnState extends State<_AnimatedViewAllBtn>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scaleAnim;
//   late Animation<double> _slideAnim;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 150),
//         reverseDuration: const Duration(milliseconds: 200));
//     _scaleAnim = Tween<double>(begin: 1.0, end: 0.92)
//         .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//     _slideAnim = Tween<double>(begin: 0, end: 3)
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
//         widget.onTap();
//       },
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _ctrl,
//         builder: (_, __) => Transform.scale(
//           scale: _scaleAnim.value,
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [widget.theme.accent.withOpacity(0.12), widget.theme.accentGold.withOpacity(0.08)],
//                 begin: Alignment.topLeft, end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(20.r),
//               border: Border.all(color: widget.theme.accent.withOpacity(0.3), width: 1),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   widget.label,
//                   style: TextStyle(
//                     fontSize: 10.5.sp, fontWeight: FontWeight.w700,
//                     color: widget.theme.accent, letterSpacing: 0.3,
//                   ),
//                 ),
//                 SizedBox(width: 4.w),
//                 Transform.translate(
//                   offset: Offset(_slideAnim.value, 0),
//                   child: Icon(Icons.arrow_forward_ios_rounded, size: 9, color: widget.theme.accent),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // LOCATION + SEARCH HEADER
// // =============================================================================
// class _LocationSearchHeader extends ConsumerStatefulWidget {
//   final _AppTheme theme;
//   const _LocationSearchHeader({required this.theme});
//
//   @override
//   ConsumerState<_LocationSearchHeader> createState() =>
//       _LocationSearchHeaderState();
// }
//
// class _LocationSearchHeaderState extends ConsumerState<_LocationSearchHeader> {
//   final TextEditingController _controller = TextEditingController();
//   final FocusNode _focusNode = FocusNode();
//   final LayerLink _layerLink = LayerLink();
//   Timer? _debounce;
//   OverlayEntry? _overlayEntry;
//
//   @override
//   void initState() {
//     super.initState();
//     _focusNode.addListener(() {
//       if (!_focusNode.hasFocus && _controller.text.trim().isEmpty) _removeOverlay();
//     });
//   }
//
//   @override
//   void dispose() {
//     _removeOverlay();
//     _debounce?.cancel();
//     _controller.dispose();
//     _focusNode.dispose();
//     super.dispose();
//   }
//
//   void _showOverlay() {
//     _removeOverlay();
//     _overlayEntry = OverlayEntry(
//       builder: (_) => _SearchOverlay(
//         link: _layerLink, ref: ref, theme: widget.theme,
//         onTap: _onResultTap, onClose: _removeOverlay,
//       ),
//     );
//     Overlay.of(context).insert(_overlayEntry!);
//   }
//
//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }
//
//   void _onSearchChanged(String v) {
//     _debounce?.cancel();
//     if (v.trim().isEmpty) {
//       ref.read(searchProvider.notifier).clear();
//       _removeOverlay();
//       return;
//     }
//     _debounce = Timer(const Duration(milliseconds: 400), () {
//       ref.read(searchProvider.notifier).search(v.trim());
//       _showOverlay();
//     });
//   }
//
//   void _clearSearch() {
//     _controller.clear();
//     _debounce?.cancel();
//     ref.read(searchProvider.notifier).clear();
//     _removeOverlay();
//     FocusManager.instance.primaryFocus?.unfocus();
//   }
//
//   void _onResultTap(String type, Map<String, dynamic> item) {
//     _removeOverlay();
//     _controller.clear();
//     _debounce?.cancel();
//     ref.read(searchProvider.notifier).clear();
//     FocusManager.instance.primaryFocus?.unfocus();
//     Future.delayed(const Duration(milliseconds: 50), () {
//       if (!mounted) return;
//       switch (type) {
//         case 'exhibition':
//           final ex = Exhibition(
//             id: item['_id'] ?? '', exhibitionName: item['exhibition_name'] ?? '',
//             addedBy: item['addedBy'] ?? '', exhibitionAddress: item['exhibition_address'] ?? '',
//             category: item['category'] ?? '', venue: item['venue'] ?? '',
//             startingDate: item['starting_date'] != null
//                 ? DateTime.tryParse(item['starting_date']) ?? DateTime.now() : DateTime.now(),
//             endingDate: item['ending_date'] != null
//                 ? DateTime.tryParse(item['ending_date']) ?? DateTime.now() : DateTime.now(),
//             createdBy: item['createdby'] ?? '', aboutExhibition: item['about_exhibition'] ?? '',
//             exhibitionUrl: item['exhibtion_url'], layoutUrl: item['layout_url'],
//             speakers: item['speakers'], session: item['session'], sponsor: item['sponsor'],
//             privacyPolicy: item['privacy_policy'], partners: item['partners'],
//             termsOfService: item['terms_of_service'], support: item['Support'],
//             email: item['email'],
//             createdAt: item['createdAt'] != null
//                 ? DateTime.tryParse(item['createdAt']) ?? DateTime.now() : DateTime.now(),
//             updatedAt: item['updatedAt'] != null
//                 ? DateTime.tryParse(item['updatedAt']) ?? DateTime.now() : DateTime.now(),
//             v: item['__v'] ?? 0,
//           );
//           Navigator.push(context, MaterialPageRoute(
//               builder: (_) => ExhibitionDetailScreen(exhibitionId: ex.id, event: ex)));
//           break;
//         case 'company':
//           final id = item['_id'] ?? '';
//           if (id.isNotEmpty) Navigator.push(context,
//               MaterialPageRoute(builder: (_) => CompanyDetailScreen(companyId: id)));
//           break;
//         case 'product':
//           final id = item['_id'] ?? '';
//           if (id.isNotEmpty) Navigator.push(context,
//               MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: id)));
//           break;
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final searchState = ref.watch(searchProvider);
//     if (searchState.isVisible && _controller.text.trim().isNotEmpty && _overlayEntry == null) {
//       WidgetsBinding.instance.addPostFrameCallback((_) => _showOverlay());
//     }
//     if (!searchState.isVisible && _overlayEntry != null) {
//       WidgetsBinding.instance.addPostFrameCallback((_) => _removeOverlay());
//     }
//
//     return Padding(
//       padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('Good morning 👋',
//                         style: TextStyle(fontSize: 12.sp,
//                             color: widget.theme.textSecondary, fontWeight: FontWeight.w500)),
//                     SizedBox(height: 2.h),
//                     Text('Discover Exhibitions',
//                         style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w800,
//                             color: widget.theme.textMain, height: 1.1, letterSpacing: -0.5)),
//                   ],
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () => showModalBottomSheet(context: context,
//                     isScrollControlled: true, backgroundColor: Colors.transparent,
//                     builder: (_) => const LocationFilterSheet()),
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
//                   decoration: BoxDecoration(
//                     color: widget.theme.cardWarm,
//                     borderRadius: BorderRadius.circular(12.r),
//                     border: Border.all(color: widget.theme.accentGold.withOpacity(0.4), width: 1),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(Icons.location_on_rounded, size: 13, color: widget.theme.accent),
//                       SizedBox(width: 4.w),
//                       Text('Ludhiana',
//                           style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700,
//                               color: widget.theme.textMain)),
//                       SizedBox(width: 3.w),
//                       Icon(Icons.keyboard_arrow_down_rounded, size: 13,
//                           color: widget.theme.textSecondary),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 16.h),
//           CompositedTransformTarget(
//             link: _layerLink,
//             child: Container(
//               height: 50.h,
//               decoration: BoxDecoration(
//                 color: widget.theme.surface,
//                 borderRadius: BorderRadius.circular(16.r),
//                 border: Border.all(color: widget.theme.border, width: 1.2),
//                 boxShadow: [BoxShadow(color: widget.theme.shadow, blurRadius: 20, offset: const Offset(0, 6))],
//               ),
//               child: Row(
//                 children: [
//                   SizedBox(width: 16.w),
//                   searchState.isLoading
//                       ? SizedBox(width: 18, height: 18,
//                       child: CircularProgressIndicator(strokeWidth: 2, color: widget.theme.accent))
//                       : Icon(Icons.search_rounded, size: 20, color: widget.theme.accentGold),
//                   SizedBox(width: 12.w),
//                   Expanded(
//                     child: TextField(
//                       controller: _controller, focusNode: _focusNode,
//                       textInputAction: TextInputAction.search, onChanged: _onSearchChanged,
//                       style: TextStyle(fontSize: 14.sp, color: widget.theme.textMain),
//                       decoration: InputDecoration(
//                         hintText: 'Search exhibitions, companies...',
//                         hintStyle: TextStyle(fontSize: 14.sp, color: widget.theme.textMuted),
//                         border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.zero,
//                       ),
//                     ),
//                   ),
//                   if (_controller.text.isNotEmpty)
//                     GestureDetector(
//                       onTap: _clearSearch,
//                       child: Padding(
//                         padding: EdgeInsets.only(right: 14.w),
//                         child: Icon(Icons.close_rounded, size: 18, color: widget.theme.textMuted),
//                       ),
//                     )
//                   else
//                     Container(
//                       margin: EdgeInsets.only(right: 10.w),
//                       padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
//                       decoration: BoxDecoration(
//                         color: widget.theme.accent.withOpacity(0.08),
//                         borderRadius: BorderRadius.circular(7.r),
//                         border: Border.all(color: widget.theme.accent.withOpacity(0.2), width: 0.8),
//                       ),
//                       child: Text('⌘ K',
//                           style: TextStyle(fontSize: 9.5.sp,
//                               color: widget.theme.accent, fontWeight: FontWeight.w600)),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // COUNTER ROW — animated pulsing icons
// // =============================================================================
// class _CounterRow extends StatefulWidget {
//   final _AppTheme theme;
//   final AnimationController pulseCtrl;
//
//   final int ongoingCount;
//   final int upcomingCount;
//   final int previousCount;
//
//   const _CounterRow({
//     required this.theme,
//     required this.pulseCtrl,
//     required this.ongoingCount,
//     required this.upcomingCount,
//     required this.previousCount,
//   });
//
//   @override
//   State<_CounterRow> createState() =>
//       _CounterRowState();
// }
// class _CounterRowState extends State<_CounterRow> with TickerProviderStateMixin {
//   late List<AnimationController> _iconCtrs;
//
//   @override
//   void initState() {
//     super.initState();
//     _iconCtrs = List.generate(3, (i) =>
//         AnimationController(vsync: this, duration: Duration(milliseconds: 1000 + i * 250)));
//     for (int i = 0; i < 3; i++) {
//       Future.delayed(Duration(milliseconds: i * 180), () {
//         if (mounted) _iconCtrs[i].repeat(reverse: true);
//       });
//     }
//   }
//
//   @override
//   void dispose() {
//     for (final c in _iconCtrs) c.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     String formatCount(int value) {
//       if (value >= 1000000) {
//         return '${(value / 1000000).toStringAsFixed(1)}M';
//       } else if (value >= 1000) {
//         return '${(value / 1000).toStringAsFixed(1)}K';
//       } else {
//         return value.toString();
//       }
//     }
//
//     final items = [
//       (
//       Icons.bolt_rounded,
//       formatCount(widget.ongoingCount),
//       'Ongoing',
//       widget.theme.accent,
//       ),
//
//       (
//       Icons.upcoming_rounded,
//       formatCount(widget.upcomingCount),
//       'Upcoming',
//       const Color(0xFF4E8C72),
//       ),
//
//       (
//       Icons.history_rounded,
//       formatCount(widget.previousCount),
//       'Previous',
//       widget.theme.accentGold,
//       ),
//     ];
//
//     // final items = [
//     //   (Icons.event_available_rounded, '${widget.totalEvents}+', 'Events', widget.theme.accent),
//     //   (Icons.location_city_rounded, '${widget.citiesCount}+', 'Cities', widget.theme.primary),
//     //   (Icons.storefront_rounded,
//     //   '${(widget.exhibitorsCount / 1000).toStringAsFixed(1)}K', 'Exhibitors', widget.theme.accentGold),
//     //   (Icons.people_alt_rounded,
//     //   '${(widget.visitorsCount / 1000).toStringAsFixed(0)}K+', 'Visitors', const Color(0xFF4E8C72)),
//     // ];
//
//     return Padding(
//       padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 0),
//       child: Container(
//         padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 4.w),
//         decoration: BoxDecoration(
//           color: widget.theme.counterBg,
//           borderRadius: BorderRadius.circular(18.r),
//           border: Border.all(color: widget.theme.border, width: 1),
//           boxShadow: [BoxShadow(color: widget.theme.shadow, blurRadius: 16, offset: const Offset(0, 4))],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: List.generate(3, (i) {
//             final item = items[i];
//             return AnimatedBuilder(
//               animation: _iconCtrs[i],
//               builder: (_, __) {
//                 final v = _iconCtrs[i].value;
//                 return Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         // Pulse ring
//                         Container(
//                           width: (38 + 12 * v).w, height: (38 + 12 * v).w,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: item.$4.withOpacity(0.05 * (1 - v)),
//                           ),
//                         ),
//                         // Icon bg
//                         Transform.scale(
//                           scale: 1.0 + 0.05 * v,
//                           child: Container(
//                             width: 34.w, height: 34.w,
//                             decoration: BoxDecoration(
//                               color: item.$4.withOpacity(0.1),
//                               shape: BoxShape.circle,
//                               border: Border.all(color: item.$4.withOpacity(0.18 + 0.18 * v), width: 1.2),
//                             ),
//                             child: Icon(item.$1, size: 15, color: item.$4),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 7.h),
//                     Text(item.$2,
//                         style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800,
//                             color: item.$4, height: 1)),
//                     SizedBox(height: 2.h),
//                     Text(item.$3,
//                         style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w600,
//                             color: widget.theme.textSecondary, letterSpacing: 0.3)),
//                   ],
//                 );
//               },
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // HERO BANNER — Realistic parallax-feel auto-scroll
// // =============================================================================
// class _HeroBanner extends StatefulWidget {
//   final List<Exhibition> events;
//   final _AppTheme theme;
//   const _HeroBanner({required this.events, required this.theme});
//
//   @override
//   State<_HeroBanner> createState() => _HeroBannerState();
// }
//
// class _HeroBannerState extends State<_HeroBanner> with TickerProviderStateMixin {
//   int _currentIndex = 0;
//   final CarouselSliderController _carouselCtrl = CarouselSliderController();
//   late AnimationController _textAnim;
//   late Animation<double> _textFade;
//   late Animation<Offset> _textSlide;
//
//   @override
//   void initState() {
//     super.initState();
//     _textAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
//     _textFade = CurvedAnimation(parent: _textAnim, curve: Curves.easeOut)
//     as Animation<double>;
//     _textFade = Tween<double>(begin: 0.0, end: 1.0)
//         .animate(CurvedAnimation(parent: _textAnim, curve: Curves.easeOut));
//     _textSlide = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _textAnim, curve: Curves.easeOutCubic));
//     _textAnim.forward();
//   }
//
//   @override
//   void dispose() {
//     _textAnim.dispose();
//     super.dispose();
//   }
//
//   void _onPageChanged(int i) {
//     _textAnim.reset();
//     setState(() => _currentIndex = i);
//     _textAnim.forward();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(height: 20.h),
//         CarouselSlider.builder(
//           carouselController: _carouselCtrl,
//           itemCount: widget.events.length,
//           options: CarouselOptions(
//             height: 200.h,
//             autoPlay: true,
//             autoPlayInterval: const Duration(seconds: 4),
//             autoPlayAnimationDuration: const Duration(milliseconds: 800),
//             autoPlayCurve: Curves.easeInOutCubic,
//             enlargeCenterPage: true,
//             enlargeFactor: 0.14,
//             viewportFraction: 0.88,
//             onPageChanged: (i, _) => _onPageChanged(i),
//           ),
//           itemBuilder: (_, index, realIndex) {
//             final event = widget.events[index];
//             final isActive = index == _currentIndex;
//             return GestureDetector(
//               onTap: () => Navigator.push(context, MaterialPageRoute(
//                   builder: (_) => ExhibitionDetailScreen(
//                       exhibitionId: event.id.toString(), event: event))),
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 400),
//                 margin: EdgeInsets.symmetric(horizontal: 5.w),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(22.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: widget.theme.accent.withOpacity(isActive ? 0.25 : 0.08),
//                       blurRadius: isActive ? 24 : 12,
//                       offset: const Offset(0, 10),
//                     ),
//                   ],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(22.r),
//                   child: Stack(
//                     fit: StackFit.expand,
//                     children: [
//                       // Image with slight scale animation for active card
//                       AnimatedScale(
//                         scale: isActive ? 1.03 : 1.0,
//                         duration: const Duration(milliseconds: 600),
//                         child: Image.network(
//                           event.exhibitionUrl ?? '',
//                           fit: BoxFit.contain,
//                           loadingBuilder: (_, child, progress) {
//                             if (progress == null) return child;
//                             return Container(
//                               color: widget.theme.surfaceWarm,
//                               child: Center(
//                                 child: CircularProgressIndicator(
//                                     strokeWidth: 2, color: widget.theme.accentGold),
//                               ),
//                             );
//                           },
//                           errorBuilder: (_, __, ___) => Container(
//                             color: widget.theme.surfaceWarm,
//                             child: Center(child: Icon(Icons.image_outlined,
//                                 color: widget.theme.textMuted, size: 40)),
//                           ),
//                         ),
//                       ),
//                       // Multi-layer gradient for depth
//                       Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Colors.transparent,
//                               Colors.black.withOpacity(0.15),
//                               Colors.black.withOpacity(0.72),
//                             ],
//                             stops: const [0.3, 0.6, 1.0],
//                             begin: Alignment.topCenter,
//                             end: Alignment.bottomCenter,
//                           ),
//                         ),
//                       ),
//                       // Category chip top-left
//                       Positioned(
//                         top: 14.h, left: 14.w,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.35),
//                             borderRadius: BorderRadius.circular(20.r),
//                             border: Border.all(color: Colors.white.withOpacity(0.2), width: 0.8),
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Container(
//                                 width: 6.w, height: 6.w,
//                                 decoration: BoxDecoration(
//                                     color: widget.theme.accentGold, shape: BoxShape.circle),
//                               ),
//                               SizedBox(width: 5.w),
//                               Text(
//                                 (event.category ?? 'EXHIBITION').toUpperCase(),
//                                 style: TextStyle(fontSize: 8.5.sp,
//                                     fontWeight: FontWeight.w700, color: Colors.white,
//                                     letterSpacing: 0.8),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       // Bookmark top-right
//                       Positioned(
//                         top: 10.h, right: 10.w,
//                         child: Container(
//                           width: 34.w, height: 34.w,
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.28),
//                             borderRadius: BorderRadius.circular(10.r),
//                           ),
//                           child: LargeBookmarkButton(exhibitionId: event.id ?? ''),
//                         ),
//                       ),
//                       // Bottom text — only animate for active
//                       Positioned(
//                         left: 14.w, right: 14.w, bottom: 14.h,
//                         child: isActive
//                             ? FadeTransition(
//                           opacity: _textFade,
//                           child: SlideTransition(
//                             position: _textSlide,
//                             child: _bannerText(event),
//                           ),
//                         )
//                             : _bannerText(event),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//         SizedBox(height: 14.h),
//         // Pill dots with slide-in active state
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ...List.generate(widget.events.length, (i) {
//               final active = i == _currentIndex;
//               return GestureDetector(
//                 onTap: () => _carouselCtrl.animateToPage(i),
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 350),
//                   curve: Curves.easeOutCubic,
//                   margin: EdgeInsets.symmetric(horizontal: 3.w),
//                   width: active ? 24.w : 7.w,
//                   height: 7.h,
//                   decoration: BoxDecoration(
//                     color: active ? widget.theme.accent : widget.theme.creamDeep,
//                     borderRadius: BorderRadius.circular(3.5.r),
//                   ),
//                 ),
//               );
//             }),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _bannerText(Exhibition event) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
//           decoration: BoxDecoration(
//             color: widget.theme.accentGold,
//             borderRadius: BorderRadius.circular(6.r),
//           ),
//           child: Text('FEATURED',
//               style: TextStyle(fontSize: 8.sp, fontWeight: FontWeight.w800,
//                   color: Colors.white, letterSpacing: 1.5)),
//         ),
//         SizedBox(height: 6.h),
//         Text(event.exhibitionName ?? '',
//             maxLines: 1, overflow: TextOverflow.ellipsis,
//             style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w700, color: Colors.white)),
//         SizedBox(height: 5.h),
//         Row(
//           children: [
//             Icon(Icons.location_on_outlined, size: 11, color: widget.theme.cream),
//             SizedBox(width: 3.w),
//             Expanded(
//               child: Text(event.venue ?? '',
//                   maxLines: 1, overflow: TextOverflow.ellipsis,
//                   style: TextStyle(fontSize: 11.sp, color: Colors.white.withOpacity(0.8))),
//             ),
//             SizedBox(width: 8.w),
//             Icon(Icons.calendar_today_rounded, size: 11, color: widget.theme.cream),
//             SizedBox(width: 3.w),
//             Text(event.startingDate?.toString().split(' ').first ?? '',
//                 style: TextStyle(fontSize: 11.sp, color: Colors.white.withOpacity(0.8))),
//           ],
//         ),
//       ],
//     );
//   }
// }
//
// // =============================================================================
// // VIDEO BANNER — Fixed (loadingBuilder + proper error)
// // =============================================================================
// class _VideoBanner extends StatefulWidget {
//   final _AppTheme theme;
//   const _VideoBanner({required this.theme});
//
//   @override
//   State<_VideoBanner> createState() => _VideoBannerState();
// }
//
// class _VideoBannerState extends State<_VideoBanner> with SingleTickerProviderStateMixin {
//   late AnimationController _liveCtrl;
//   bool _pressed = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _liveCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))
//       ..repeat(reverse: true);
//   }
//
//   @override
//   void dispose() {
//     _liveCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
//       child: GestureDetector(
//         onTapDown: (_) => setState(() => _pressed = true),
//         onTapUp: (_) => setState(() => _pressed = false),
//         onTapCancel: () => setState(() => _pressed = false),
//         child: AnimatedScale(
//           scale: _pressed ? 0.97 : 1.0,
//           duration: const Duration(milliseconds: 140),
//           child: Container(
//             height: 180.h,
//             decoration: BoxDecoration(
//               color: widget.theme.surface,
//               borderRadius: BorderRadius.circular(22.r),
//               boxShadow: [BoxShadow(color: widget.theme.shadow, blurRadius: 24, offset: const Offset(0, 10))],
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(22.r),
//               child: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   // Actual network image with proper loading state
//                   Image.network(
//                     'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=900&q=80',
//                     fit: BoxFit.contain,
//                     loadingBuilder: (ctx, child, loadingProgress) {
//                       if (loadingProgress == null) return child;
//                       return Container(
//                         color: widget.theme.surfaceWarm,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             CircularProgressIndicator(
//                               strokeWidth: 2.5,
//                               color: widget.theme.accentGold,
//                               value: loadingProgress.expectedTotalBytes != null
//                                   ? loadingProgress.cumulativeBytesLoaded /
//                                   loadingProgress.expectedTotalBytes!
//                                   : null,
//                             ),
//                             SizedBox(height: 10.h),
//                             Text('Loading video...',
//                                 style: TextStyle(fontSize: 11.sp, color: widget.theme.textMuted)),
//                           ],
//                         ),
//                       );
//                     },
//                     errorBuilder: (_, __, ___) => Container(
//                       color: widget.theme.surfaceWarm,
//                       child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
//                         Icon(Icons.videocam_off_rounded, size: 36, color: widget.theme.textMuted),
//                         SizedBox(height: 8.h),
//                         Text('Unable to load', style: TextStyle(fontSize: 11.sp, color: widget.theme.textMuted)),
//                       ]),
//                     ),
//                   ),
//                   // Gradient overlay
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Colors.transparent, Colors.black.withOpacity(0.65)],
//                         stops: const [0.45, 1.0],
//                         begin: Alignment.topCenter, end: Alignment.bottomCenter,
//                       ),
//                     ),
//                   ),
//                   // Play button
//                   Center(
//                     child: AnimatedBuilder(
//                       animation: _liveCtrl,
//                       builder: (_, __) => Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           Container(
//                             width: (66 + 16 * _liveCtrl.value).w,
//                             height: (66 + 16 * _liveCtrl.value).w,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.white.withOpacity(0.05 * (1 - _liveCtrl.value)),
//                               border: Border.all(
//                                 color: Colors.white.withOpacity(0.12 * (1 - _liveCtrl.value)),
//                                 width: 1,
//                               ),
//                             ),
//                           ),
//                           Container(
//                             width: 52.w, height: 52.w,
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.16 + 0.08 * _liveCtrl.value),
//                               shape: BoxShape.circle,
//                               border: Border.all(color: Colors.white.withOpacity(0.55), width: 1.5),
//                             ),
//                             child: const Icon(Icons.play_arrow_rounded, size: 28, color: Colors.white),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // Bottom bar
//                   Positioned(
//                     left: 14.w, right: 14.w, bottom: 14.h,
//                     child: Row(
//                       children: [
//                         AnimatedBuilder(
//                           animation: _liveCtrl,
//                           builder: (_, __) => Container(
//                             padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFCC1A00),
//                               borderRadius: BorderRadius.circular(8.r),
//                             ),
//                             child: Row(mainAxisSize: MainAxisSize.min, children: [
//                               Container(
//                                 width: 6.w, height: 6.w,
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: Colors.white.withOpacity(0.4 + 0.6 * _liveCtrl.value),
//                                 ),
//                               ),
//                               SizedBox(width: 5.w),
//                               Text('LIVE',
//                                   style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800,
//                                       color: Colors.white, letterSpacing: 1)),
//                             ]),
//                           ),
//                         ),
//                         SizedBox(width: 10.w),
//                         Expanded(
//                           child: Text('Expo 2026 Live Coverage',
//                               style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700,
//                                   color: Colors.white)),
//                         ),
//                         Container(
//                           padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.3),
//                             borderRadius: BorderRadius.circular(8.r),
//                           ),
//                           child: Row(children: [
//                             Icon(Icons.remove_red_eye_outlined, size: 11, color: Colors.white70),
//                             SizedBox(width: 4.w),
//                             Text('12.4K',
//                                 style: TextStyle(fontSize: 10.sp, color: Colors.white70)),
//                           ]),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // GENERIC HORIZONTAL EVENT SECTION (Trending / Upcoming)
// // =============================================================================
// class _HorizontalEventSection extends StatelessWidget {
//   final String title;
//   final String badge;
//   final Color badgeColor;
//   final List<Exhibition> events;
//   final _AppTheme theme;
//   final double cardHeight;
//   final double imageHeight;
//   final double cardWidth; // fraction of screen width
//   final void Function(Exhibition) onTap;
//   final VoidCallback onViewAll;
//
//   const _HorizontalEventSection({
//     required this.title, required this.badge, required this.badgeColor,
//     required this.events, required this.theme,
//     required this.cardHeight, required this.imageHeight, required this.cardWidth,
//     required this.onTap, required this.onViewAll,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _SectionHeader(title: title, theme: theme, onTap: onViewAll),
//         SizedBox(height: 16.h),
//         SizedBox(
//           height: cardHeight,
//           child: ListView.separated(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: events.take(5).length,
//             separatorBuilder: (_, __) => SizedBox(width: 14.w),
//             itemBuilder: (ctx, i) => _EventCard(
//               event: events[i], theme: theme, badge: badge, badgeColor: badgeColor,
//               imageHeight: imageHeight, cardWidth: cardWidth, onTap: () => onTap(events[i]),
//             ),
//           ),
//         ),
//         SizedBox(height: 10.h),
//       ],
//     );
//   }
// }
//
// class _EventCard extends StatefulWidget {
//   final Exhibition event;
//   final _AppTheme theme;
//   final String badge;
//   final Color badgeColor;
//   final double imageHeight;
//   final double cardWidth;
//   final VoidCallback onTap;
//
//   const _EventCard({
//     required this.event, required this.theme, required this.badge,
//     required this.badgeColor, required this.imageHeight,
//     required this.cardWidth, required this.onTap,
//   });
//
//   @override
//   State<_EventCard> createState() => _EventCardState();
// }
//
// class _EventCardState extends State<_EventCard> with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(vsync: this,
//         duration: const Duration(milliseconds: 120),
//         reverseDuration: const Duration(milliseconds: 200));
//     _scale = Tween<double>(begin: 1.0, end: 0.96)
//         .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//   }
//
//   @override
//   void dispose() { _ctrl.dispose(); super.dispose(); }
//
//   @override
//   Widget build(BuildContext context) {
//     final w = MediaQuery.of(context).size.width * widget.cardWidth;
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           width: w,
//           decoration: BoxDecoration(
//             color: widget.theme.cardBg,
//             borderRadius: BorderRadius.circular(22.r),
//             border: Border.all(color: widget.theme.border, width: 1),
//             boxShadow: [BoxShadow(color: widget.theme.shadow, blurRadius: 20, offset: const Offset(0, 10))],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
//                 child: Stack(
//                   children: [
//                     Image.network(
//                       widget.event.exhibitionUrl ?? '',
//                       height: widget.imageHeight, width: w, fit: BoxFit.contain,
//                       loadingBuilder: (_, child, p) => p == null ? child : Container(
//                           height: widget.imageHeight, color: widget.theme.surfaceWarm,
//                           child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: widget.theme.accentGold))),
//                       errorBuilder: (_, __, ___) => Container(height: widget.imageHeight, color: widget.theme.surfaceWarm,
//                           child: Center(child: Icon(Icons.image_outlined, color: widget.theme.textMuted, size: 40))),
//                     ),
//                     Container(
//                       height: widget.imageHeight,
//                       decoration: BoxDecoration(gradient: LinearGradient(
//                           colors: [Colors.transparent, Colors.black.withOpacity(0.44)],
//                           stops: const [0.6, 1.0], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
//                     ),
//                     Positioned(top: 12.h, right: 12.w,
//                       child: Container(
//                         width: 30.w, height: 30.w,
//                         decoration: BoxDecoration(color: Colors.black.withOpacity(0.28), shape: BoxShape.circle),
//                         child: LargeBookmarkButton(exhibitionId: widget.event.id ?? ''),
//                       ),
//                     ),
//                     Positioned(bottom: 11.h, left: 11.w,
//                       child: Container(
//                         padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
//                         decoration: BoxDecoration(color: widget.badgeColor, borderRadius: BorderRadius.circular(8.r)),
//                         child: Text(widget.badge, style: TextStyle(fontSize: 8.5.sp, fontWeight: FontWeight.w800,
//                             color: Colors.white, letterSpacing: 0.8)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsets.all(12.w),
//                 child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   Text(widget.event.exhibitionName ?? '',
//                       maxLines: 1, overflow: TextOverflow.ellipsis,
//                       style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700, color: widget.theme.textMain)),
//                   SizedBox(height: 5.h),
//                   Row(children: [
//                     Icon(Icons.location_on_outlined, size: 11, color: widget.theme.textSecondary),
//                     SizedBox(width: 3.w),
//                     Expanded(child: Text(widget.event.venue ?? '',
//                         maxLines: 1, overflow: TextOverflow.ellipsis,
//                         style: TextStyle(fontSize: 10.5.sp, color: widget.theme.textSecondary))),
//                   ]),
//                 ]),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // PREVIOUS EXHIBITIONS — Compact list style with date chip
// // =============================================================================
// class _PreviousExhibitionsSection extends StatelessWidget {
//   final List<Exhibition> events;
//   final _AppTheme theme;
//   final void Function(Exhibition) onTap;
//   final VoidCallback onViewAll;
//
//   const _PreviousExhibitionsSection({
//     required this.events, required this.theme,
//     required this.onTap, required this.onViewAll,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _SectionHeader(
//           title: 'Previous Exhibitions',
//           theme: theme,
//           buttonLabel: 'See All',
//           onTap: onViewAll,
//           prefixIcon: Icons.history_rounded,
//         ),
//         SizedBox(height: 14.h),
//         SizedBox(
//           height: 140.h,
//           child: ListView.separated(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: events.take(5).length,
//             separatorBuilder: (_, __) => SizedBox(width: 12.w),
//             itemBuilder: (_, i) => _PreviousCard(
//               event: events[i], theme: theme, onTap: () => onTap(events[i]),
//             ),
//           ),
//         ),
//         SizedBox(height: 10.h),
//       ],
//     );
//   }
// }
//
// class _PreviousCard extends StatefulWidget {
//   final Exhibition event;
//   final _AppTheme theme;
//   final VoidCallback onTap;
//   const _PreviousCard({required this.event, required this.theme, required this.onTap});
//
//   @override
//   State<_PreviousCard> createState() => _PreviousCardState();
// }
//
// class _PreviousCardState extends State<_PreviousCard> with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120),
//         reverseDuration: const Duration(milliseconds: 200));
//     _scale = Tween<double>(begin: 1.0, end: 0.95)
//         .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//   }
//
//   @override
//   void dispose() { _ctrl.dispose(); super.dispose(); }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           width: 260.w,
//           decoration: BoxDecoration(
//             color: widget.theme.cardBg,
//             borderRadius: BorderRadius.circular(16.r),
//             border: Border.all(color: widget.theme.border, width: 1),
//             boxShadow: [BoxShadow(color: widget.theme.shadow, blurRadius: 12, offset: const Offset(0, 5))],
//           ),
//           child: Row(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.horizontal(left: Radius.circular(16.r)),
//                 child: Image.network(
//                   widget.event.exhibitionUrl ?? '',
//                   width: 100.w, height: 140.h, fit: BoxFit.contain,
//                   loadingBuilder: (_, child, p) => p == null ? child : Container(
//                       width: 100.w, height: 140.h, color: widget.theme.surfaceWarm,
//                       child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: widget.theme.accentGold))),
//                   errorBuilder: (_, __, ___) => Container(
//                       width: 100.w, height: 140.h, color: widget.theme.surfaceWarm,
//                       child: Center(child: Icon(Icons.image_outlined, color: widget.theme.textMuted, size: 30))),
//                 ),
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: EdgeInsets.all(12.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Container(
//                         padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
//                         decoration: BoxDecoration(
//                           color: widget.theme.textMuted.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(6.r),
//                         ),
//                         child: Text('PAST EVENT',
//                             style: TextStyle(fontSize: 7.5.sp, fontWeight: FontWeight.w700,
//                                 color: widget.theme.textMuted, letterSpacing: 0.8)),
//                       ),
//                       SizedBox(height: 7.h),
//                       Text(widget.event.exhibitionName ?? '',
//                           maxLines: 2, overflow: TextOverflow.ellipsis,
//                           style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w700,
//                               color: widget.theme.textMain, height: 1.3)),
//                       SizedBox(height: 7.h),
//                       Row(children: [
//                         Icon(Icons.location_on_outlined, size: 10, color: widget.theme.textSecondary),
//                         SizedBox(width: 3.w),
//                         Expanded(child: Text(widget.event.venue ?? '',
//                             maxLines: 1, overflow: TextOverflow.ellipsis,
//                             style: TextStyle(fontSize: 10.sp, color: widget.theme.textSecondary))),
//                       ]),
//                       SizedBox(height: 5.h),
//                       Row(children: [
//                         Icon(Icons.calendar_today_rounded, size: 10, color: widget.theme.accentGold),
//                         SizedBox(width: 3.w),
//                         Text(widget.event.endingDate?.toString().split(' ').first ?? '',
//                             style: TextStyle(fontSize: 10.sp, color: widget.theme.textSecondary)),
//                       ]),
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
// // =============================================================================
// // SHOWS SECTION — as requested, with full data display
// // =============================================================================
// class _ShowsSection extends StatelessWidget {
//   final _AppTheme theme;
//   const _ShowsSection({required this.theme});
//
//   static const _shows = [
//     _ShowData(title: 'Autumn Art Gala', venue: 'City Exhibition Hall',
//         date: 'Mar 5, 2026', time: '10:00 AM', color: Color(0xFF0D4494),
//         imageUrl: 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&q=80'),
//     _ShowData(title: 'Innovation Expo', venue: 'Tech Convention Centre',
//         date: 'Mar 12, 2026', time: '9:00 AM', color: Color(0xFF0D2B52),
//         imageUrl: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=400&q=80'),
//     _ShowData(title: 'Craft & Culture Fair', venue: 'Heritage Grounds',
//         date: 'Mar 20, 2026', time: '11:00 AM', color: Color(0xFF6B4530),
//         imageUrl: 'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=400&q=80'),
//     _ShowData(title: 'Photography Showcase', venue: 'Modern Art Museum',
//         date: 'Apr 2, 2026', time: '10:30 AM', color: Color(0xFF1A3A2A),
//         imageUrl: 'https://images.unsplash.com/photo-1471341971476-ae15ff5dd4ea?w=400&q=80'),
//     _ShowData(title: 'Design Week 2026', venue: 'International Centre',
//         date: 'Apr 15, 2026', time: '9:30 AM', color: Color(0xFF4A2020),
//         imageUrl: 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=400&q=80'),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _SectionHeader(
//           title: 'Shows',
//           theme: theme,
//           buttonLabel: 'See All',
//           onTap: () {},
//           prefixIcon: Icons.theater_comedy_rounded,
//         ),
//         SizedBox(height: 14.h),
//         SizedBox(
//           height: 148.h,
//           child: ListView.separated(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: _shows.length,
//             separatorBuilder: (_, __) => SizedBox(width: 12.w),
//             itemBuilder: (_, i) => _ShowCard(show: _shows[i], theme: theme),
//           ),
//         ),
//         SizedBox(height: 10.h),
//       ],
//     );
//   }
// }
//
// class _ShowCard extends StatefulWidget {
//   final _ShowData show;
//   final _AppTheme theme;
//   const _ShowCard({required this.show, required this.theme});
//
//   @override
//   State<_ShowCard> createState() => _ShowCardState();
// }
//
// class _ShowCardState extends State<_ShowCard> with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _scale;
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120),
//         reverseDuration: const Duration(milliseconds: 200));
//     _scale = Tween<double>(begin: 1.0, end: 0.94)
//         .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
//   }
//
//   @override
//   void dispose() { _ctrl.dispose(); super.dispose(); }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) => _ctrl.reverse(),
//       onTapCancel: () => _ctrl.reverse(),
//       child: AnimatedBuilder(
//         animation: _scale,
//         builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
//         child: Container(
//           width: 175.w,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(18.r),
//             boxShadow: [BoxShadow(color: widget.theme.shadow, blurRadius: 16, offset: const Offset(0, 8))],
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(18.r),
//             child: Stack(
//               children: [
//                 // Background image
//                 widget.show.imageUrl != null
//                     ? Image.network(
//                   widget.show.imageUrl!,
//                   height: 148.h, width: 175.w, fit: BoxFit.contain,
//                   loadingBuilder: (_, child, p) => p == null ? child : Container(
//                       height: 148.h, color: widget.show.color.withOpacity(0.3),
//                       child: Center(child: CircularProgressIndicator(strokeWidth: 2,
//                           color: Colors.white.withOpacity(0.5)))),
//                   errorBuilder: (_, __, ___) => Container(
//                     height: 148.h,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [widget.show.color, widget.show.color.withOpacity(0.7)],
//                         begin: Alignment.topLeft, end: Alignment.bottomRight,
//                       ),
//                     ),
//                   ),
//                 )
//                     : Container(
//                   height: 148.h,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [widget.show.color, widget.show.color.withOpacity(0.7)],
//                       begin: Alignment.topLeft, end: Alignment.bottomRight,
//                     ),
//                   ),
//                 ),
//                 // Gradient overlay
//                 Container(
//                   height: 148.h,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [widget.show.color.withOpacity(0.1), widget.show.color.withOpacity(0.88)],
//                       stops: const [0.25, 1.0],
//                       begin: Alignment.topCenter, end: Alignment.bottomCenter,
//                     ),
//                   ),
//                 ),
//                 // Time chip top-right
//                 Positioned(
//                   top: 10.h, right: 10.w,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.35),
//                       borderRadius: BorderRadius.circular(8.r),
//                     ),
//                     child: Text(widget.show.time,
//                         style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w700,
//                             color: Colors.white, letterSpacing: 0.3)),
//                   ),
//                 ),
//                 // Bottom content
//                 Positioned(
//                   left: 12.w, right: 12.w, bottom: 12.h,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(widget.show.title,
//                           maxLines: 2, overflow: TextOverflow.ellipsis,
//                           style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w700,
//                               color: Colors.white, height: 1.25)),
//                       SizedBox(height: 6.h),
//                       Row(children: [
//                         Icon(Icons.location_on_outlined, size: 10, color: Colors.white70),
//                         SizedBox(width: 3.w),
//                         Expanded(child: Text(widget.show.venue,
//                             maxLines: 1, overflow: TextOverflow.ellipsis,
//                             style: TextStyle(fontSize: 9.5.sp, color: Colors.white70))),
//                       ]),
//                       SizedBox(height: 4.h),
//                       Row(children: [
//                         Icon(Icons.calendar_today_rounded, size: 10, color: Colors.white70),
//                         SizedBox(width: 3.w),
//                         Text(widget.show.date,
//                             style: TextStyle(fontSize: 9.5.sp, color: Colors.white70)),
//                       ]),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // PROMO BANNER
// // =============================================================================
// class _PromoBanner extends StatelessWidget {
//   final _AppTheme theme;
//   const _PromoBanner({required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
//       child: Container(
//         padding: EdgeInsets.all(22.w),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xFF1A3A2A), Color(0xFF0F2318)],
//             begin: Alignment.topLeft, end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(22.r),
//           boxShadow: [
//             BoxShadow(color: theme.primary.withOpacity(0.35), blurRadius: 24, offset: const Offset(0, 12)),
//           ],
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
//                     decoration: BoxDecoration(
//                       color: theme.accentGold.withOpacity(0.18),
//                       borderRadius: BorderRadius.circular(6.r),
//                       border: Border.all(color: theme.accentGold.withOpacity(0.35), width: 1),
//                     ),
//                     child: Text('🎟  EARLY BIRD',
//                         style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800,
//                             color: theme.accentGold, letterSpacing: 1.5)),
//                   ),
//                   SizedBox(height: 10.h),
//                   Text('Get 30% Off on\nPremium Passes',
//                       style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700,
//                           color: Colors.white, height: 1.3)),
//                   SizedBox(height: 14.h),
//                   _AnimatedViewAllBtn(label: 'Book Now', theme: theme, onTap: () {}),
//                 ],
//               ),
//             ),
//             SizedBox(width: 10.w),
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 Container(width: 76.w, height: 76.w,
//                     decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.05), shape: BoxShape.circle)),
//                 Text('30%',
//                     style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w900,
//                         color: theme.accentGold)),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // OFFERS SECTION
// // =============================================================================
// class _OffersSection extends StatelessWidget {
//   final _AppTheme theme;
//   const _OffersSection({required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
//       child: Container(
//         padding: EdgeInsets.all(18.w),
//         decoration: BoxDecoration(
//           color: theme.surface,
//           borderRadius: BorderRadius.circular(20.r),
//           border: Border.all(color: theme.border, width: 1),
//           boxShadow: [BoxShadow(color: theme.shadow, blurRadius: 16, offset: const Offset(0, 6))],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 54.w, height: 54.w,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                     colors: [theme.accentGold, theme.accent],
//                     begin: Alignment.topLeft, end: Alignment.bottomRight),
//                 borderRadius: BorderRadius.circular(16.r),
//               ),
//               child: const Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 26),
//             ),
//             SizedBox(width: 14.w),
//             Expanded(
//               child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                 Text('Exclusive Offers',
//                     style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700, color: theme.textMain)),
//                 SizedBox(height: 4.h),
//                 Text('Unlock benefits with partner exhibitions',
//                     style: TextStyle(fontSize: 12.sp, color: theme.textSecondary)),
//               ]),
//             ),
//             _AnimatedViewAllBtn(label: 'Explore', theme: theme, onTap: () {}),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // NEWS SECTION
// // =============================================================================
// class _NewsSection extends ConsumerWidget {
//   final _AppTheme theme;
//   const _NewsSection({required this.theme});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//
//     final newsState = ref.watch(newsProvider);
//
//     /// LOADING
//     if (newsState.isLoading) {
//       return SizedBox(
//         height: 220.h,
//         child: const Center(
//           child: CircularProgressIndicator(),
//         ),
//       );
//     }
//
//     // /// ERROR
//     // if (newsState.errorMessage != null) {
//     //   return SizedBox(
//     //     height: 120.h,
//     //     child: Center(
//     //       child: Text(
//     //         newsState.errorMessage!,
//     //         style: const TextStyle(
//     //           color: Colors.red,
//     //         ),
//     //       ),
//     //     ),
//     //   );
//     // }
//
//     /// EMPTY
//     if (newsState.newsList.isEmpty) {
//       return SizedBox(
//         height: 120.h,
//         child: Center(
//           child: Text(
//             'No news available',
//             style: TextStyle(
//               color: theme.textSecondary,
//             ),
//           ),
//         ),
//       );
//     }
//
//     return Column(
//       crossAxisAlignment:
//       CrossAxisAlignment.start,
//       children: [
//
//         _SectionHeader(
//           title: 'Latest News',
//           theme: theme,
//           buttonLabel: 'See All',
//           onTap: () {},
//           prefixIcon: Icons.article_rounded,
//         ),
//
//         SizedBox(height: 14.h),
//
//         SizedBox(
//           height: 210.h,
//
//           child: ListView.separated(
//             padding:
//             EdgeInsets.symmetric(horizontal: 20.w),
//
//             scrollDirection: Axis.horizontal,
//
//             itemCount:
//             newsState.newsList.take(5).length,
//
//             separatorBuilder:
//                 (_, __) => SizedBox(width: 12.w),
//
//             itemBuilder: (_, i) {
//
//               final news =
//               newsState.newsList[i];
//
//               return GestureDetector(
//
//                 onTap: () {
//
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) =>
//                           NewsDetailScreen(news),
//                     ),
//                   );
//                 },
//
//                 child: Container(
//                   width: 290.w,
//
//                   decoration: BoxDecoration(
//                     color: theme.cardBg,
//                     borderRadius:
//                     BorderRadius.circular(24.r),
//                   ),
//
//                   child: Column(
//                     crossAxisAlignment:
//                     CrossAxisAlignment.start,
//
//                     children: [
//
//                       /// IMAGE
//                       ClipRRect(
//                         borderRadius:
//                         BorderRadius.vertical(
//                           top: Radius.circular(24.r),
//                         ),
//
//                         child: Image.network(
//
//                           news.image ?? '',
//
//                           height: 120.h,
//                           width: 290.w,
//
//                           fit: BoxFit.cover,
//
//                           errorBuilder:
//                               (_, __, ___) {
//
//                             return Container(
//                               height: 120.h,
//                               color: theme.surfaceWarm,
//
//                               child: Center(
//                                 child: Icon(
//                                   Icons.image,
//                                   color:
//                                   theme.textMuted,
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//
//                       Padding(
//                         padding:
//                         EdgeInsets.all(14.w),
//
//                         child: Column(
//                           crossAxisAlignment:
//                           CrossAxisAlignment.start,
//
//                           children: [
//
//                             Text(
//                               news.title ?? '',
//                               maxLines: 2,
//                               overflow:
//                               TextOverflow.ellipsis,
//
//                               style: TextStyle(
//                                 color:
//                                 theme.textMain,
//                                 fontWeight:
//                                 FontWeight.w700,
//                                 fontSize: 14.sp,
//                               ),
//                             ),
//
//                             SizedBox(height: 8.h),
//
//                             Text(
//                               news.description ?? '',
//                               maxLines: 2,
//                               overflow:
//                               TextOverflow.ellipsis,
//
//                               style: TextStyle(
//                                 color:
//                                 theme.textSecondary,
//                                 fontSize: 11.sp,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // =============================================================================
// // WHY EXHIBIT CARD
// // =============================================================================
// class _WhyExhibitCard extends StatelessWidget {
//   final _AppTheme theme;
//   const _WhyExhibitCard({required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
//       child: Container(
//         padding: EdgeInsets.all(26.w),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xFF1A3A2A), Color(0xFF0F2318)],
//             begin: Alignment.topLeft, end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(26.r),
//           boxShadow: [BoxShadow(color: theme.primary.withOpacity(0.3), blurRadius: 28, offset: const Offset(0, 14))],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
//               decoration: BoxDecoration(
//                 color: theme.accentGold.withOpacity(0.14),
//                 borderRadius: BorderRadius.circular(8.r),
//                 border: Border.all(color: theme.accentGold.withOpacity(0.35), width: 1),
//               ),
//               child: Text('ABOUT ONEXHIB',
//                   style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800,
//                       color: theme.accentGold, letterSpacing: 2)),
//             ),
//             SizedBox(height: 14.h),
//             Text('Discover World-Class Exhibitions',
//                 style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w300,
//                     color: Colors.white, height: 1.25, letterSpacing: -0.3)),
//             SizedBox(height: 12.h),
//             Text('Your centralized platform to discover, explore, and participate in exhibitions worldwide.',
//                 style: TextStyle(fontSize: 13.sp, height: 1.65, color: Colors.white.withOpacity(0.62))),
//             SizedBox(height: 22.h),
//             _AnimatedViewAllBtn(label: 'LEARN MORE', theme: theme,
//                 onTap: () => Navigator.push(context, PageRouteBuilder(
//                   pageBuilder: (_, a, __) => const WhyExhibitDetailScreen(),
//                   transitionsBuilder: (_, anim, __, child) => SlideTransition(
//                     position: Tween(begin: const Offset(1, 0), end: Offset.zero)
//                         .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
//                     child: child,
//                   ),
//                   transitionDuration: const Duration(milliseconds: 350),
//                 ))),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // WARM BOTTOM NAV
// // =============================================================================
// class _WarmBottomNav extends StatelessWidget {
//   final int selectedIndex;
//   final _AppTheme theme;
//   final Function(int) onTap;
//
//   const _WarmBottomNav({required this.selectedIndex, required this.theme, required this.onTap});
//
//   static const _items = [
//     _NavItem(icon: Icons.explore_outlined, active: Icons.explore_rounded, label: 'Explore'),
//     _NavItem(icon: Icons.calendar_today_outlined, active: Icons.calendar_month_rounded, label: 'Events'),
//     _NavItem(icon: Icons.location_on_outlined, active: Icons.location_on_rounded, label: 'Nearby'),
//     _NavItem(icon: Icons.bookmark_border_rounded, active: Icons.bookmark_rounded, label: 'Saved'),
//     _NavItem(icon: Icons.person_outline_rounded, active: Icons.person_rounded, label: 'Profile'),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: theme.surface,
//         border: Border(top: BorderSide(color: theme.border, width: 1)),
//         boxShadow: [BoxShadow(color: theme.shadow, blurRadius: 24, offset: const Offset(0, -6))],
//       ),
//       child: SafeArea(
//         top: false,
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: List.generate(_items.length,
//                     (i) => _WarmNavTile(item: _items[i], selected: selectedIndex == i,
//                     theme: theme, onTap: () => onTap(i))),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _NavItem {
//   final IconData icon, active;
//   final String label;
//   const _NavItem({required this.icon, required this.active, required this.label});
// }
//
// class _WarmNavTile extends StatefulWidget {
//   final _NavItem item;
//   final bool selected;
//   final _AppTheme theme;
//   final VoidCallback onTap;
//   const _WarmNavTile({required this.item, required this.selected, required this.theme, required this.onTap});
//
//   @override
//   State<_WarmNavTile> createState() => _WarmNavTileState();
// }
//
// class _WarmNavTileState extends State<_WarmNavTile> with SingleTickerProviderStateMixin {
//   late AnimationController _bounce;
//   late Animation<double> _bounceAnim;
//
//   @override
//   void initState() {
//     super.initState();
//     _bounce = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
//     _bounceAnim = Tween<double>(begin: 1.0, end: 1.22)
//         .animate(CurvedAnimation(parent: _bounce, curve: Curves.elasticOut));
//   }
//
//   @override
//   void didUpdateWidget(_WarmNavTile old) {
//     super.didUpdateWidget(old);
//     if (widget.selected && !old.selected) _bounce.forward(from: 0);
//   }
//
//   @override
//   void dispose() { _bounce.dispose(); super.dispose(); }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: widget.onTap,
//       behavior: HitTestBehavior.opaque,
//       child: SizedBox(
//         width: 56.w,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic,
//               width: widget.selected ? 48.w : 38.w,
//               height: 34.h,
//               decoration: BoxDecoration(
//                 color: widget.selected ? widget.theme.accent.withOpacity(0.12) : Colors.transparent,
//                 borderRadius: BorderRadius.circular(13.r),
//                 border: widget.selected
//                     ? Border.all(color: widget.theme.accent.withOpacity(0.2), width: 1)
//                     : null,
//               ),
//               child: Center(
//                 child: AnimatedBuilder(
//                   animation: _bounceAnim,
//                   builder: (_, child) => Transform.scale(
//                     scale: widget.selected ? _bounceAnim.value : 1.0,
//                     child: child,
//                   ),
//                   child: Icon(
//                     widget.selected ? widget.item.active : widget.item.icon,
//                     size: 21, color: widget.selected ? widget.theme.accent : widget.theme.textMuted,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 4.h),
//             AnimatedDefaultTextStyle(
//               duration: const Duration(milliseconds: 200),
//               style: TextStyle(
//                 fontSize: 9.5.sp,
//                 fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w500,
//                 color: widget.selected ? widget.theme.accent : widget.theme.textMuted,
//               ),
//               child: Text(widget.item.label),
//             ),
//             SizedBox(height: 3.h),
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 300), curve: Curves.easeOutBack,
//               width: widget.selected ? 5.w : 0,
//               height: widget.selected ? 5.w : 0,
//               decoration: BoxDecoration(color: widget.theme.accent, shape: BoxShape.circle),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // =============================================================================
// // SHIMMER LOADER
// // =============================================================================
// class _ShimmerLoader extends StatelessWidget {
//   final _AppTheme theme;
//   final AnimationController controller;
//   const _ShimmerLoader({required this.theme, required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: controller,
//       builder: (_, __) {
//         final g = LinearGradient(
//           colors: [theme.shimmerBase, theme.shimmerHighlight, theme.shimmerBase],
//           stops: [(controller.value - 0.3).clamp(0.0, 1.0),
//             controller.value.clamp(0.0, 1.0), (controller.value + 0.3).clamp(0.0, 1.0)],
//           begin: Alignment.centerLeft, end: Alignment.centerRight,
//         );
//         return Padding(
//           padding: EdgeInsets.all(20.w),
//           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//             SizedBox(height: 80.h),
//             _sb(40.h, 200.w, g), SizedBox(height: 18.h),
//             _sb(80.h, double.infinity, g), SizedBox(height: 18.h),
//             _sb(200.h, double.infinity, g), SizedBox(height: 18.h),
//             _sb(180.h, double.infinity, g), SizedBox(height: 18.h),
//             _sb(148.h, double.infinity, g),
//           ]),
//         );
//       },
//     );
//   }
//
//   Widget _sb(double h, double w, LinearGradient g) => Container(
//       height: h, width: w,
//       decoration: BoxDecoration(gradient: g, borderRadius: BorderRadius.circular(16.r)));
// }
//
// // =============================================================================
// // SEARCH OVERLAY (unchanged logic, cream styling)
// // =============================================================================
// class _SearchOverlay extends ConsumerWidget {
//   final LayerLink link;
//   final WidgetRef ref;
//   final _AppTheme theme;
//   final void Function(String type, Map<String, dynamic> item) onTap;
//   final VoidCallback onClose;
//
//   const _SearchOverlay({
//     required this.link, required this.ref, required this.theme,
//     required this.onTap, required this.onClose,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final searchState = ref.watch(searchProvider);
//     final sw = MediaQuery.of(context).size.width;
//
//     return GestureDetector(
//       onTap: onClose, behavior: HitTestBehavior.translucent,
//       child: Stack(children: [
//         CompositedTransformFollower(
//           link: link, showWhenUnlinked: false, offset: Offset(0, 56.h),
//           child: GestureDetector(
//             onTap: () {},
//             child: Material(
//               color: Colors.transparent,
//               child: Container(
//                 width: sw - 40.w,
//                 constraints: BoxConstraints(maxHeight: 400.h),
//                 decoration: BoxDecoration(
//                   color: theme.surface,
//                   borderRadius: BorderRadius.circular(20.r),
//                   border: Border.all(color: theme.border),
//                   boxShadow: [BoxShadow(color: theme.shadow, blurRadius: 32, offset: const Offset(0, 12))],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(20.r),
//                   child: _buildBody(searchState),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }
//
//   Widget _buildBody(SearchState state) {
//     if (state.isLoading) {
//       return Padding(padding: EdgeInsets.symmetric(vertical: 32.h),
//           child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: theme.accent)));
//     }
//     if (state.error != null) {
//       return Padding(padding: EdgeInsets.all(16.w),
//           child: Row(children: [
//             Icon(Icons.wifi_off_rounded, size: 16, color: theme.textSecondary),
//             SizedBox(width: 8.w),
//             Text('Could not connect. Try again.',
//                 style: TextStyle(fontSize: 12.sp, color: theme.textSecondary)),
//           ]));
//     }
//     if (state.result == null || state.result!.isEmpty) {
//       return Padding(padding: EdgeInsets.all(16.w),
//           child: Row(children: [
//             Icon(Icons.search_off_rounded, size: 16, color: theme.textSecondary),
//             SizedBox(width: 8.w),
//             Expanded(child: Text('No results found for "${state.query}"',
//                 style: TextStyle(fontSize: 12.sp, color: theme.textSecondary))),
//           ]));
//     }
//
//     final rows = <Widget>[];
//     if (state.result!.exhibitions.isNotEmpty) {
//       rows.add(_SearchHeader(icon: Icons.event_rounded, label: 'Exhibitions',
//           count: state.result!.exhibitions.length, theme: theme));
//       for (final ex in state.result!.exhibitions) {
//         rows.add(_SearchRow(item: ex, type: 'exhibition', theme: theme, onTap: () => onTap('exhibition', ex)));
//       }
//     }
//     if (state.result!.companies.isNotEmpty) {
//       rows.add(_SearchHeader(icon: Icons.business_rounded, label: 'Companies',
//           count: state.result!.companies.length, theme: theme));
//       for (final co in state.result!.companies) {
//         rows.add(_SearchRow(item: co, type: 'company', theme: theme, onTap: () => onTap('company', co)));
//       }
//     }
//     if (state.result!.products.isNotEmpty) {
//       rows.add(_SearchHeader(icon: Icons.inventory_2_rounded, label: 'Products',
//           count: state.result!.products.length, theme: theme));
//       for (final pr in state.result!.products) {
//         rows.add(_SearchRow(item: pr, type: 'product', theme: theme, onTap: () => onTap('product', pr)));
//       }
//     }
//     return ListView.builder(shrinkWrap: true, physics: const BouncingScrollPhysics(),
//         padding: EdgeInsets.symmetric(vertical: 6.h),
//         itemCount: rows.length, itemBuilder: (_, i) => rows[i]);
//   }
// }
//
// class _SearchHeader extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final int count;
//   final _AppTheme theme;
//   const _SearchHeader({required this.icon, required this.label, required this.count, required this.theme});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, 8.h),
//       color: theme.surfaceWarm,
//       child: Row(children: [
//         Icon(icon, size: 12.sp, color: theme.accent),
//         SizedBox(width: 6.w),
//         Text(label.toUpperCase(), style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800,
//             color: theme.accent, letterSpacing: 1.2)),
//         const Spacer(),
//         Text('$count found', style: TextStyle(fontSize: 9.sp, color: theme.textSecondary)),
//       ]),
//     );
//   }
// }
//
// class _SearchRow extends StatelessWidget {
//   final Map<String, dynamic> item;
//   final String type;
//   final _AppTheme theme;
//   final VoidCallback onTap;
//   const _SearchRow({required this.item, required this.type, required this.theme, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     String name, sub, imageUrl;
//     IconData icon;
//     Color iconColor;
//
//     switch (type) {
//       case 'exhibition':
//         name = item['exhibition_name'] ?? 'Unknown';
//         sub = [item['venue'] ?? '', item['city'] ?? ''].where((e) => e.isNotEmpty).join(', ');
//         imageUrl = item['exhibtion_url'] ?? '';
//         icon = Icons.event_rounded; iconColor = theme.accent;
//         break;
//       case 'company':
//         name = item['name'] ?? item['company_name'] ?? 'Unknown';
//         sub = item['address'] ?? '';
//         imageUrl = item['company_url'] ?? '';
//         icon = Icons.business_rounded; iconColor = theme.primaryLight;
//         break;
//       default:
//         name = item['name'] ?? item['product_name'] ?? 'Unknown';
//         sub = item['price'] != null ? '₹${item['price']}' : '';
//         imageUrl = item['product_url'] ?? '';
//         icon = Icons.inventory_2_rounded; iconColor = theme.textMuted;
//     }
//
//     return InkWell(
//       onTap: onTap,
//       splashColor: theme.accent.withOpacity(0.05),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//         child: Row(children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(10.r),
//             child: imageUrl.isNotEmpty
//                 ? Image.network(imageUrl, width: 44.w, height: 44.w, fit: BoxFit.contain,
//                 errorBuilder: (_, __, ___) => _placeholder(icon, iconColor))
//                 : _placeholder(icon, iconColor),
//           ),
//           SizedBox(width: 12.w),
//           Expanded(
//             child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//               Text(name, maxLines: 1, overflow: TextOverflow.ellipsis,
//                   style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600, color: theme.textMain)),
//               if (sub.isNotEmpty) ...[
//                 SizedBox(height: 3.h),
//                 Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis,
//                     style: TextStyle(fontSize: 10.sp, color: theme.textSecondary)),
//               ],
//             ]),
//           ),
//           SizedBox(width: 6.w),
//           Icon(Icons.arrow_forward_ios_rounded, size: 11.sp, color: theme.textSecondary),
//         ]),
//       ),
//     );
//   }
//
//   Widget _placeholder(IconData icon, Color color) => Container(
//       width: 44.w, height: 44.w,
//       decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(10.r)),
//       child: Icon(icon, size: 20, color: color.withOpacity(0.4)));
// }
//
//
//
//
//
//
//
// class PremiumAdvertisementVideo
//     extends StatefulWidget {
//
//   final _AppTheme theme;
//
//   const PremiumAdvertisementVideo({
//     super.key,
//     required this.theme,
//   });
//
//   @override
//   State<PremiumAdvertisementVideo>
//   createState() =>
//       _PremiumAdvertisementVideoState();
// }
//
// class _PremiumAdvertisementVideoState
//     extends State<PremiumAdvertisementVideo> {
//
//   late VideoPlayerController controller;
//
//   bool initialized = false;
//
//   bool alreadyPlayed = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     controller =
//         VideoPlayerController.networkUrl(
//           Uri.parse(
//             'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
//           ),
//         );
//
//     initializeVideo();
//   }
//
//   Future<void> initializeVideo() async {
//
//     await controller.initialize();
//
//     await controller.setVolume(0);
//
//     initialized = true;
//
//     setState(() {});
//   }
//
//   Future<void> playVideo() async {
//
//     if (alreadyPlayed) return;
//
//     alreadyPlayed = true;
//
//     await controller.play();
//
//     await Future.delayed(
//       const Duration(seconds: 3),
//     );
//
//     if (mounted) {
//       await controller.pause();
//     }
//   }
//
//   @override
//   void dispose() {
//     controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     if (!initialized) {
//       return const SizedBox.shrink();
//     }
//
//     return VisibilityDetector(
//
//       key: const Key('premium-video'),
//
//       onVisibilityChanged: (info) {
//
//         /// PLAY WHEN 60% VISIBLE
//         if (info.visibleFraction > 0.6) {
//           playVideo();
//         }
//       },
//
//       child: GestureDetector(
//
//         onTap: () {
//
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) =>
//               const AdvertisementDetailScreen(),
//             ),
//           );
//         },
//
//         child: Container(
//           height: 240.h,
//           margin:
//           EdgeInsets.symmetric(horizontal: 20.w),
//
//           decoration: BoxDecoration(
//             borderRadius:
//             BorderRadius.circular(30.r),
//           ),
//
//           child: ClipRRect(
//             borderRadius:
//             BorderRadius.circular(30.r),
//
//             child: Stack(
//               fit: StackFit.expand,
//
//               children: [
//
//                 /// VIDEO
//                 FittedBox(
//                   fit: BoxFit.cover,
//
//                   child: SizedBox(
//                     width:
//                     controller.value.size.width,
//
//                     height: controller.value.size.height,
//
//                     child: VideoPlayer(controller),
//                   ),
//                 ),
//
//                 /// OVERLAY
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withOpacity(
//                           0.85,
//                         ),
//                       ],
//
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                     ),
//                   ),
//                 ),
//
//                 Positioned(
//                   left: 22.w,
//                   bottom: 24.h,
//
//                   child: Column(
//                     crossAxisAlignment:
//                     CrossAxisAlignment.start,
//
//                     children: [
//
//                       Text(
//                         'DUBAI EXPO 2026',
//                         style: TextStyle(
//                           color:
//                           widget.theme.accentGold,
//                           fontWeight:
//                           FontWeight.w700,
//                           letterSpacing: 2,
//                         ),
//                       ),
//
//                       SizedBox(height: 8.h),
//
//                       Text(
//                         'Experience Global\nBusiness Exhibitions',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 24.sp,
//                           fontWeight:
//                           FontWeight.w800,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//
// class AdvertisementDetailScreen extends StatelessWidget {
//   const AdvertisementDetailScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: const Color(0xFF14110F),
//
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF14110F),
//         elevation: 0,
//       ),
//
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//
//         child: Column(
//           crossAxisAlignment:
//           CrossAxisAlignment.start,
//
//           children: [
//
//             Text(
//               'Dubai Expo 2026',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 30.sp,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//
//             SizedBox(height: 20.h),
//
//             Text(
//               'Experience one of the world’s largest global business exhibitions with technology, innovation, AI, robotics, startups, and international networking opportunities.',
//               style: TextStyle(
//                 color: Colors.white70,
//                 fontSize: 15.sp,
//                 height: 1.7,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }









///////////////below is codex code

class _AppTheme {
  final bool isDark;
  const _AppTheme(this.isDark);

  // Backgrounds
  Color get bg =>
      isDark ? const Color(0xFF0B0B0B) : const Color(0xFFF8F8FA);

  Color get surface =>
      isDark ? const Color(0xFF171717) : Colors.white;

  Color get surfaceElevated =>
      isDark ? const Color(0xFF1F1F1F) : Colors.white;

  Color get cardBg =>
      isDark ? const Color(0xFF1A1A1A) : Colors.white;

  // Brand Colors
  Color get primary => AppThemeColors.primary;

  Color get accent => const Color(0xFFE94B4B);

  Color get accentGold => const Color(0xFFD4A017);

  Color get accentGoldLight => const Color(0xFFFFD86B);

  Color get sage => const Color(0xFF57B894);

  // Text Colors
  Color get textMain =>
      isDark ? Colors.white : const Color(0xFF181818);

  Color get textSecondary =>
      isDark ? const Color(0xFFB5B5B5) : const Color(0xFF666666);

  Color get textMuted =>
      isDark ? const Color(0xFF777777) : const Color(0xFF999999);

  // Borders
  Color get border =>
      isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE8E8E8);

  Color get divider =>
      isDark ? const Color(0xFF222222) : const Color(0xFFF2F2F2);

  // Shadows
  Color get shadow => Colors.black.withOpacity(.08);

  Color get shadowMd => Colors.black.withOpacity(.14);

  // Highlight Colors
  Color get trendingColor => const Color(0xFFE94B4B);

  Color get upcomingColor => const Color(0xFF4CAF50);

  Color get previousColor => const Color(0xFFFF9800);
}


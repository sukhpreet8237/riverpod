// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:riverpod_sm_practise/core/network/image_builder.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/core/widgets/exhibiton_side_menu.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/company_list_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_detail_viewmodel.dart';
//
// class ExhibitionDetailScreen extends ConsumerWidget {
//   final String exhibitionId;
//   final Exhibition event;
//
//   const ExhibitionDetailScreen({
//     super.key,
//     required this.exhibitionId,
//     required this.event,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final detailState = ref.watch(exhibitionDetailProvider(exhibitionId));
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         title: const Text("Exhibition Details"),
//         backgroundColor: AppColors.primary,
//         elevation: 0,
//       ),
//       drawer: ExhibitionSideMenu(
//         layoutUrl: event.layoutUrl ?? "",
//       ),
//       body: detailState.when(
//         data: (exhibition) {
//           return SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 /// 🔹 Exhibition Banner
//                 AspectRatio(
//                   aspectRatio: 4 / 3,
//                   child: ApiImage(
//                     imageUrl: event.exhibitionUrl ?? "",
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//
//                 /// 🔹 Main Content Card
//                 Container(
//                   transform: Matrix4.translationValues(0, -20, 0),
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: const BorderRadius.vertical(
//                       top: Radius.circular(24),
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.08),
//                         blurRadius: 12,
//                         offset: const Offset(0, -4),
//                       )
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       /// 🔹 Title
//                       Text(
//                         exhibition.exhibitionName,
//                         style: const TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.textDark,
//                         ),
//                       ),
//
//                       const SizedBox(height: 12),
//
//                       /// 🔹 Info Bullets
//                       _infoRow(
//                         Icons.calendar_today,
//                         "${DateFormat.yMMMd().format(exhibition.startingDate)}"
//                             " - ${DateFormat.yMMMd().format(exhibition.endingDate)}",
//                       ),
//
//                       const SizedBox(height: 6),
//
//                       _infoRow(
//                         Icons.location_on,
//                         "${exhibition.venue}, ${exhibition.exhibitionAddress}",
//                       ),
//
//                       const SizedBox(height: 20),
//
//                       /// 🔹 About Section
//                       _sectionTitle("About Exhibition"),
//                       const SizedBox(height: 8),
//                       Text(
//                         exhibition.aboutExhibition,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           height: 1.6,
//                           color: AppColors.textLight,
//                         ),
//                       ),
//
//                       const SizedBox(height: 24),
//
//                       /// 🔹 Companies Section
//                     //  _sectionTitle("Participating Companies"),
//                       const SizedBox(height: 12),
//                       CompanyListSection(exhibitionId: exhibition.id),
//
//                       const SizedBox(height: 32),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (err, _) => _errorState(err),
//       ),
//     );
//   }
//
//   /// 🔹 Reusable Info Row (Icon + Text)
//   Widget _infoRow(IconData icon, String text) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 18, color: AppColors.secondary),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             text,
//             style: const TextStyle(
//               fontSize: 14,
//               color: AppColors.textDark,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// 🔹 Section Title
//   Widget _sectionTitle(String title) {
//     return Text(
//       title,
//       style: const TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.w600,
//         color: AppColors.primary,
//       ),
//     );
//   }
//
//   /// 🔹 Error UI
//   Widget _errorState(Object err) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error_outline, size: 64, color: Colors.red),
//             const SizedBox(height: 16),
//             const Text(
//               "Something went wrong",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "$err",
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.red),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:riverpod_sm_practise/core/network/image_builder.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/core/widgets/exhibiton_side_menu.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/company_list_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_detail_viewmodel.dart';
//
// class ExhibitionDetailScreen extends ConsumerWidget {
//   final String exhibitionId;
//   final Exhibition event;
//
//   const ExhibitionDetailScreen({
//     super.key,
//     required this.exhibitionId,
//     required this.event,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(exhibitionDetailProvider(exhibitionId));
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       drawer: state.maybeWhen(
//         data: (exhibition) =>
//             ExhibitionSideMenu(exhibition: exhibition),
//         orElse: () => null,
//       ),
//       body: state.when(
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (e, _) => _errorState(e),
//         data: (exhibition) {
//           return CustomScrollView(
//             slivers: [
//
//               // ================= HERO =================
//               SliverAppBar(
//                 expandedHeight: 260,
//                 pinned: true,
//                 backgroundColor: AppColors.primary,
//                 title: const Text("Exhibition Details"),
//                 flexibleSpace: FlexibleSpaceBar(
//                   background: Stack(
//                     fit: StackFit.expand,
//                     children: [
//                       ApiImage(
//                         imageUrl: exhibition.exhibitionUrl ?? "",
//                         fit: BoxFit.cover,
//                       ),
//                       Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             begin: Alignment.topCenter,
//                             end: Alignment.bottomCenter,
//                             colors: [
//                               Colors.black.withOpacity(0.3),
//                               Colors.black.withOpacity(0.7),
//                             ],
//                           ),
//                         ),
//                       ),
//                       Positioned(
//                         bottom: 20,
//                         left: 16,
//                         right: 16,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             _statusChip(exhibition),
//                             const SizedBox(height: 8),
//                             Text(
//                               exhibition.exhibitionName,
//                               style: const TextStyle(
//                                 fontSize: 26,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               // ================= CONTENT =================
//               SliverToBoxAdapter(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       _infoCard(
//                         icon: Icons.calendar_today,
//                         title: "Dates",
//                         value:
//                         "${DateFormat.yMMMd().format(exhibition.startingDate)} - "
//                             "${DateFormat.yMMMd().format(exhibition.endingDate)}",
//                       ),
//
//                       _infoCard(
//                         icon: Icons.location_on,
//                         title: "Venue",
//                         value:
//                         "${exhibition.venue}\n${exhibition.exhibitionAddress}",
//                       ),
//
//                       _section("About Exhibition"),
//                       _paragraph(exhibition.aboutExhibition),
//
//                       // ================= COMPANY LIST (RESTORED) =================
//                       _section("Participating Companies"),
//                       CompanyListSection(exhibitionId: exhibition.id),
//
//                       // if (exhibition.speakers != null) ...[
//                       //   _section("Speakers"),
//                       //   _paragraph(exhibition.speakers!),
//                       // ],
//                       //
//                       // if (exhibition.session != null) ...[
//                       //   _section("Sessions"),
//                       //   _paragraph(exhibition.session!),
//                       // ],
//                       //
//                       // if (exhibition.sponsor != null) ...[
//                       //   _section("Sponsor"),
//                       //   _paragraph(exhibition.sponsor!),
//                       // ],
//
//                       SizedBox(height: 40.h),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   // ================= HELPERS =================
//
//   Widget _statusChip(Exhibition exhibition) {
//     final now = DateTime.now();
//     final status =
//     now.isBefore(exhibition.startingDate)
//         ? "UPCOMING"
//         : now.isAfter(exhibition.endingDate)
//         ? "ENDED"
//         : "LIVE";
//
//     final color = status == "LIVE"
//         ? AppColors.secondary
//         : status == "UPCOMING"
//         ? AppColors.primary
//         : AppColors.textLight;
//
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         status,
//         style: const TextStyle(
//             color: Colors.white, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
//
//   Widget _section(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 24, bottom: 8),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.w600,
//           color: AppColors.primary,
//         ),
//       ),
//     );
//   }
//
//   Widget _paragraph(String text) {
//     return Text(
//       text,
//       style: const TextStyle(
//         fontSize: 14,
//         height: 1.6,
//         color: AppColors.textDark,
//       ),
//     );
//   }
//
//   Widget _infoCard({
//     required IconData icon,
//     required String title,
//     required String value,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: AppColors.secondary),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: const TextStyle(
//                         fontSize: 12, color: AppColors.textLight)),
//                 const SizedBox(height: 4),
//                 Text(value,
//                     style: const TextStyle(
//                         fontSize: 14, fontWeight: FontWeight.w600)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _errorState(Object err) {
//     return Center(child: Text("Error: $err"));
//   }
// }









// ============================================================
//  exhibition_detail_screen.dart  — REDESIGNED
//  Elegant theme matching the app's shared AppThemeColors palette
//  Hero image + floating status chip + drawer + all sections
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/exhibiton_side_menu.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/company_list_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_detail_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_bookmark_buttoon.dart';

class ExhibitionDetailScreen extends ConsumerWidget {
  final String exhibitionId;
  final Exhibition event;

  const ExhibitionDetailScreen({
    super.key,
    required this.exhibitionId,
    required this.event,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;
    final state = ref.watch(exhibitionDetailProvider(exhibitionId));
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.bg,
      drawer: state.maybeWhen(
        data: (exhibition) => ExhibitionSideMenu(exhibition: exhibition),
        orElse: () => null,
      ),
      body: state.when(
        loading: () => _loadingState(theme),
        error: (e, _) => _errorState(theme, e),
        data: (exhibition) => _DetailBody(
          exhibition: exhibition,
          scaffoldKey: scaffoldKey,
        ),
      ),
    );
  }

  Widget _loadingState(AppTheme theme) {
    return Scaffold(
      backgroundColor: theme.bg,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 36,
              height: 36,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: theme.accentGold,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Loading exhibition…',
              style: TextStyle(
                fontSize: 13.sp,
                color: theme.textSecondary,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorState(AppTheme theme, Object err) {
    return Scaffold(
      backgroundColor: theme.bg,
      body: Center(
        child: Text(
          'Error: $err',
          style: TextStyle(color: theme.textSecondary, fontSize: 13.sp),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DETAIL BODY  (stateful for scroll-based appbar opacity)
// ─────────────────────────────────────────────────────────────────────────────
class _DetailBody extends StatefulWidget {
  final Exhibition exhibition;
  final GlobalKey<ScaffoldState> scaffoldKey;

  const _DetailBody({
    required this.exhibition,
    required this.scaffoldKey,
  });

  @override
  State<_DetailBody> createState() => _DetailBodyState();
}

class _DetailBodyState extends State<_DetailBody> {
  final ScrollController _scroll = ScrollController();
  double _heroOpacity = 1.0;
  static const double _heroHeight = 300.0;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    final offset = _scroll.offset;
    setState(() {
      _heroOpacity = (1 - offset / (_heroHeight * 0.6)).clamp(0.0, 1.0);
    });
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  Exhibition get ex => widget.exhibition;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final statusBarH = MediaQuery.of(context).padding.top;

    return Stack(
      children: [
        // ── SCROLLABLE CONTENT ───────────────────────────────
        CustomScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ── HERO SLIVER ────────────────────────────────────
            SliverToBoxAdapter(child: _HeroSection(exhibition: ex)),

            // ── BODY ───────────────────────────────────────────
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),

                  // ── INFO CHIPS ROW ───────────────────────────
                  _InfoChipsRow(exhibition: ex),

                  SizedBox(height: 24.h),
                   // ── ABOUT ────────────────────────────────────
                  _SectionBlock(
                    icon: Icons.info_outline_rounded,
                    title: 'About Exhibition',
                    child: Text(
                      ex.aboutExhibition ?? '',
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 13.5.sp,
                        height: 1.75,
                        color: theme.textMain,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),



                  // ── DATE & VENUE ────────────────────────────
                  _DetailCards(exhibition: ex),

                  SizedBox(height: 16.h),

                  if ((ex.whyExhibit ?? '').trim().isNotEmpty) ...[
                    SizedBox(height: 18.h),

                    _SectionBlock(
                      icon: Icons.storefront_outlined,
                      title: 'Why Exhibit?',
                      child: Text(
                        ex.whyExhibit!,
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                          fontSize: 13.5.sp,
                          height: 1.75,
                          color: theme.textMain,
                        ),
                      ),
                    ),
                  ],

                  if ((ex.whyVisit ?? '').trim().isNotEmpty) ...[
                    SizedBox(height: 18.h),

                    _SectionBlock(
                      icon: Icons.travel_explore_rounded,
                      title: 'Why Visit?',
                      child: Text(
                        ex.whyVisit!,
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                          fontSize: 13.5.sp,
                          height: 1.75,
                          color: theme.textMain,
                        ),
                      ),
                    ),
                  ],


                  // ── COMPANIES ────────────────────────────────
                  _SectionBlock(
                    icon: Icons.business_outlined,
                    title: 'Participating Companies',
                    child: CompanyListSection(exhibitionId: ex.id ?? ""),
                  ),

                  SizedBox(height: 60.h),
                ],
              ),
            ),
          ],
        ),

        // ── FLOATING TOP BAR ─────────────────────────────────
        _FloatingTopBar(
          scrollOpacity: 1 - _heroOpacity,
          statusBarH: statusBarH,
          exhibitionName: ex.exhibitionName ?? '',
          onBack: () {
            SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.light,
            ));
            Navigator.pop(context);
          },
          onMenu: () => widget.scaffoldKey.currentState?.openDrawer(),
          exhibitionId: ex.id ?? '',
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// FLOATING TOP BAR  (matches AppSideDrawer / ExploreScreen appbar style)
// ─────────────────────────────────────────────────────────────────────────────
class _FloatingTopBar extends StatelessWidget {
  final double scrollOpacity;
  final double statusBarH;
  final String exhibitionName;
  final VoidCallback onBack;
  final VoidCallback onMenu;
  final String exhibitionId;

  const _FloatingTopBar({
    required this.scrollOpacity,
    required this.statusBarH,
    required this.exhibitionName,
    required this.onBack,
    required this.onMenu,
    required this.exhibitionId,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          gradient: scrollOpacity > 0.05
              ? LinearGradient(
            colors: [
              theme.primary.withOpacity(scrollOpacity),
              theme.accent.withOpacity(scrollOpacity),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : null,
          boxShadow: scrollOpacity > 0.6
              ? [
            BoxShadow(
              color: theme.primary.withOpacity(0.25),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ]
              : null,
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              children: [
                // Back button
                _NavBtn(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: onBack,
                ),

                // Title (fades in on scroll)
                Expanded(
                  child: AnimatedOpacity(
                    opacity: scrollOpacity.clamp(0.0, 1.0),
                    duration: const Duration(milliseconds: 200),
                    child: Text(
                      exhibitionName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ),

                // Right buttons: bookmark + menu
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Bookmark
                    _NavBtnCustom(
                      child: LargeBookmarkButton(exhibitionId: exhibitionId),
                    ),
                    SizedBox(width: 6.w),
                    // Menu / drawer
                    _NavBtn(
                      icon: Icons.menu_rounded,
                      onTap: onMenu,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _NavBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.14),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.25),
            width: 1,
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 15.sp),
      ),
    );
  }
}

class _NavBtnCustom extends StatelessWidget {
  final Widget child;
  const _NavBtnCustom({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.25),
          width: 1,
        ),
      ),
      child: Center(child: child),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HERO SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  final Exhibition exhibition;
  const _HeroSection({required this.exhibition});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final screenHeight = MediaQuery.of(context).size.height;
    final now = DateTime.now();
    final status = now.isBefore(exhibition.startingDate)
        ? 'Upcoming'
        : now.isAfter(exhibition.endingDate)
        ? 'Ended'
        : 'Live Now';
    final statusColor = status == 'Live Now'
        ? const Color(0xFF18A974)
        : status == 'Upcoming'
        ? theme.accent
        : theme.textSecondary;

    return SizedBox(
      height: screenHeight * 0.42, // ✅ 42% of screen height — responsive
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand, // ✅ forces all children to fill the stack
        children: [
          // ── IMAGE ──────────────────────────────────────────
          ApiImage(
            imageUrl: exhibition.exhibitionUrl ?? '',
            fit: BoxFit.fill,   // ✅ cover fills the full area
            width: double.infinity,
            height: double.infinity,
          ),

          // ── GRADIENT OVERLAY ───────────────────────────────
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.45),
                  Colors.black.withOpacity(0.05),
                  Colors.black.withOpacity(0.80),
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
          ),

          // ── GOLD TOP ACCENT BAR ────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 3,
              decoration: BoxDecoration(
                gradient: theme.goldGradient,
              ),
            ),
          ),

          // ── BOTTOM CONTENT ─────────────────────────────────
          Positioned(
            bottom: 20,
            left: 18,
            right: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: statusColor.withOpacity(0.6),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (status == 'Live Now') ...[
                        _PulseDot(color: statusColor),
                        const SizedBox(width: 5),
                      ],
                      Text(
                        status.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Exhibition name
                Text(
                  exhibition.exhibitionName ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.25,
                    letterSpacing: 0.2,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.45),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Venue row
                Row(
                  children: [
                    Icon(Icons.location_on_rounded,
                        size: 13, color: theme.accentGold),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        exhibition.venue ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.85),
                          fontWeight: FontWeight.w500,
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
    );
  }
}

// Pulsing live dot
class _PulseDot extends StatefulWidget {
  final Color color;
  const _PulseDot({required this.color});

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          color: widget.color.withOpacity(_anim.value),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// INFO CHIPS ROW  (dates + quick stats)
// ─────────────────────────────────────────────────────────────────────────────
class _InfoChipsRow extends StatelessWidget {
  final Exhibition exhibition;
  const _InfoChipsRow({required this.exhibition});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final start = DateFormat('MMM d').format(exhibition.startingDate);
    final end   = DateFormat('MMM d, y').format(exhibition.endingDate);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          _Chip(
            icon: Icons.calendar_today_rounded,
            label: '$start – $end',
            color: theme.accent,
          ),
          SizedBox(width: 10.w),
          _Chip(
            icon: Icons.location_on_outlined,
            label: exhibition.venue ?? 'TBC',
            color: theme.accentGold,
            maxWidth: 130.w,
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final double? maxWidth;

  const _Chip({
    required this.icon,
    required this.label,
    required this.color,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: maxWidth != null ? BoxConstraints(maxWidth: maxWidth!) : null,
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withOpacity(0.25), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          SizedBox(width: 5.w),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DETAIL CARDS  (Dates + Venue full address)
// ─────────────────────────────────────────────────────────────────────────────
class _DetailCards extends StatelessWidget {
  final Exhibition exhibition;
  const _DetailCards({required this.exhibition});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          _DetailCard(
            accentColor: theme.accent,
            icon: Icons.calendar_month_rounded,
            title: 'Dates',
            value:
            '${DateFormat.yMMMd().format(exhibition.startingDate)}'
                ' — '
                '${DateFormat.yMMMd().format(exhibition.endingDate)}',
          ),
          SizedBox(height: 10.h),
          _DetailCard(
            accentColor: theme.accentGold,
            icon: Icons.location_on_rounded,
            title: 'Venue',
            value:
            '${exhibition.venue ?? ''}\n${exhibition.exhibitionAddress ?? ''}',
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final Color accentColor;
  final IconData icon;
  final String title;
  final String value;

  const _DetailCard({
    required this.accentColor,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left accent
          Container(
            width: 4.w,
            height: 62.h,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14.r),
                bottomLeft: Radius.circular(14.r),
              ),
            ),
          ),
          SizedBox(width: 14.w),
          // Icon
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.09),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: accentColor, size: 18),
          ),
          SizedBox(width: 12.w),
          // Text
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 13.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textMain,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 14.w),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION BLOCK  (icon + title + content)
// ─────────────────────────────────────────────────────────────────────────────
class _SectionBlock extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;

  const _SectionBlock({
    required this.icon,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: theme.navyGradient,
                  borderRadius: BorderRadius.circular(9.r),
                ),
                child: Icon(icon, color: Colors.white, size: 15),
              ),
              SizedBox(width: 10.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: theme.primaryAccent,
                ),
              ),
              SizedBox(width: 10.w),
              // Gold underline
              Expanded(
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: theme.goldGradient,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),
          child,
        ],
      ),
    );
  }
}
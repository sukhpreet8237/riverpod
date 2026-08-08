import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/all_exhibitin_enm.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/exhibition_section.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_viewmodel.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/addexhibitionscreen.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/my_exhibition_card.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/exhibition_viewmodel.dart';

// class AllEventsScreen extends StatelessWidget {
//   final String title;
//   final List<Exhibition> events;
//
//   const AllEventsScreen({
//     super.key,
//     required this.title,
//     required this.events,
//   });
//
//   @override


class AllEventsScreen extends ConsumerStatefulWidget {
  final String title;
  final ExhibitionType type;
  final String? filterCountry;
  final String? filterState;
  final String? filterCity;


   AllEventsScreen({
    super.key,
    required this.title,
    required this.type,
    this.filterCountry,
    this.filterState,
    this.filterCity,
  });

  @override
  ConsumerState<AllEventsScreen> createState() =>
      _AllEventsScreenState();
}


class _AllEventsScreenState extends ConsumerState<AllEventsScreen> {

  final ScrollController _scrollController = ScrollController();
  bool _isSearching = false;


  @override

  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void initState() {
    super.initState();

    Future.microtask(() {
      switch (widget.type) {
        case ExhibitionType.upcoming:
          ref.read(exhibitionProvider.notifier).fetchUpcoming();
          break;

        case ExhibitionType.ongoing:
          ref.read(exhibitionProvider.notifier).fetchOngoing();
          break;

        case ExhibitionType.previous:
          ref.read(exhibitionProvider.notifier).fetchPrevious();
          break;
        case ExhibitionType.my:
          ref.read(addExhibitionViewModelProvider.notifier)
              .fetchMyExhibitions();
          break;

        case ExhibitionType.location:
          ref.read(exhibitionProvider.notifier).applyLocationFilter(
            country: widget.filterCountry!,
            stateCode: widget.filterState!,
            city: widget.filterCity!,
          );
          break;

      }
    });
    _scrollController.addListener(_loadMore);
  }


  void _loadMore() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      switch (widget.type) {
        case ExhibitionType.upcoming:
          ref.read(exhibitionProvider.notifier).loadMoreUpcoming();
          break;

        case ExhibitionType.ongoing:
          ref.read(exhibitionProvider.notifier).loadMoreOngoing();
          break;

        case ExhibitionType.previous:
          ref.read(exhibitionProvider.notifier).loadMorePrevious();
          break;
        case ExhibitionType.my:
          break;

        case ExhibitionType.location:
          break;

      }
    }
  }
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );


   // final state = ref.watch(exhibitionProvider);

    final exhibitionState = ref.watch(exhibitionProvider);

    final myState = ref.watch(addExhibitionViewModelProvider);

    List<Exhibition> events;
    int totalCount;

    switch (widget.type) {

      case ExhibitionType.upcoming:
        events = exhibitionState.upcomingExhibitions;
        totalCount = exhibitionState.upcomingTotal;
        break;

      case ExhibitionType.ongoing:
        events = exhibitionState.ongoingExhibitions;
        totalCount = exhibitionState.ongoingTotal;
        break;

      case ExhibitionType.previous:
        events = exhibitionState.previousExhibitions;
        totalCount = exhibitionState.previousTotal;
        break;

      case ExhibitionType.my:
        events = myState.myExhibitions;
        totalCount = events.length;
        break;

      case ExhibitionType.location:
        events = exhibitionState.filteredExhibitions;
        totalCount = events.length;
        break;
    }

    // Search results aren't paginated, so the loaded list is already
    // the full match set — the server-side total doesn't apply to it.
    if (_isSearching) totalCount = events.length;

    final theme = context.appTheme;
    return Scaffold(
      backgroundColor: theme.bg,

      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),

        slivers: [

          /// HEADER
          SliverAppBar(
            expandedHeight: 170.h,
            pinned: true,
            elevation: 0,
            automaticallyImplyLeading: false,
            backgroundColor: theme.primary,

            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: theme.navyGradient,
                ),

                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        SizedBox(height: 12.h),

                        /// BACK BUTTON
                        InkWell(
                          onTap: () =>
                              Navigator.pop(context),
                          borderRadius:
                          BorderRadius.circular(50),
                          child: Container(
                            width: 42.w,
                            height: 42.w,
                            decoration: BoxDecoration(
                              color: Colors.white
                                  .withOpacity(.12),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons
                                  .arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),

                       // const Spacer(),

                        Text(
                          widget.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30.sp,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.5,
                          ),
                        ),

                        // Text(
                        //   title,
                        //   style: TextStyle(
                        //     color: Colors.white,
                        //     fontSize: 30.sp,
                        //     fontWeight:
                        //     FontWeight.w800,
                        //     letterSpacing: -.5,
                        //   ),
                        // ),

                        SizedBox(height: 1.h),

                        Text(
                          "$totalCount exhibitions available",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13.sp,
                          ),
                        ),

                       SizedBox(height: 1.h),

                        Container(
                          height: 50.h,
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search Exhibition",
                              prefixIcon: const Icon(Icons.search),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),

                            onChanged: (value) {

                              setState(() => _isSearching = value.trim().isNotEmpty);

                              if (value.trim().isEmpty) {

                                switch (widget.type) {

                                  case ExhibitionType.upcoming:
                                    ref.read(exhibitionProvider.notifier).fetchUpcoming();
                                    break;

                                  case ExhibitionType.ongoing:
                                    ref.read(exhibitionProvider.notifier).fetchOngoing();
                                    break;

                                  case ExhibitionType.previous:
                                    ref.read(exhibitionProvider.notifier).fetchPrevious();
                                    break;

                                  case ExhibitionType.my:

                                    break;

                                  case ExhibitionType.location:

                                    break;
                                }

                                return;
                              }

                              switch (widget.type) {

                                case ExhibitionType.upcoming:
                                  ref.read(exhibitionProvider.notifier).searchUpcoming(value);
                                  break;

                                case ExhibitionType.ongoing:
                                  ref.read(exhibitionProvider.notifier).searchOngoing(value);
                                  break;

                                case ExhibitionType.previous:
                                  ref.read(exhibitionProvider.notifier).searchPrevious(value);
                                  break;
                                case ExhibitionType.my:

                                  break;

                                case ExhibitionType.location:

                                  break; }
                            },
                          ),
                        ),

                      //  SizedBox(height: 18.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// EMPTY STATE
          if (events.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisSize:
                  MainAxisSize.min,
                  children: [

                    Icon(
                      Icons.event_busy_outlined,
                      size: 60.sp,
                      color:
                      theme.textSecondary,
                    ),

                    SizedBox(height: 14.h),

                    Text(
                      "No Exhibitions Found",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight:
                        FontWeight.w700,
                        color:
                        theme.textMain,
                      ),
                    ),

                    SizedBox(height: 6.h),

                    Text(
                      "Please check again later.",
                      style: TextStyle(
                        fontSize: 13.sp,
                        color:
                        theme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          /// EVENTS
          if (events.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                16.w,
                20.h,
                16.w,
                40.h,
              ),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final event = events[index];

                    if (widget.type == ExhibitionType.my) {
                      print("Event Name: ${event.exhibitionName}");
                      print("Image URL: ${event.exhibitionUrl}");

                      return EventGridCard       (
                        event: event,
                        isMyExhibition: true,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExhibitionDetailScreen(
                                exhibitionId: event.id.toString(),
                                event: event,
                              ),
                            ),
                          );
                        },

                        onPreview: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExhibitionDetailScreen(
                                exhibitionId: event.id.toString(),
                                event: event,
                              ),
                            ),
                          );
                        },

                        onEdit: () async {

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddExhibitionScreen(
                                isEdit: true,
                                exhibitionId: event.id!,
                              ),
                            ),
                          );

                          if (context.mounted) {
                            ref
                                .read(addExhibitionViewModelProvider.notifier)
                                .fetchMyExhibitions();
                          }
                        },

                        onDelete: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Delete Exhibition"),
                              content: const Text(
                                "Are you sure you want to delete this exhibition?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text("Delete"),
                                ),
                              ],
                            ),
                          );

                          if (confirm != true) return;

                          final success = await ref
                              .read(addExhibitionViewModelProvider.notifier)
                              .deleteExhibition(event.id!);

                          if (!context.mounted) return;

                          if (success) {
                            AppToast.success(context, "Exhibition deleted successfully");
                          } else {
                            AppToast.error(
                              context,
                              ref.read(addExhibitionViewModelProvider).errorMessage ??
                                  "Failed to delete exhibition",
                            );
                          }
                        },
                      );

                    }


                    return EventGridCard(
                      event: event,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ExhibitionDetailScreen(
                              exhibitionId: event.id.toString(),
                              event: event,
                            ),
                          ),
                        );
                      },
                    );
                  },
                  childCount: events.length,
                ),
                gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: .62,
                ),
              )
            ),
        ],
      ),
    );
  }
}











// // ============================================================
// //  all_events_screen.dart  (UPDATED)
// //  Grid replaced with vertical ListView of EventGridCard rows
// // ============================================================
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/widgets/exhibition_section.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
// import '../../../core/theme/app_colors.dart';
//
// class AllEventsScreen extends StatelessWidget {
//   final String title;
//   final List<Exhibition> events;
//
//   const AllEventsScreen({
//     super.key,
//     required this.title,
//     required this.events,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.light,
//     ));
//
//     return Scaffold(
//       backgroundColor: AppColorsNew.background,
//       body: CustomScrollView(
//         physics: const BouncingScrollPhysics(),
//         slivers: [
//
//           // ── APP BAR ─────────────────────────────────────
//           SliverAppBar(
//             expandedHeight: 110.h,
//             pinned: true,
//             backgroundColor: AppColorsNew.primary,
//             automaticallyImplyLeading: false,
//             leading: Padding(
//               padding: EdgeInsets.all(8.w),
//               child: GestureDetector(
//                 onTap: () {
//                   SystemChrome.setSystemUIOverlayStyle(
//                     const SystemUiOverlayStyle(
//                       statusBarIconBrightness: Brightness.light,
//                     ),
//                   );
//                   Navigator.pop(context);
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.12),
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                       width: 1,
//                     ),
//                   ),
//                   child: Icon(
//                     Icons.arrow_back_ios_new_rounded,
//                     color: Colors.white,
//                     size: 15.sp,
//                   ),
//                 ),
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               background: Container(
//                 decoration: const BoxDecoration(
//                   gradient: AppColorsNew.navyGradient,
//                 ),
//                 child: SafeArea(
//                   child: Align(
//                     alignment: Alignment.bottomLeft,
//                     child: Padding(
//                       padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 14.h),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Column(
//                             mainAxisSize: MainAxisSize.min,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 title,
//                                 style: TextStyle(
//                                   fontSize: 21.sp,
//                                   fontWeight: FontWeight.w700,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               SizedBox(height: 5.h),
//                               Container(
//                                 width: 34.w,
//                                 height: 2.h,
//                                 decoration: BoxDecoration(
//                                   gradient: AppColorsNew.goldGradient,
//                                   borderRadius: BorderRadius.circular(1),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const Spacer(),
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 12.w, vertical: 6.h),
//                             decoration: BoxDecoration(
//                               color: AppColorsNew.gold,
//                               borderRadius: BorderRadius.circular(20.r),
//                             ),
//                             child: Text(
//                               '${events.length} Events',
//                               style: TextStyle(
//                                 fontSize: 10.sp,
//                                 fontWeight: FontWeight.w800,
//                                 color: AppColorsNew.primary,
//                                 letterSpacing: 0.3,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           // ── EMPTY STATE ──────────────────────────────────
//           if (events.isEmpty)
//             SliverFillRemaining(
//               child: Center(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.event_busy_outlined,
//                         size: 46, color: AppColorsNew.rule),
//                     SizedBox(height: 12.h),
//                     Text(
//                       'No events found',
//                       style: TextStyle(
//                         fontSize: 16.sp,
//                         color: AppColorsNew.textLight,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//           // ── VERTICAL LIST ─────────────────────────────────
//           if (events.isNotEmpty)
//             SliverPadding(
//               padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 40.h),
//               sliver: SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                       (_, i) => EventGridCard(
//                     event: events[i],
//                     onTap: () => Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => ExhibitionDetailScreen(
//                           exhibitionId: events[i].id.toString(),
//                           event: events[i],
//                         ),
//                       ),
//                     ),
//                   ),
//                   childCount: events.length,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
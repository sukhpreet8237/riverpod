// ============================================================
//  this_week_screen.dart
//  Shows exhibitions happening this week — GET /api/exhibitions/thisweek
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/exhibition_section.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/weekly_monthly_viewmodel.dart';

class ThisWeekScreen extends ConsumerStatefulWidget {
  const ThisWeekScreen({super.key});

  @override
  ConsumerState<ThisWeekScreen> createState() => _ThisWeekScreenState();
}

class _ThisWeekScreenState extends ConsumerState<ThisWeekScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(thisWeekProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(thisWeekProvider);

    return Scaffold(
      backgroundColor: AppThemeColors.background,
      body: RefreshIndicator(
        color: AppThemeColors.accent,
        onRefresh: () => ref.read(thisWeekProvider.notifier).fetch(),
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 170.h,
              pinned: true,
              elevation: 0,
              automaticallyImplyLeading: false,
              backgroundColor: AppThemeColors.primary,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppThemeColors.primary,
                        AppThemeColors.primaryLight,
                      ],
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 12.h),
                          InkWell(
                            onTap: () => Navigator.pop(context),
                            borderRadius: BorderRadius.circular(50),
                            child: Container(
                              width: 42.w,
                              height: 42.w,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(.12),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                          SizedBox(height: 14.h),
                          Text(
                            'This Week',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30.sp,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -.5,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "${state.exhibitions.length} exhibitions happening this week",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 13.sp),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            if (state.isLoading && state.exhibitions.isEmpty)
              const SliverFillRemaining(
                child: Center(
                  child: CircularProgressIndicator(color: AppThemeColors.accent),
                ),
              ),

            if (!state.isLoading &&
                state.error != null &&
                state.exhibitions.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.wifi_off_rounded,
                            size: 44.sp, color: AppThemeColors.textSecondary),
                        SizedBox(height: 16.h),
                        Text(
                          state.error!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: AppThemeColors.textSecondary),
                        ),
                        SizedBox(height: 20.h),
                        GestureDetector(
                          onTap: () => ref.read(thisWeekProvider.notifier).fetch(),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 28.w, vertical: 13.h),
                            decoration: BoxDecoration(
                              gradient: AppThemeColors.navyGradient,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              'Retry',
                              style: TextStyle(
                                  fontSize: 13.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            if (!state.isLoading &&
                state.error == null &&
                state.exhibitions.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.event_busy_outlined,
                          size: 60.sp, color: AppThemeColors.textSecondary),
                      SizedBox(height: 14.h),
                      Text(
                        'No Exhibitions This Week',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: AppThemeColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        'Check back soon for new listings.',
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppThemeColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),

            if (state.exhibitions.isNotEmpty)
              SliverPadding(
                padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 40.h),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final event = state.exhibitions[index];
                      return EventGridCard(
                        event: event,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ExhibitionDetailScreen(
                              exhibitionId: event.id.toString(),
                              event: event,
                            ),
                          ),
                        ),
                      );
                    },
                    childCount: state.exhibitions.length,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: .62,
                  ),
                ),
              ),

            if (state.isLoadingMore)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Center(
                    child: CircularProgressIndicator(
                        color: AppThemeColors.accent, strokeWidth: 2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

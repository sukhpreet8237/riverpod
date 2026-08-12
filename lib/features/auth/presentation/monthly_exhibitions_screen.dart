// ============================================================
//  monthly_exhibitions_screen.dart
//  Shows exhibitions for a selected month — GET /api/exhibitions/monthly
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/exhibition_section.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/weekly_monthly_viewmodel.dart';

class MonthlyExhibitionsScreen extends ConsumerStatefulWidget {
  const MonthlyExhibitionsScreen({super.key});

  @override
  ConsumerState<MonthlyExhibitionsScreen> createState() =>
      _MonthlyExhibitionsScreenState();
}

class _MonthlyExhibitionsScreenState
    extends ConsumerState<MonthlyExhibitionsScreen> {
  final ScrollController _scrollController = ScrollController();
  late MonthYear _monthYear;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _monthYear = MonthYear(now.month, now.year);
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
      ref.read(monthlyProvider(_monthYear).notifier).loadMore();
    }
  }

  void _changeMonth(MonthYear next) => setState(() => _monthYear = next);

  Future<void> _pickMonth() async {
    final theme = context.appTheme;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_monthYear.year, _monthYear.month),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDatePickerMode: DatePickerMode.year,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: theme.primary,
            onPrimary: Colors.white,
            surface: theme.surface,
            onSurface: theme.textMain,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: theme.accentGold),
          ),
        ),
        child: child!,
      ),
    );

    if (picked == null) return;
    _changeMonth(MonthYear(picked.month, picked.year));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(monthlyProvider(_monthYear));
    final label =
        DateFormat('MMMM y').format(DateTime(_monthYear.year, _monthYear.month));
    final theme = context.appTheme;

    return Scaffold(
      backgroundColor: theme.bg,
      body: RefreshIndicator(
        color: theme.accent,
        onRefresh: () => ref.read(monthlyProvider(_monthYear).notifier).fetch(),
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 200.h,
              pinned: true,
              elevation: 0,
              automaticallyImplyLeading: false,
              backgroundColor: theme.primary,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.primary,
                        theme.primaryLight,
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
                            'Monthly Exhibitions',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26.sp,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -.5,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "${state.total} exhibitions found",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 13.sp),
                          ),
                          SizedBox(height: 14.h),
                          // ── Month selector ──
                          Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.10),
                              borderRadius: BorderRadius.circular(12.r),
                              border:
                                  Border.all(color: Colors.white.withOpacity(.18)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () => _changeMonth(_monthYear.previous()),
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Padding(
                                    padding: EdgeInsets.all(6.w),
                                    child: Icon(Icons.chevron_left_rounded,
                                        color: Colors.white, size: 20.sp),
                                  ),
                                ),
                                InkWell(
                                  onTap: _pickMonth,
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 6.w, vertical: 4.h),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.calendar_month_rounded,
                                            color: theme.accentGold, size: 15.sp),
                                        SizedBox(width: 6.w),
                                        Text(
                                          label,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 13.5.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () => _changeMonth(_monthYear.next()),
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Padding(
                                    padding: EdgeInsets.all(6.w),
                                    child: Icon(Icons.chevron_right_rounded,
                                        color: Colors.white, size: 20.sp),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            if (state.isLoading && state.exhibitions.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: CircularProgressIndicator(color: theme.accent),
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
                            size: 44.sp, color: theme.textSecondary),
                        SizedBox(height: 16.h),
                        Text(
                          state.error!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: theme.textSecondary),
                        ),
                        SizedBox(height: 20.h),
                        GestureDetector(
                          onTap: () =>
                              ref.read(monthlyProvider(_monthYear).notifier).fetch(),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 28.w, vertical: 13.h),
                            decoration: BoxDecoration(
                              gradient: theme.navyGradient,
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
                          size: 60.sp, color: theme.textSecondary),
                      SizedBox(height: 14.h),
                      Text(
                        'No Exhibitions in $label',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: theme.textMain,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        'Try a different month.',
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: theme.textSecondary),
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
                    childAspectRatio: .58,
                  ),
                ),
              ),

            if (state.isLoadingMore)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Center(
                    child: CircularProgressIndicator(
                        color: theme.accent, strokeWidth: 2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

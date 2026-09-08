// ============================================================
//  exhibition_services_screen.dart
//  Path: lib/features/services/views/exhibition_services_screen.dart
//
//  List screen — navigated from App Side Drawer.
//  Elegant card grid with image, service name, location, contact.
//  Tapping a card opens ExhibitionServiceDetailScreen.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_detail.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_model.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_vm.dart';

class ExhibitionServicesScreen extends ConsumerStatefulWidget {
  const ExhibitionServicesScreen({super.key});

  @override
  ConsumerState<ExhibitionServicesScreen> createState() =>
      _ExhibitionServicesScreenState();
}

class _ExhibitionServicesScreenState
    extends ConsumerState<ExhibitionServicesScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor:          Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    Future.microtask(
          () => ref.read(exhibitionServiceProvider.notifier).fetchServices(),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(exhibitionServiceProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        AppToast.error(context, next.error!);
      }
    });
    final state = ref.watch(exhibitionServiceProvider);
    final theme = context.appTheme;

    return Scaffold(
      backgroundColor: theme.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [

          // ── APP BAR ─────────────────────────────────────
          SliverAppBar(
            expandedHeight:  130.h,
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
                  onTap: () => ref
                      .read(exhibitionServiceProvider.notifier)
                      .fetchServices(),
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
                child: Stack(
                  children: [
                    // Decorative gold glow
                    Positioned(
                      top: -30.h, right: -30.w,
                      child: Container(
                        width: 160.w, height: 160.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [
                            theme.accentGold.withOpacity(0.2),
                            Colors.transparent,
                          ]),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -20.h, left: -20.w,
                      child: Container(
                        width: 100.w, height: 100.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [
                            theme.accentGoldLight.withOpacity(0.1),
                            Colors.transparent,
                          ]),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // App logo pill
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 9.w, vertical: 3.h),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: theme.accentGold
                                              .withOpacity(0.5)),
                                      borderRadius:
                                      BorderRadius.circular(20.r),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.layers_outlined,
                                            color: theme.accentGold,
                                            size:  9.sp),
                                        SizedBox(width: 4.w),
                                        Text('ONEXHIB',
                                            style: TextStyle(
                                              color:        theme.accentGold,
                                              fontSize:     8.sp,
                                              fontWeight:   FontWeight.w700,
                                              letterSpacing: 1.8,
                                            )),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 7.h),
                                  Text('Exhibition Services',
                                      style: TextStyle(
                                        fontSize:   21.sp,
                                        fontWeight: FontWeight.w700,
                                        color:      Colors.white,
                                      )),
                                  SizedBox(height: 5.h),
                                  Container(
                                    width:  40.w,
                                    height: 2.h,
                                    decoration: BoxDecoration(
                                      gradient: theme.goldGradient,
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
                                    '${state.services.length} Services',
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
                  ],
                ),
              ),
            ),
          ),

          // ── LOADING ──────────────────────────────────────
          if (state.isLoading)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (_, __) => Padding(
                    padding: EdgeInsets.only(bottom: 14.h),
                    child: const _ShimmerServiceCard(),
                  ),
                  childCount: 4,
                ),
              ),
            ),

          // ── ERROR ─────────────────────────────────────────
          if (!state.isLoading && state.error != null)
            SliverFillRemaining(
              child: _ErrorState(
                message: state.error!,
                onRetry: () => ref
                    .read(exhibitionServiceProvider.notifier)
                    .fetchServices(),
              ),
            ),

          // ── EMPTY ─────────────────────────────────────────
          if (!state.isLoading &&
              state.error == null &&
              state.services.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.design_services_outlined,
                        size: 46, color: theme.border),
                    SizedBox(height: 12.h),
                    Text('No services found',
                        style: TextStyle(
                            fontSize: 16.sp,
                            color:    theme.textSecondary)),
                  ],
                ),
              ),
            ),

          // ── LIST ──────────────────────────────────────────
          if (!state.isLoading &&
              state.error == null &&
              state.services.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 40.h),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (_, i) => Padding(
                    padding: EdgeInsets.only(bottom: 14.h),
                    child: _ServiceCard(
                      service: state.services[i],
                      onTap:   () => Navigator.push(
                        context,
                        _fadeRoute(ExhibitionServiceDetailScreen(
                          serviceId: state.services[i].id,
                        )),
                      ),
                    ),
                  ),
                  childCount: state.services.length,
                ),
              ),
            ),
        ],
      ),
    );
  }

  PageRouteBuilder _fadeRoute(Widget page) => PageRouteBuilder(
    pageBuilder:   (_, a, __) => page,
    transitionsBuilder: (_, a, __, child) => FadeTransition(
      opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
      child:   child,
    ),
    transitionDuration: const Duration(milliseconds: 260),
  );
}

// ──────────────────────────────────────────────────────────
// SERVICE CARD
// ──────────────────────────────────────────────────────────
class _ServiceCard extends StatefulWidget {
  final ExhibitionService service;
  final VoidCallback onTap;

  const _ServiceCard({required this.service, required this.onTap});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync:           this,
      duration:        const Duration(milliseconds: 80),
      reverseDuration: const Duration(milliseconds: 220),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    final theme = context.appTheme;

    return GestureDetector(
      onTapDown:  (_) => _ctrl.forward(),
      onTapUp:    (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder:   (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          decoration: BoxDecoration(
            color:        theme.surface,
            borderRadius: BorderRadius.circular(16.r),
            border:       Border.all(color: theme.border),
            boxShadow: [
              BoxShadow(
                color:      theme.primary.withOpacity(0.06),
                blurRadius: 14,
                offset:     const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [

              // ── IMAGE ──────────────────────────────────
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft:    Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                ),
                child: SizedBox(
                  width:  110.w,
                  height: 120.h,
                  child: s.image?.url.isNotEmpty == true
                      ? Image.network(
                    s.image!.url,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imageFallback(theme),
                  )
                      : _imageFallback(theme),
                ),
              ),

              // ── INFO ───────────────────────────────────
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(14.w, 14.h, 12.w, 14.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Service name chip
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 9.w, vertical: 3.h),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            theme.primary,
                            theme.primaryLight,
                          ]),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          s.serviceName,
                          style: TextStyle(
                            fontSize:    9.sp,
                            fontWeight:  FontWeight.w700,
                            color:       theme.accentGoldLight,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),

                      SizedBox(height: 7.h),

                      // Full name
                      Text(
                        s.fullName,
                        style: TextStyle(
                          fontSize:   14.sp,
                          fontWeight: FontWeight.w700,
                          color:      theme.textMain,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 6.h),

                      // Location
                      _InfoRow(
                        icon:  Icons.location_on_outlined,
                        color: theme.primaryAccent,
                        text:  [s.city, s.state, s.country]
                            .where((e) => e.isNotEmpty)
                            .join(', '),
                      ),

                      SizedBox(height: 4.h),

                      // Phone
                      _InfoRow(
                        icon:  Icons.phone_outlined,
                        color: theme.accentGold,
                        text:  s.mobileNumber,
                      ),

                      SizedBox(height: 10.h),

                      // View Details link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'View Details',
                            style: TextStyle(
                              fontSize:   10.sp,
                              fontWeight: FontWeight.w700,
                              color:      theme.primaryAccent,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Icon(Icons.arrow_forward_ios_rounded,
                              size: 9.sp, color: theme.primaryAccent),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imageFallback(AppTheme theme) => Container(
    color: theme.surfaceAlt,
    child: Center(
      child: Icon(Icons.design_services_outlined,
          color: theme.border, size: 28),
    ),
  );
}

// ──────────────────────────────────────────────────────────
// INFO ROW
// ──────────────────────────────────────────────────────────
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color    color;
  final String   text;
  const _InfoRow(
      {required this.icon, required this.color, required this.text});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 11.sp, color: color),
      SizedBox(width: 5.w),
      Expanded(
        child: Text(text,
            style: TextStyle(
                fontSize: 11.sp, color: context.appTheme.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis),
      ),
    ],
  );
}

// ──────────────────────────────────────────────────────────
// SHIMMER CARD
// ──────────────────────────────────────────────────────────
class _ShimmerServiceCard extends StatefulWidget {
  const _ShimmerServiceCard();

  @override
  State<_ShimmerServiceCard> createState() => _ShimmerServiceCardState();
}

class _ShimmerServiceCardState extends State<_ShimmerServiceCard>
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
        height: 120.h,
        decoration: BoxDecoration(
          gradient:     g,
          borderRadius: BorderRadius.circular(16.r),
        ),
      );
    },
  );
}

// ──────────────────────────────────────────────────────────
// ERROR STATE
// ──────────────────────────────────────────────────────────
class _ErrorState extends StatelessWidget {
  final String       message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded,
                size: 44.sp, color: theme.textMuted),
            SizedBox(height: 16.h),
            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13.sp, color: theme.textSecondary)),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: onRetry,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 28.w, vertical: 13.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    theme.primary,
                    theme.primaryLight,
                  ]),
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color:      theme.primary.withOpacity(0.3),
                      blurRadius: 10,
                      offset:     const Offset(0, 4),
                    ),
                  ],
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
    );
  }
}
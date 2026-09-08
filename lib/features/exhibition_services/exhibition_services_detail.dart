// ============================================================
//  exhibition_service_detail_screen.dart
//  Path: lib/features/services/views/exhibition_service_detail_screen.dart
//
//  Detail screen for a single exhibition service.
//  Fetches fresh data by ID using exhibitionServiceDetailProvider.
//  Hero image + all service details elegantly laid out.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_model.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_vm.dart';

class ExhibitionServiceDetailScreen extends ConsumerWidget {
  final String serviceId;

  const ExhibitionServiceDetailScreen({
    super.key,
    required this.serviceId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(exhibitionServiceDetailProvider(serviceId), (previous, next) {
      if (next.hasError && (previous == null || !previous.hasError)) {
        AppToast.error(context, next.error.toString());
      }
    });
    final state = ref.watch(exhibitionServiceDetailProvider(serviceId));
    final theme = context.appTheme;

    return Scaffold(
      backgroundColor: theme.bg,
      body: state.when(
        loading: () => _loadingState(theme),
        error:   (e, _) => _errorState(context, e.toString()),
        data:    (service) => _buildContent(context, service),
      ),
    );
  }

  // ── MAIN CONTENT ────────────────────────────────────────
  Widget _buildContent(BuildContext context, ExhibitionService s) {
    final theme = context.appTheme;
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [

        // ── HERO APP BAR ──────────────────────────────────
        SliverAppBar(
          expandedHeight:  280.h,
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
                  color:  Colors.white.withOpacity(0.15),
                  shape:  BoxShape.circle,
                  border: Border.all(
                      color: Colors.white.withOpacity(0.3), width: 1),
                ),
                child: Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 15.sp),
              ),
            ),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [

                // Hero image
                s.image?.url.isNotEmpty == true
                    ? Image.network(
                  s.image!.url,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    decoration: BoxDecoration(
                        gradient: theme.navyGradient),
                  ),
                )
                    : Container(
                  decoration: BoxDecoration(
                      gradient: theme.navyGradient),
                ),

                // Dark gradient overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        theme.primary.withOpacity(0.85),
                      ],
                      begin: Alignment.topCenter,
                      end:   Alignment.bottomCenter,
                    ),
                  ),
                ),

                // Decorative gold glow
                Positioned(
                  top: -20.h, right: -20.w,
                  child: Container(
                    width: 120.w, height: 120.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [
                        theme.accentGold.withOpacity(0.2),
                        Colors.transparent,
                      ]),
                    ),
                  ),
                ),

                // Bottom content over image
                Positioned(
                  bottom: 20.h, left: 20.w, right: 20.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Service type chip
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 5.h),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            theme.accentGold,
                            theme.accentGoldLight,
                          ]),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.design_services_outlined,
                                color: theme.primary, size: 11.sp),
                            SizedBox(width: 5.w),
                            Text(
                              s.serviceName,
                              style: TextStyle(
                                fontSize:   10.sp,
                                fontWeight: FontWeight.w800,
                                color:      theme.primary,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10.h),

                      // Provider name
                      Text(
                        s.fullName,
                        style: TextStyle(
                          fontSize:   24.sp,
                          fontWeight: FontWeight.w800,
                          color:      Colors.white,
                          height:     1.2,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      // Location row
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined,
                              color: theme.accentGoldLight, size: 12.sp),
                          SizedBox(width: 4.w),
                          Text(
                            [s.city, s.state, s.country]
                                .where((e) => e.isNotEmpty)
                                .join(', '),
                            style: TextStyle(
                              fontSize: 12.sp,
                              color:    Colors.white.withOpacity(0.75),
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

        // ── BODY ──────────────────────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 40.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── CONTACT CARD ────────────────────────
                _SectionLabel(label: 'Contact'),
                SizedBox(height: 10.h),
                _DetailCard(
                  children: [
                    _DetailRow(
                      icon:  Icons.person_outline_rounded,
                      label: 'Service Provider',
                      value: s.fullName,
                    ),
                    _Divider(),
                    _DetailRow(
                      icon:  Icons.design_services_outlined,
                      label: 'Service Type',
                      value: s.serviceName,
                    ),
                    _Divider(),
                    // Phone — tappable
                    _PhoneRow(phone: s.mobileNumber),
                  ],
                ),

                SizedBox(height: 22.h),

                // ── LOCATION CARD ───────────────────────
                _SectionLabel(label: 'Location'),
                SizedBox(height: 10.h),
                _DetailCard(
                  children: [
                    _DetailRow(
                      icon:  Icons.location_on_outlined,
                      label: 'Address',
                      value: s.address.replaceAll('\r\n', '\n'),
                    ),
                    _Divider(),
                    _DetailRow(
                      icon:  Icons.place_outlined,
                      label: 'City',
                      value: s.city,
                    ),
                    _Divider(),
                    _DetailRow(
                      icon:  Icons.map_outlined,
                      label: 'State / Country',
                      value: '${s.state}, ${s.country}',
                    ),
                  ],
                ),

                SizedBox(height: 30.h),

                // ── CONTACT BUTTON ───────────────────────
                _ContactButton(phone: s.mobileNumber),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── LOADING ─────────────────────────────────────────────
  Widget _loadingState(AppTheme theme) => Scaffold(
    backgroundColor: theme.bg,
    body: Column(
      children: [
        _ShimmerBox(height: 280.h, radius: 0),
        Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              SizedBox(height: 16.h),
              _ShimmerBox(height: 16.h, radius: 8, width: 200.w),
              SizedBox(height: 10.h),
              _ShimmerBox(height: 120.h, radius: 14),
              SizedBox(height: 16.h),
              _ShimmerBox(height: 120.h, radius: 14),
            ],
          ),
        ),
      ],
    ),
  );

  // ── ERROR ────────────────────────────────────────────────
  Widget _errorState(BuildContext context, String message) {
    final theme = context.appTheme;
    return Scaffold(
      backgroundColor: theme.bg,
      appBar: AppBar(
        backgroundColor: theme.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline_rounded,
                  size: 44.sp, color: theme.textMuted),
              SizedBox(height: 16.h),
              Text(message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 13.sp, color: theme.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SECTION LABEL
// ──────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Row(
      children: [
        Container(
          width:  3.w,
          height: 16.h,
          decoration: BoxDecoration(
            gradient:     theme.goldGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize:    11.sp,
            fontWeight:  FontWeight.w800,
            color:       theme.primaryAccent,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────
// DETAIL CARD CONTAINER
// ──────────────────────────────────────────────────────────
class _DetailCard extends StatelessWidget {
  final List<Widget> children;
  const _DetailCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      decoration: BoxDecoration(
        color:        theme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border:       Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color:      theme.primary.withOpacity(0.04),
            blurRadius: 12,
            offset:     const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

// ──────────────────────────────────────────────────────────
// DETAIL ROW
// ──────────────────────────────────────────────────────────
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String   label;
  final String   value;
  const _DetailRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width:  36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color:        theme.surfaceAlt,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: theme.primaryAccent, size: 17.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize:   11.sp,
                        color:      theme.textMuted,
                        fontWeight: FontWeight.w500)),
                SizedBox(height: 3.h),
                Text(value,
                    style: TextStyle(
                        fontSize:   13.sp,
                        color:      theme.textMain,
                        fontWeight: FontWeight.w600,
                        height:     1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// PHONE ROW — styled with gold icon
// ──────────────────────────────────────────────────────────
class _PhoneRow extends StatelessWidget {
  final String phone;
  const _PhoneRow({required this.phone});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Container(
            width:  36.w,
            height: 36.w,
            decoration: BoxDecoration(
              gradient:     LinearGradient(colors: [
                theme.primary,
                theme.primaryLight,
              ]),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(Icons.phone_rounded,
                color: theme.accentGoldLight, size: 17.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Phone',
                    style: TextStyle(
                        fontSize:   11.sp,
                        color:      theme.textMuted,
                        fontWeight: FontWeight.w500)),
                SizedBox(height: 3.h),
                Text(phone,
                    style: TextStyle(
                        fontSize:   13.sp,
                        color:      theme.primaryAccent,
                        fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// DIVIDER
// ──────────────────────────────────────────────────────────
class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Divider(height: 1, color: context.appTheme.border, indent: 64.w);
}

// ──────────────────────────────────────────────────────────
// CONTACT BUTTON
// ──────────────────────────────────────────────────────────
class _ContactButton extends StatelessWidget {
  final String phone;
  const _ContactButton({required this.phone});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return GestureDetector(
      onTap: () {
        // Launch phone dialer
        // Add url_launcher: url_launcher: ^6.x to pubspec.yaml
        // then: launchUrl(Uri.parse('tel:$phone'));
        AppToast.info(context, 'Calling $phone...');
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            theme.primary,
            theme.primaryLight,
          ]),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color:      theme.primary.withOpacity(0.35),
              blurRadius: 12,
              offset:     const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (b) => LinearGradient(
                colors: [theme.accentGold, theme.accentGoldLight],
              ).createShader(b),
              child: Icon(Icons.phone_rounded,
                  color: Colors.white, size: 18.sp),
            ),
            SizedBox(width: 10.w),
            ShaderMask(
              shaderCallback: (b) => LinearGradient(
                colors: [theme.accentGold, theme.accentGoldLight],
              ).createShader(b),
              child: Text(
                'Contact Provider',
                style: TextStyle(
                  fontSize:   15.sp,
                  fontWeight: FontWeight.w700,
                  color:      Colors.white,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SHIMMER BOX
// ──────────────────────────────────────────────────────────
class _ShimmerBox extends StatelessWidget {
  final double  height;
  final double  radius;
  final double? width;
  const _ShimmerBox(
      {required this.height, required this.radius, this.width});

  @override
  Widget build(BuildContext context) => Container(
    width:  width ?? double.infinity,
    height: height,
    decoration: BoxDecoration(
      color:        context.appTheme.surfaceAlt,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}
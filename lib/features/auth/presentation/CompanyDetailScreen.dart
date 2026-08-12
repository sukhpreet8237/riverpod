import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/company_side_menu.dart';
import 'package:riverpod_sm_practise/core/widgets/premium_detail_widgets.dart';
import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
import 'package:riverpod_sm_practise/features/auth/model/product_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/product_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/product_list_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/company_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/product_viewmodel.dart';

class CompanyDetailScreen extends ConsumerWidget {
  final String companyId;

  const CompanyDetailScreen({super.key, required this.companyId});

  Future<void> _launchUrl(BuildContext context, String url) async {
    if (url.isEmpty) return;
    String finalUrl = url;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      finalUrl = 'https://$url';
    }
    final uri = Uri.parse(finalUrl);
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        AppToast.error(context, "Couldn't open the website.");
      }
    } catch (_) {
      if (context.mounted) {
        AppToast.error(context, "Couldn't open the website.");
      }
    }
  }

  Future<void> _makePhoneCall(BuildContext context, String phoneNumber) async {
    if (phoneNumber.isEmpty) return;
    final uri = Uri.parse('tel:$phoneNumber');
    try {
      final launched = await launchUrl(uri);
      if (!launched && context.mounted) {
        AppToast.error(context, "No dialer app found on this device.");
      }
    } catch (_) {
      if (context.mounted) {
        AppToast.error(context, "No dialer app found on this device.");
      }
    }
  }

  Future<void> _sendEmail(BuildContext context, String email) async {
    if (email.isEmpty) return;
    final uri = Uri.parse('mailto:$email');
    try {
      final launched = await launchUrl(uri);
      if (!launched && context.mounted) {
        AppToast.error(context, "No email app found on this device.");
      }
    } catch (_) {
      if (context.mounted) {
        AppToast.error(context, "No email app found on this device.");
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companyState = ref.watch(companyDetailProvider(companyId));
    final scaffoldKey = GlobalKey<ScaffoldState>();
    final theme = context.appTheme;

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.bg,
      drawer: companyState.maybeWhen(
        data: (company) => CompanySideMenu(
          company: company,
          onLaunchUrl: (url) => _launchUrl(context, url),
          onPhoneCall: (phone) => _makePhoneCall(context, phone),
          onEmail: (email) => _sendEmail(context, email),
        ),
        orElse: () => null,
      ),
      body: companyState.when(
        loading: () => const PremiumLoader(),
        error: (e, _) => _CompanyErrorState(
          error: e,
          onRetry: () => ref.invalidate(companyDetailProvider(companyId)),
        ),
        data: (company) => _CompanyDetailBody(
          company: company,
          companyId: companyId,
          scaffoldKey: scaffoldKey,
          onLaunchUrl: (url) => _launchUrl(context, url),
          onPhoneCall: (phone) => _makePhoneCall(context, phone),
          onEmail: (email) => _sendEmail(context, email),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ERROR STATE
// ─────────────────────────────────────────────────────────────────────────────
class _CompanyErrorState extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;
  const _CompanyErrorState({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72.w,
              height: 72.w,
              decoration: BoxDecoration(
                color: theme.accent.withOpacity(0.10),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.error_outline_rounded, color: theme.accent, size: 32.sp),
            ),
            SizedBox(height: 18.h),
            Text(
              'Could not load company',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: theme.textMain,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.sp, color: theme.textSecondary, height: 1.5),
            ),
            SizedBox(height: 24.h),
            GestureDetector(
              onTap: onRetry,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 13.h),
                decoration: BoxDecoration(
                  gradient: theme.navyGradient,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: [
                    BoxShadow(
                      color: theme.primary.withOpacity(0.28),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.refresh_rounded, color: theme.accentGold, size: 16.sp),
                    SizedBox(width: 8.w),
                    Text(
                      'Try Again',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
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

// ─────────────────────────────────────────────────────────────────────────────
// DETAIL BODY  (scroll-aware floating app bar, matching exhibition detail)
// ─────────────────────────────────────────────────────────────────────────────
class _CompanyDetailBody extends StatefulWidget {
  final Company company;
  final String companyId;
  final GlobalKey<ScaffoldState> scaffoldKey;
  final Future<void> Function(String) onLaunchUrl;
  final Future<void> Function(String) onPhoneCall;
  final Future<void> Function(String) onEmail;

  const _CompanyDetailBody({
    required this.company,
    required this.companyId,
    required this.scaffoldKey,
    required this.onLaunchUrl,
    required this.onPhoneCall,
    required this.onEmail,
  });

  @override
  State<_CompanyDetailBody> createState() => _CompanyDetailBodyState();
}

class _CompanyDetailBodyState extends State<_CompanyDetailBody> {
  final ScrollController _scroll = ScrollController();
  double _heroOpacity = 1.0;
  static const double _heroHeight = 280.0;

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
    setState(() {
      _heroOpacity = (1 - _scroll.offset / (_heroHeight * 0.6)).clamp(0.0, 1.0);
    });
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  Company get company => widget.company;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Stack(
      children: [
        CustomScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _CompanyHero(company: company)),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),

                    // ── CONTACT ────────────────────────────────
                    PremiumSectionHeader(icon: Icons.contact_mail_outlined, title: 'Get in Touch'),
                    SizedBox(height: 14.h),
                    if (company.email.isNotEmpty)
                      PremiumActionCard(
                        accentColor: theme.accent,
                        icon: Icons.email_outlined,
                        title: 'Email',
                        value: company.email,
                        onTap: () => widget.onEmail(company.email),
                      ),
                    if (company.phoneNumber.isNotEmpty)
                      PremiumActionCard(
                        accentColor: theme.accentGold,
                        icon: Icons.call_outlined,
                        title: 'Phone',
                        value: company.phoneNumber,
                        onTap: () => widget.onPhoneCall(company.phoneNumber),
                      ),
                    if (company.website.isNotEmpty)
                      PremiumActionCard(
                        accentColor: theme.primaryAccent,
                        icon: Icons.language_rounded,
                        title: 'Website',
                        value: company.website,
                        onTap: () => widget.onLaunchUrl(company.website),
                      ),

                    SizedBox(height: 8.h),

                    // ── DETAILS ────────────────────────────────
                    PremiumInfoCard(
                      accentColor: theme.accent,
                      icon: Icons.location_on_rounded,
                      title: 'Address',
                      value: "${company.address}${company.pincode.isNotEmpty ? '\nPincode: ${company.pincode}' : ''}",
                    ),
                    PremiumInfoCard(
                      accentColor: theme.accentGold,
                      icon: Icons.storefront_rounded,
                      title: 'Nature of Business',
                      value: company.nature,
                    ),
                    if (company.stallNo != null && company.stallNo!.isNotEmpty)
                      PremiumInfoCard(
                        accentColor: theme.primaryAccent,
                        icon: Icons.store_rounded,
                        title: 'Stall Information',
                        value: 'Stall No: ${company.stallNo}\nHall No: ${company.hallNo ?? 'N/A'}',
                      ),

                    if (company.about.isNotEmpty) ...[
                      SizedBox(height: 12.h),
                      PremiumSectionHeader(icon: Icons.info_outline_rounded, title: 'About Company'),
                      SizedBox(height: 12.h),
                      Text(
                        company.about,
                        textAlign: TextAlign.justify,
                        style: TextStyle(fontSize: 13.5.sp, height: 1.75, color: theme.textMain),
                      ),
                    ],

                    SizedBox(height: 22.h),

                    // ── PRODUCTS ───────────────────────────────
                    _ProductsSection(companyId: widget.companyId),

                    SizedBox(height: 60.h),
                  ],
                ),
              ),
            ),
          ],
        ),

        PremiumFloatingTopBar(
          scrollOpacity: 1 - _heroOpacity,
          title: company.name,
          onBack: () {
            SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.light,
            ));
            Navigator.pop(context);
          },
          actions: [
            PremiumNavButton(
              icon: Icons.menu_rounded,
              onTap: () => widget.scaffoldKey.currentState?.openDrawer(),
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HERO
// ─────────────────────────────────────────────────────────────────────────────
class _CompanyHero extends StatelessWidget {
  final Company company;
  const _CompanyHero({required this.company});

  @override
  Widget build(BuildContext context) {
    final imageUrl = company.imageUrl;
    final screenHeight = MediaQuery.of(context).size.height;
    final theme = context.appTheme;

    return SizedBox(
      height: screenHeight * 0.38,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ApiImage(imageUrl: imageUrl, fit: BoxFit.cover, width: double.infinity, height: double.infinity),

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

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 3,
              decoration: BoxDecoration(gradient: theme.goldGradient),
            ),
          ),

          Positioned(
            bottom: 20,
            left: 18,
            right: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    SolidBadge(label: company.nature.isNotEmpty ? company.nature : 'Exhibitor'),
                    if (company.stallNo != null && company.stallNo!.isNotEmpty)
                      SolidBadge(
                        label: (company.hallNo?.isNotEmpty ?? false)
                            ? '${company.hallNo} · Stall ${company.stallNo}'
                            : 'Stall ${company.stallNo}',
                        color: theme.accentGold,
                      ),
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  company.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.2,
                    letterSpacing: 0.2,
                    shadows: [Shadow(color: Colors.black.withOpacity(0.45), blurRadius: 10)],
                  ),
                ),
                if (company.address.isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded, size: 13, color: theme.accentGold),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          company.address,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.white.withOpacity(0.85),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PRODUCTS SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _ProductsSection extends ConsumerWidget {
  final String companyId;
  const _ProductsSection({required this.companyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productListProvider(companyId));
    final theme = context.appTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PremiumSectionHeader(
          icon: Icons.inventory_2_outlined,
          title: 'Products',
          trailing: ViewAllPill(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProductListScreen(companyId: companyId)),
            ),
          ),
        ),
        SizedBox(height: 14.h),
        productsState.when(
          data: (products) {
            if (products.isEmpty) {
              return const PremiumEmptyState(
                icon: Icons.inventory_2_outlined,
                message: 'No products available yet',
              );
            }
            return SizedBox(
              height: 228.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: products.length > 8 ? 8 : products.length,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (_, index) => _ProductPreviewCard(product: products[index]),
              ),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: PremiumLoader(),
          ),
          error: (err, stack) => Padding(
            padding: EdgeInsets.symmetric(vertical: 20.h),
            child: Row(
              children: [
                Icon(Icons.error_outline_rounded, size: 15.sp, color: theme.accent),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    'Could not load products',
                    style: TextStyle(
                      color: theme.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProductPreviewCard extends StatelessWidget {
  final Product product;
  const _ProductPreviewCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: product.id)),
      ),
      child: Container(
        width: 158.w,
        decoration: BoxDecoration(
          color: theme.cardBg,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: theme.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: theme.primary.withOpacity(0.10),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
              child: Stack(
                children: [
                  ApiImage(
                    imageUrl: product.productUrl ?? '',
                    height: 110.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    right: 8.w,
                    bottom: 8.h,
                    child: PriceTag(amount: '₹${product.price.toStringAsFixed(0)}'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(11.w, 10.h, 11.w, 11.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.sp,
                        color: theme.textMain,
                        height: 1.25,
                      ),
                    ),
                    const Spacer(),
                    if (product.category.isNotEmpty)
                      Row(
                        children: [
                          Icon(Icons.sell_outlined, size: 11, color: theme.accent),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              product.category,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                                color: theme.textSecondary,
                              ),
                            ),
                          ),
                        ],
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

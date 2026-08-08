import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/CompanyDetailScreen.dart';
import '../viewmodel/company_viewmodel.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/network/image_builder.dart';
import '../../../core/widgets/premium_detail_widgets.dart';
import '../model/company_modeel.dart';

class AllCompaniesScreen extends ConsumerStatefulWidget {
  final String exhibitionId;

  const AllCompaniesScreen({super.key, required this.exhibitionId});

  @override
  ConsumerState<AllCompaniesScreen> createState() => _AllCompaniesScreenState();
}

class _AllCompaniesScreenState extends ConsumerState<AllCompaniesScreen> {
  bool _isGridView = true;

  @override
  Widget build(BuildContext context) {
    final companiesState = ref.watch(companyListProvider(widget.exhibitionId));

    return Scaffold(
      backgroundColor: AppThemeColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            elevation: 0,
            backgroundColor: AppThemeColors.primary,
            expandedHeight: 118.h,
            leading: Padding(
              padding: EdgeInsets.only(left: 8.w, top: 6.h, bottom: 6.h),
              child: PremiumNavButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onTap: () => Navigator.pop(context),
              ),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(right: 12.w, top: 6.h, bottom: 6.h),
                child: PremiumNavButton(
                  icon: _isGridView ? Icons.view_agenda_rounded : Icons.grid_view_rounded,
                  onTap: () => setState(() => _isGridView = !_isGridView),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.only(left: 56.w, bottom: 16.h, right: 56.w),
              title: Text(
                'Participating Companies',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  DecoratedBox(decoration: BoxDecoration(gradient: AppThemeColors.navyGradient)),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 3,
                      decoration: const BoxDecoration(gradient: AppThemeColors.goldGradient),
                    ),
                  ),
                ],
              ),
            ),
          ),
          companiesState.when(
            data: (companies) {
              if (companies.isEmpty) {
                return SliverFillRemaining(
                  child: PremiumEmptyState(
                    icon: Icons.business_outlined,
                    message: 'No companies found for this exhibition',
                  ),
                );
              }
              return SliverPadding(
                padding: EdgeInsets.all(16.w),
                sliver: _isGridView ? _buildGridSliver(companies) : _buildListSliver(companies),
              );
            },
            loading: () => const SliverFillRemaining(child: PremiumLoader()),
            error: (err, stack) => SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 44, color: AppThemeColors.accent),
                    SizedBox(height: 12.h),
                    Text(
                      'Error: $err',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppThemeColors.accent, fontSize: 12.sp),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),
        ],
      ),
    );
  }

  // ================= GRID VIEW =================

  Widget _buildGridSliver(List<Company> companies) {
    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14.w,
        mainAxisSpacing: 14.h,
        childAspectRatio: 0.68,
      ),
      delegate: SliverChildBuilderDelegate(
        (_, index) => _GridCompanyCard(company: companies[index]),
        childCount: companies.length,
      ),
    );
  }

  // ================= LIST VIEW =================

  Widget _buildListSliver(List<Company> companies) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, index) => Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: _ListCompanyCard(company: companies[index]),
        ),
        childCount: companies.length,
      ),
    );
  }
}

class _GridCompanyCard extends StatelessWidget {
  final Company company;
  const _GridCompanyCard({required this.company});

  @override
  Widget build(BuildContext context) {
    final imageUrl = company.imageUrl;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CompanyDetailScreen(companyId: company.id)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppThemeColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppThemeColors.primary.withOpacity(0.10),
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
                    imageUrl: imageUrl,
                    height: 128.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, Colors.black.withOpacity(0.32)],
                          stops: const [0.55, 1.0],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  if (company.stallNo != null && company.stallNo!.isNotEmpty)
                    Positioned(
                      left: 8.w,
                      bottom: 8.h,
                      child: SolidBadge(label: 'Stall ${company.stallNo}', color: AppThemeColors.gold),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(11.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w800,
                        color: AppThemeColors.textPrimary,
                        height: 1.25,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(Icons.storefront_outlined, size: 11, color: AppThemeColors.accent),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            company.nature,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: AppThemeColors.textSecondary,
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

class _ListCompanyCard extends StatelessWidget {
  final Company company;
  const _ListCompanyCard({required this.company});

  @override
  Widget build(BuildContext context) {
    final imageUrl = company.imageUrl;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CompanyDetailScreen(companyId: company.id)),
      ),
      child: Container(
        height: 118.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppThemeColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppThemeColors.primary.withOpacity(0.08),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.horizontal(left: Radius.circular(18.r)),
              child: ApiImage(
                imageUrl: imageUrl,
                width: 108.w,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      company.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: AppThemeColors.textPrimary,
                      ),
                    ),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 4.h,
                      children: [
                        PremiumChip(
                          icon: Icons.storefront_outlined,
                          label: company.nature,
                          color: AppThemeColors.accent,
                          maxWidth: 140.w,
                        ),
                        if (company.stallNo != null && company.stallNo!.isNotEmpty)
                          PremiumChip(
                            icon: Icons.pin_drop_outlined,
                            label: 'Stall ${company.stallNo}',
                            color: AppThemeColors.gold,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: Icon(Icons.arrow_forward_ios_rounded, size: 13, color: AppThemeColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

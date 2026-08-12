import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
import '../viewmodel/company_viewmodel.dart';
import 'all_companies_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/network/image_builder.dart';
import '../../../core/widgets/premium_detail_widgets.dart';
import 'CompanyDetailScreen.dart';

class CompanyListSection extends ConsumerWidget {
  final String exhibitionId;

  const CompanyListSection({super.key, required this.exhibitionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companiesState = ref.watch(companyListProvider(exhibitionId));
    final theme = context.appTheme;

    return companiesState.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: PremiumLoader(),
      ),
      error: (e, _) => Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Text(
          "Error: $e",
          style: TextStyle(color: theme.accent, fontSize: 12.sp),
        ),
      ),
      data: (companies) {
        if (companies.isEmpty) {
          return const PremiumEmptyState(
            icon: Icons.business_outlined,
            message: 'No companies listed yet',
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${companies.length} exhibitor${companies.length == 1 ? '' : 's'}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.textSecondary,
                    letterSpacing: 0.3,
                  ),
                ),
                ViewAllPill(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AllCompaniesScreen(exhibitionId: exhibitionId),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 14.h),
            SizedBox(
              height: 228.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: companies.length > 8 ? 8 : companies.length,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (_, index) => _CompanyPreviewCard(company: companies[index]),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CompanyPreviewCard extends StatelessWidget {
  final Company company;
  const _CompanyPreviewCard({required this.company});

  @override
  Widget build(BuildContext context) {
    final imageUrl = company.imageUrl;
    final theme = context.appTheme;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CompanyDetailScreen(companyId: company.id),
        ),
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
                  imageUrl: imageUrl,
                  height: 110.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.35),
                        ],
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
                    child: SolidBadge(
                      label: 'Stall ${company.stallNo}',
                      color: theme.accentGold,
                    ),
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
                    company.name,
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
                  Row(
                    children: [
                      Icon(Icons.storefront_outlined, size: 11, color: theme.accent),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          company.nature,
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

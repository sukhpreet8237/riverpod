import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/premium_detail_widgets.dart';
import 'package:riverpod_sm_practise/features/auth/model/product_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/product_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/product_viewmodel.dart';

class ProductListScreen extends ConsumerWidget {
  final String companyId;

  const ProductListScreen({super.key, required this.companyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productListProvider(companyId));

    return Scaffold(
      backgroundColor: AppThemeColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            elevation: 0,
            backgroundColor: AppThemeColors.primary,
            expandedHeight: 108.h,
            leading: Padding(
              padding: EdgeInsets.only(left: 8.w, top: 6.h, bottom: 6.h),
              child: PremiumNavButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onTap: () => Navigator.pop(context),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.only(left: 56.w, bottom: 16.h, right: 16.w),
              title: Text(
                'All Products',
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
          productsState.when(
            data: (products) {
              if (products.isEmpty) {
                return const SliverFillRemaining(
                  child: PremiumEmptyState(
                    icon: Icons.inventory_2_outlined,
                    message: 'No products available',
                  ),
                );
              }
              return SliverPadding(
                padding: EdgeInsets.all(16.w),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14.w,
                    mainAxisSpacing: 14.h,
                    childAspectRatio: 0.68,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (_, index) => _ProductGridCard(product: products[index]),
                    childCount: products.length,
                  ),
                ),
              );
            },
            loading: () => const SliverFillRemaining(child: PremiumLoader()),
            error: (err, stack) => SliverFillRemaining(
              child: Center(
                child: Text(
                  'Error: $err',
                  style: TextStyle(color: AppThemeColors.accent, fontSize: 12.sp),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),
        ],
      ),
    );
  }
}

class _ProductGridCard extends StatelessWidget {
  final Product product;
  const _ProductGridCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: product.id)),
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
                    imageUrl: product.productUrl ?? '',
                    height: 128.h,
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
                padding: EdgeInsets.all(11.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.sp,
                        color: AppThemeColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      product.details,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5.sp,
                        color: AppThemeColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const Spacer(),
                    if (product.category.isNotEmpty)
                      Row(
                        children: [
                          Icon(Icons.sell_outlined, size: 11, color: AppThemeColors.accent),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              product.category,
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

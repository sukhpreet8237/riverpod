import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/premium_detail_widgets.dart';
import 'package:riverpod_sm_practise/features/auth/model/product_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/product_viewmodel.dart';

class ProductDetailScreen extends ConsumerWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productState = ref.watch(productDetailProvider(productId));
    final theme = context.appTheme;

    return Scaffold(
      backgroundColor: theme.bg,
      body: productState.when(
        loading: () => const PremiumLoader(),
        error: (err, _) => Center(
          child: Text('Error: $err', style: TextStyle(color: theme.accent, fontSize: 13.sp)),
        ),
        data: (product) => _ProductDetailBody(product: product),
      ),
    );
  }
}

class _ProductDetailBody extends StatefulWidget {
  final Product product;
  const _ProductDetailBody({required this.product});

  @override
  State<_ProductDetailBody> createState() => _ProductDetailBodyState();
}

class _ProductDetailBodyState extends State<_ProductDetailBody> {
  final ScrollController _scroll = ScrollController();
  double _heroOpacity = 1.0;
  static const double _heroHeight = 320.0;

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

  Product get product => widget.product;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Stack(
      children: [
        CustomScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _ProductHero(product: product)),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),

                    Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        color: theme.textMain,
                        height: 1.25,
                      ),
                    ),
                    SizedBox(height: 10.h),

                    Row(
                      children: [
                        PriceTag(amount: '₹${product.price.toStringAsFixed(0)}'),
                        if (product.category.isNotEmpty) ...[
                          SizedBox(width: 8.w),
                          PremiumChip(
                            icon: Icons.sell_outlined,
                            label: product.category,
                            color: theme.accent,
                          ),
                        ],
                      ],
                    ),

                    SizedBox(height: 24.h),

                    if (product.details.isNotEmpty) ...[
                      PremiumSectionHeader(icon: Icons.description_outlined, title: 'Product Details'),
                      SizedBox(height: 14.h),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: theme.cardBg,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(color: theme.border, width: 1),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3)),
                          ],
                        ),
                        child: Text(
                          product.details,
                          textAlign: TextAlign.justify,
                          style: TextStyle(fontSize: 13.5.sp, height: 1.75, color: theme.textMain),
                        ),
                      ),
                    ],

                    SizedBox(height: 60.h),
                  ],
                ),
              ),
            ),
          ],
        ),

        PremiumFloatingTopBar(
          scrollOpacity: 1 - _heroOpacity,
          title: product.name,
          onBack: () {
            SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.light,
            ));
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}

class _ProductHero extends StatelessWidget {
  final Product product;
  const _ProductHero({required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      height: screenHeight * 0.4,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            color: Colors.white,
            child: ApiImage(
              imageUrl: product.productUrl ?? '',
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
            ),
          ),

          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.30),
                  Colors.transparent,
                  Colors.black.withOpacity(0.55),
                ],
                stops: const [0.0, 0.35, 1.0],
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

          if (product.category.isNotEmpty)
            Positioned(
              left: 18,
              bottom: 18,
              child: SolidBadge(label: product.category, color: theme.primary),
            ),

          Positioned(
            right: 18,
            bottom: 18,
            child: PriceTag(amount: '₹${product.price.toStringAsFixed(0)}'),
          ),
        ],
      ),
    );
  }
}

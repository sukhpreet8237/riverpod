import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/CompanyDetailScreen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/location_filter_sheet.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/monthly_exhibitions_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/product_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/this_week_screen.dart';
import 'package:riverpod_sm_practise/features/search_bar/search_viewmodel.dart';

import 'explore_constants.dart';

// =============================================================================
// SEARCH HEADER
// =============================================================================
class ExploreSearchHeader extends ConsumerStatefulWidget {
  final AppTheme theme;
  const ExploreSearchHeader({super.key, required this.theme});
  @override
  ConsumerState<ExploreSearchHeader> createState() => _ExploreSearchHeaderState();
}

class _ExploreSearchHeaderState extends ConsumerState<ExploreSearchHeader> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();
  Timer? _debounce;
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus && _controller.text.trim().isEmpty)
        _removeOverlay();
    });
  }

  @override
  void dispose() {
    _removeOverlay();
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _showOverlay() {
    _removeOverlay();
    _overlayEntry = OverlayEntry(
      builder: (_) => SearchOverlay(
          link: _layerLink,
          ref: ref,
          theme: widget.theme,
          onTap: _onResultTap,
          onClose: _removeOverlay),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _onSearchChanged(String v) {
    _debounce?.cancel();
    if (v.trim().isEmpty) {
      ref.read(searchProvider.notifier).clear();
      _removeOverlay();
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 600), () {
      ref.read(searchProvider.notifier).search(v.trim());
      _showOverlay();
    });
  }

  void _clearSearch() {
    _controller.clear();
    _debounce?.cancel();
    ref.read(searchProvider.notifier).clear();
    _removeOverlay();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void _onResultTap(String type, Map<String, dynamic> item) {
    _removeOverlay();
    _controller.clear();
    _debounce?.cancel();
    ref.read(searchProvider.notifier).clear();
    FocusManager.instance.primaryFocus?.unfocus();
    Future.delayed(const Duration(milliseconds: 50), () {
      if (!mounted) return;
      switch (type) {
        case 'exhibition':
          final ex = Exhibition(
            id: item['_id'] ?? '',
            exhibitionName: item['exhibition_name'] ?? '',
            addedBy: item['addedBy'] ?? '',
            exhibitionAddress: item['exhibition_address'] ?? '',
            category: item['category'] ?? '',
            venue: item['venue'] ?? '',
            startingDate: item['starting_date'] != null
                ? DateTime.tryParse(item['starting_date']) ?? DateTime.now()
                : DateTime.now(),
            endingDate: item['ending_date'] != null
                ? DateTime.tryParse(item['ending_date']) ?? DateTime.now()
                : DateTime.now(),
            createdBy: item['createdby'] ?? '',
            aboutExhibition: item['about_exhibition'] ?? '',
            exhibitionUrl: item['exhibtion_url'],
            layoutUrl: item['layout_url'],
            speakers: item['speakers'],
            session: item['session'],
            sponsor: item['sponsor'],
            privacyPolicy: item['privacy_policy'],
            partners: item['partners'],
            termsOfService: item['terms_of_service'],
            support: item['Support'],
            email: item['email'],
            createdAt: item['createdAt'] != null
                ? DateTime.tryParse(item['createdAt']) ?? DateTime.now()
                : DateTime.now(),
            updatedAt: item['updatedAt'] != null
                ? DateTime.tryParse(item['updatedAt']) ?? DateTime.now()
                : DateTime.now(),
            v: item['__v'] ?? 0, aboutOrganiser: item['about_organiser'] ?? '',
          );
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => ExhibitionDetailScreen(
                      exhibitionId: ex.id ?? "", event: ex)));
          break;
        case 'company':
          final id = item['_id'] ?? '';
          if (id.isNotEmpty)
            Navigator.push(context, MaterialPageRoute(builder: (_) => CompanyDetailScreen(companyId: id)));
          break;
        case 'product':
          final id = item['_id'] ?? '';
          if (id.isNotEmpty)
            Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: id)));
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(searchProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        AppToast.error(context, 'Could not connect. Try again.');
      }
    });
    final searchState = ref.watch(searchProvider);
    if (searchState.isVisible &&
        _controller.text.trim().isNotEmpty &&
        _overlayEntry == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showOverlay());
    }
    if (!searchState.isVisible && _overlayEntry != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _removeOverlay());
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(kH.w, 14.h, kH.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top row: heading + filter button ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Eyebrow
                    Row(
                      children: [
                        Container(
                          width: 4.w,
                          height: 4.w,
                          decoration: BoxDecoration(
                              color: widget.theme.accent,
                              shape: BoxShape.circle),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          'TODAY IN EXHIBITIONS',
                          style: TextStyle(
                              fontSize: 9.5.sp,
                              color: widget.theme.accent,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    // Hero headline — large, weighted, tight
                    Text(
                      'Discover\nexhibitions near you',
                      style: TextStyle(
                          fontSize: 26.sp,
                          fontWeight: FontWeight.w800,
                          color: widget.theme.textMain,
                          height: 1.15,
                          letterSpacing: -.5),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              GestureDetector(
                onTap: () => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const LocationFilterSheet()),
                child: Container(
                  width: 46.w,
                  height: 46.w,
                  decoration: BoxDecoration(
                    color: widget.theme.primary,
                    borderRadius: BorderRadius.circular(13.r),
                    boxShadow: [
                      BoxShadow(
                          color: widget.theme.primary.withOpacity(.22),
                          blurRadius: 14,
                          offset: const Offset(0, 5))
                    ],
                  ),
                  child: Icon(Icons.tune_rounded,
                      size: 20, color: widget.theme.accentGold),
                ),
              ),
            ],
          ),

          SizedBox(height: 18.h),

          // ── Search bar ──
          CompositedTransformTarget(
            link: _layerLink,
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                color: widget.theme.surface,
                borderRadius: BorderRadius.circular(13.r),
                border: Border.all(color: widget.theme.border, width: .8),
                boxShadow: [
                  BoxShadow(
                      color: widget.theme.shadow,
                      blurRadius: 12,
                      offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  SizedBox(width: 14.w),
                  searchState.isLoading
                      ? SizedBox(
                      width: 17.w,
                      height: 17.w,
                      child: CircularProgressIndicator(
                          strokeWidth: 1.8, color: widget.theme.accent))
                      : Icon(Icons.search_rounded,
                      size: 19, color: widget.theme.textMuted),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      textInputAction: TextInputAction.search,
                      onChanged: _onSearchChanged,
                      style: TextStyle(
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w500,
                          color: widget.theme.textMain),
                      decoration: InputDecoration(
                        hintText: 'Search events, brands, venues…',
                        hintStyle: TextStyle(
                            fontSize: 13.sp,
                            color: widget.theme.textMuted,
                            fontWeight: FontWeight.w400),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  if (_controller.text.isNotEmpty)
                    GestureDetector(
                      onTap: _clearSearch,
                      child: Container(
                        margin: EdgeInsets.only(right: 10.w),
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                            color: widget.theme.divider,
                            shape: BoxShape.circle),
                        child: Icon(Icons.close_rounded,
                            size: 13, color: widget.theme.textSecondary),
                      ),
                    )
                  else
                    Container(
                      margin: EdgeInsets.only(right: 10.w),
                      padding: EdgeInsets.symmetric(
                          horizontal: 7.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: widget.theme.primary.withOpacity(.08),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text('AI',
                          style: TextStyle(
                              fontSize: 8.5.sp,
                              color: widget.theme.primaryAccent,
                              fontWeight: FontWeight.w800,
                              letterSpacing: .5)),
                    ),
                  SizedBox(width: 2.w),
                ],
              ),
            ),
          ),

          SizedBox(height: 14.h),
          DiscoveryChips(theme: widget.theme),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }
}

// =============================================================================
// DISCOVERY CHIPS
// =============================================================================
class DiscoveryChips extends StatelessWidget {
  final AppTheme theme;
  const DiscoveryChips({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    final chips = [
      (Icons.business_center_rounded, 'Trade shows', theme.primary, true, null),
      (Icons.calendar_month_rounded, 'This week', theme.accent, false,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ThisWeekScreen()))),
      (Icons.calendar_view_month_rounded, 'Monthly', theme.sage, false,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MonthlyExhibitionsScreen()))),
    ];
    return SizedBox(
      height: 34.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: chips.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (_, i) {
          final chip = chips[i];
          final active = chip.$4;
          final onTap = chip.$5;
          return GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: active ? chip.$3 : chip.$3.withOpacity(.06),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                    color: active ? chip.$3 : chip.$3.withOpacity(.2),
                    width: .8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(chip.$1, size: 12, color: active ? Colors.white : chip.$3),
                  SizedBox(width: 5.w),
                  Text(chip.$2,
                      style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: active ? Colors.white : chip.$3)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// =============================================================================
// SEARCH OVERLAY
// =============================================================================
class SearchOverlay extends ConsumerWidget {
  final LayerLink link;
  final WidgetRef ref;
  final AppTheme theme;
  final void Function(String type, Map<String, dynamic> item) onTap;
  final VoidCallback onClose;

  const SearchOverlay({
    super.key,
    required this.link,
    required this.ref,
    required this.theme,
    required this.onTap,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchState = ref.watch(searchProvider);
    final sw = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onClose,
      behavior: HitTestBehavior.translucent,
      child: Stack(
        children: [
          CompositedTransformFollower(
            link: link,
            showWhenUnlinked: false,
            offset: Offset(0, 52.h),
            child: GestureDetector(
              onTap: () {},
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: sw - (kH * 2).w,
                  constraints: BoxConstraints(maxHeight: 370.h),
                  decoration: BoxDecoration(
                    color: theme.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: theme.border, width: .8),
                    boxShadow: [
                      BoxShadow(
                          color: theme.shadow,
                          blurRadius: 22,
                          offset: const Offset(0, 8))
                    ],
                  ),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: _buildBody(searchState)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(SearchState state) {
    if (state.isLoading) {
      return Padding(
          padding: EdgeInsets.symmetric(vertical: 22.h),
          child: Center(
              child: CircularProgressIndicator(
                  strokeWidth: 1.8, color: theme.accent)));
    }
    if (state.error != null) {
      return Padding(
          padding: EdgeInsets.all(14.w),
          child: Row(children: [
            Icon(Icons.wifi_off_rounded, size: 13, color: theme.textSecondary),
            SizedBox(width: 8.w),
            Text('Could not connect. Try again.',
                style: TextStyle(fontSize: 11.5.sp, color: theme.textSecondary)),
          ]));
    }
    if (state.result == null || state.result!.isEmpty) {
      return Padding(
          padding: EdgeInsets.all(14.w),
          child: Row(children: [
            Icon(Icons.search_off_rounded, size: 13, color: theme.textSecondary),
            SizedBox(width: 8.w),
            Expanded(
                child: Text('No results found for "${state.query}"',
                    style: TextStyle(
                        fontSize: 11.5.sp, color: theme.textSecondary))),
          ]));
    }

    final rows = <Widget>[];
    if (state.result!.exhibitions.isNotEmpty) {
      rows.add(SearchCatHeader(
          icon: Icons.event_rounded, label: 'Exhibitions',
          count: state.result!.exhibitions.length, theme: theme));
      for (final ex in state.result!.exhibitions)
        rows.add(SearchRow(item: ex, type: 'exhibition', theme: theme,
            onTap: () => onTap('exhibition', ex)));
    }
    if (state.result!.companies.isNotEmpty) {
      rows.add(SearchCatHeader(
          icon: Icons.business_rounded, label: 'Companies',
          count: state.result!.companies.length, theme: theme));
      for (final co in state.result!.companies)
        rows.add(SearchRow(item: co, type: 'company', theme: theme,
            onTap: () => onTap('company', co)));
    }
    if (state.result!.products.isNotEmpty) {
      rows.add(SearchCatHeader(
          icon: Icons.inventory_2_rounded, label: 'Products',
          count: state.result!.products.length, theme: theme));
      for (final pr in state.result!.products)
        rows.add(SearchRow(item: pr, type: 'product', theme: theme,
            onTap: () => onTap('product', pr)));
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 4.h),
      itemCount: rows.length,
      itemBuilder: (_, i) => rows[i],
    );
  }
}

class SearchCatHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  final AppTheme theme;
  const SearchCatHeader({super.key, required this.icon, required this.label,
    required this.count, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(13.w, 8.h, 13.w, 5.h),
      color: theme.divider,
      child: Row(children: [
        Icon(icon, size: 11, color: theme.accent),
        SizedBox(width: 5.w),
        Text(label.toUpperCase(),
            style: TextStyle(
                fontSize: 7.5.sp, fontWeight: FontWeight.w800,
                color: theme.accent, letterSpacing: 1.1)),
        const Spacer(),
        Text('$count found',
            style: TextStyle(fontSize: 7.5.sp, color: theme.textSecondary)),
      ]),
    );
  }
}

class SearchRow extends StatelessWidget {
  final Map<String, dynamic> item;
  final String type;
  final AppTheme theme;
  final VoidCallback onTap;
  const SearchRow({super.key, required this.item, required this.type,
    required this.theme, required this.onTap});

  @override
  Widget build(BuildContext context) {
    String name, sub, imageUrl;
    IconData icon;
    Color iconColor;

    switch (type) {
      case 'exhibition':
        name = item['exhibition_name'] ?? 'Unknown';
        sub = [item['venue'] ?? '', item['city'] ?? '']
            .where((e) => e.isNotEmpty)
            .join(', ');
        imageUrl = item['exhibtion_url'] ?? '';
        icon = Icons.event_rounded;
        iconColor = theme.accent;
        break;
      case 'company':
        name = item['name'] ?? item['company_name'] ?? 'Unknown';
        sub = item['address'] ?? '';
        imageUrl = item['company_url'] ?? '';
        icon = Icons.business_rounded;
        iconColor = theme.primaryLight;
        break;
      default:
        name = item['name'] ?? item['product_name'] ?? 'Unknown';
        sub = item['price'] != null ? '₹${item['price']}' : '';
        imageUrl = item['product_url'] ?? '';
        icon = Icons.inventory_2_rounded;
        iconColor = theme.textMuted;
    }

    return InkWell(
      onTap: onTap,
      splashColor: theme.accent.withOpacity(.05),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 9.h),
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: imageUrl.isNotEmpty
                ? Container(
                  color: Colors.white,
                  child: Image.network(imageUrl,
                  width: 40.w, height: 40.w, fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                      _placeholder(icon, iconColor)),
                )
                : _placeholder(icon, iconColor),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.textMain)),
                if (sub.isNotEmpty) ...[
                  SizedBox(height: 2.h),
                  Text(sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 9.5.sp, color: theme.textSecondary)),
                ],
              ],
            ),
          ),
          SizedBox(width: 6.w),
          Icon(Icons.arrow_forward_ios_rounded,
              size: 9, color: theme.textSecondary),
        ]),
      ),
    );
  }

  Widget _placeholder(IconData icon, Color color) => Container(
    width: 40.w,
    height: 40.w,
    decoration: BoxDecoration(
        color: color.withOpacity(.07),
        borderRadius: BorderRadius.circular(8.r)),
    child: Icon(icon, size: 17, color: color.withOpacity(.28)),
  );
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:google_fonts/google_fonts.dart';
// import '../../../../core/theme/app_colors.dart';
//
// class ClassyAppBar extends StatefulWidget implements PreferredSizeWidget {
//   const ClassyAppBar({super.key});
//
//   @override
//   Size get preferredSize => Size.fromHeight(130.h);
//
//   @override
//   State<ClassyAppBar> createState() => _ClassyAppBarState();
// }
//
// class _ClassyAppBarState extends State<ClassyAppBar> {
//   final TextEditingController _controller = TextEditingController();
//   final FocusNode _focusNode = FocusNode();
//   bool _focused = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _focusNode.addListener(() => setState(() => _focused = _focusNode.hasFocus));
//     _controller.addListener(() => setState(() {}));
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     _focusNode.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: AppColorsNew.navyGradient,
//       ),
//       child: SafeArea(
//         bottom: false,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // ── TOP ROW ───────────────────────────────────────────
//             Padding(
//               padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
//               child: SizedBox(
//                 height: 46.h,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     // MENU BUTTON
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Builder(
//                         builder: (context) => _NavButton(
//                           icon: Icons.menu_rounded,
//                           onTap: () => Scaffold.of(context).openDrawer(),
//                         ),
//                       ),
//                     ),
//
//                     // CENTER LOGO + wordmark
//                     Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Image.asset(
//                           "assets/images/AppIcon.png",
//                           height: 28.h,
//                           fit: BoxFit.contain,
//                         ),
//                         SizedBox(height: 2.h),
//                         // Gold rule under logo
//                         Container(
//                           width: 24.w,
//                           height: 1.5,
//                           decoration: BoxDecoration(
//                             gradient: AppColorsNew.goldGradient,
//                             borderRadius: BorderRadius.circular(1),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     // FILTER BUTTON
//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: _NavButton(
//                         icon: Icons.tune_rounded,
//                         onTap: () {},
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             SizedBox(height: 12.h),
//
//             // ── SEARCH BAR ────────────────────────────────────────
//             Padding(
//               padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
//               child: Container(
//                 height: 42.h,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.10),
//                   borderRadius: BorderRadius.circular(22),
//                   border: Border.all(
//                     color: _focused
//                         ? AppColorsNew.gold
//                         : Colors.white.withOpacity(0.18),
//                     width: 1.2,
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     SizedBox(width: 14.w),
//                     Icon(
//                       Icons.search_rounded,
//                       size: 18,
//                       color: _focused
//                           ? AppColorsNew.gold
//                           : Colors.white.withOpacity(0.55),
//                     ),
//                     SizedBox(width: 10.w),
//                     Expanded(
//                       child: TextField(
//                         controller: _controller,
//                         focusNode: _focusNode,
//                         style: TextStyle(
//                           fontSize: 13.sp,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.white,
//
//                         ),
//
//                         decoration: InputDecoration(
//                           hintText: "Search exhibitions...",
//                           hintStyle: TextStyle(
//                             fontSize: 13.sp,
//                             color: Colors.white.withOpacity(0.45),
//                           ),
//                           border: InputBorder.none,
//                           isDense: true,
//                         ),
//                       ),
//                     ),
//                     if (_controller.text.isNotEmpty)
//                       GestureDetector(
//                         onTap: () => _controller.clear(),
//                         child: Padding(
//                           padding: EdgeInsets.only(right: 14.w),
//                           child: Icon(
//                             Icons.close_rounded,
//                             size: 16,
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//
//             // ── GOLD BOTTOM RULE ──────────────────────────────────
//             Container(
//               height: 1,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.transparent,
//                     AppColorsNew.gold.withOpacity(0.6),
//                     Colors.transparent,
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _NavButton extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   const _NavButton({required this.icon, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 38,
//         height: 38,
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.10),
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: Colors.white.withOpacity(0.18),
//             width: 1,
//           ),
//         ),
//         child: Icon(icon, size: 18, color: Colors.white),
//       ),
//     );
//   }
// }



import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/search_bar/search_viewmodel.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../features/auth/model/exhibition_model.dart';
import '../../../../features/auth/presentation/exhibition_detail_screen.dart';
import '../../../../features/auth/presentation/CompanyDetailScreen.dart';
import '../../../../features/auth/presentation/product_detail_screen.dart';

class ClassyAppBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const ClassyAppBar({super.key});

  @override
  // ✅ Height increased to accommodate dropdown overlay anchor
  Size get preferredSize => Size.fromHeight(130.h);

  @override
  ConsumerState<ClassyAppBar> createState() => _ClassyAppBarState();
}

class _ClassyAppBarState extends ConsumerState<ClassyAppBar> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink(); // ✅ links overlay to search bar
  bool _focused = false;
  Timer? _debounce;
  OverlayEntry? _overlayEntry; // ✅ overlay for dropdown

  // ── Keyboard dismiss ──────────────────────────────────────
  void _dismissKeyboard() {
    _focusNode.unfocus();
    FocusScope.of(context).unfocus();
  }

  // ── Show overlay dropdown ─────────────────────────────────
  void _showOverlay() {
    _removeOverlay();
    final overlay = Overlay.of(context);
    _overlayEntry = OverlayEntry(
      builder: (_) => _DropdownOverlay(
        link: _layerLink,
        ref: ref,
        onTap: _onResultTap,
        onClose: _removeOverlay,
      ),
    );
    overlay.insert(_overlayEntry!);
  }

  // ── Remove overlay dropdown ───────────────────────────────
  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  // ── Debounced search ──────────────────────────────────────
  void _onSearchChanged(String value) {
    _debounce?.cancel();
    if (value.trim().isEmpty) {
      ref.read(searchProvider.notifier).clear();
      _removeOverlay();
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 500), () {
      ref.read(searchProvider.notifier).search(value.trim());
      _showOverlay(); // ✅ show overlay after search triggered
    });
  }

  // ── Clear search ──────────────────────────────────────────
  void _clearSearch() {
    _controller.clear();
    _debounce?.cancel();
    ref.read(searchProvider.notifier).clear();
    _removeOverlay();
    _dismissKeyboard();
  }

  // ── Navigate by result type ───────────────────────────────
  void _onResultTap(String type, Map<String, dynamic> item) {
    // ✅ Remove overlay AND clear FIRST before navigating
    _removeOverlay();
    _controller.clear();
    _debounce?.cancel();
    ref.read(searchProvider.notifier).clear();
    _dismissKeyboard();

    // ✅ Small delay ensures overlay is fully gone before push
    Future.delayed(const Duration(milliseconds: 50), () {
      if (!mounted) return;

      switch (type) {
        case 'exhibition':
          final exhibition = Exhibition(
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
                exhibitionId: exhibition.id ?? "",
                event: exhibition,
              ),
            ),
          );
          break;

        case 'company':
          final companyId = item['_id'] ?? '';
          if (companyId.isNotEmpty) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CompanyDetailScreen(companyId: companyId),
              ),
            );
          }
          break;

        case 'product':
          final productId = item['_id'] ?? '';
          if (productId.isNotEmpty) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailScreen(productId: productId),
              ),
            );
          }
          break;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() => _focused = _focusNode.hasFocus);
      // ✅ Only hide if focus lost AND search bar is empty
      if (!_focusNode.hasFocus && _controller.text.trim().isEmpty) {
        _removeOverlay();
      }
    });
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _removeOverlay();
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    // ✅ Listen to search state to refresh overlay
    final searchState = ref.watch(searchProvider);
    if (searchState.isVisible &&
        _controller.text.trim().isNotEmpty &&
        _overlayEntry == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showOverlay());
    }
    if (!searchState.isVisible && _overlayEntry != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _removeOverlay());
    }

    return GestureDetector(
      onTap: _dismissKeyboard,
      behavior: HitTestBehavior.translucent,
      child: Container(
        decoration: BoxDecoration(gradient: theme.navyGradient),
        child: SafeArea(
          bottom: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // ── TOP ROW ───────────────────────────────────
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
                child: SizedBox(
                  height: 46.h,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Builder(
                          builder: (ctx) => _NavButton(
                            icon: Icons.menu_rounded,
                            onTap: () {
                              _dismissKeyboard();
                              _removeOverlay();
                              Scaffold.of(ctx).openDrawer();
                            },
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "assets/images/AppIcon.png",
                            height: 28.h,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(height: 2.h),
                          Container(
                            width: 24.w,
                            height: 1.5,
                            decoration: BoxDecoration(
                              gradient: theme.goldGradient,
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: _NavButton(
                          icon: Icons.tune_rounded,
                          onTap: () {
                            _removeOverlay();
                            _dismissKeyboard();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              // ── SEARCH BAR ────────────────────────────────
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
                child: CompositedTransformTarget(
                  link: _layerLink, // ✅ anchor for overlay
                  child: Container(
                    height: 42.h,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: _focused
                            ? theme.accentGold
                            : Colors.white.withOpacity(0.18),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 14.w),
                        searchState.isLoading
                            ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: theme.accentGold,
                          ),
                        )
                            : Icon(
                          Icons.search_rounded,
                          size: 18,
                          color: _focused
                              ? theme.accentGold
                              : Colors.white.withOpacity(0.55),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            focusNode: _focusNode,
                            textInputAction: TextInputAction.search,
                            onChanged: _onSearchChanged,
                            onSubmitted: (_) => _dismissKeyboard(),
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                            decoration: InputDecoration(
                              hintText: "Search exhibitions, companies...",
                              hintStyle: TextStyle(
                                fontSize: 13.sp,
                                color: Colors.white.withOpacity(0.45),
                              ),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                        if (_controller.text.isNotEmpty)
                          GestureDetector(
                            onTap: _clearSearch,
                            child: Padding(
                              padding: EdgeInsets.only(right: 14.w),
                              child: Icon(
                                Icons.close_rounded,
                                size: 16,
                                color: Colors.white.withOpacity(0.6),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              // ── GOLD RULE ─────────────────────────────────
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      theme.accentGold.withOpacity(0.6),
                      Colors.transparent,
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
}

// ─────────────────────────────────────────────────────────────
// OVERLAY DROPDOWN — rendered outside AppBar via Overlay
// ─────────────────────────────────────────────────────────────
class _DropdownOverlay extends ConsumerWidget {
  final LayerLink link;
  final WidgetRef ref;
  final void Function(String type, Map<String, dynamic> item) onTap;
  final VoidCallback onClose;

  const _DropdownOverlay({
    required this.link,
    required this.ref,
    required this.onTap,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;
    final searchState = ref.watch(searchProvider);
    final screenWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      // ✅ Tap outside dropdown closes it
      onTap: onClose,
      behavior: HitTestBehavior.translucent,
      child: Stack(
        children: [
          CompositedTransformFollower(
            link: link,
            showWhenUnlinked: false,
            // ✅ Position dropdown just below the search bar
            offset: Offset(0, 46.h),
            child: GestureDetector(
              // ✅ Prevent tap on dropdown from closing it
              onTap: () {},
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: screenWidth - 32.w,
                  constraints: BoxConstraints(maxHeight: 340.h),
                  decoration: BoxDecoration(
                    color: theme.surface,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: theme.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.16),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14.r),
                    child: _buildBody(theme, searchState),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(AppTheme theme, SearchState state) {
    // Loading
    if (state.isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 28.h),
        child: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: theme.accentGold,
          ),
        ),
      );
    }

    // Error
    if (state.error != null) {
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Icon(Icons.wifi_off_rounded,
                size: 16, color: theme.textMuted),
            SizedBox(width: 8.w),
            Text(
              'Could not connect. Try again.',
              style: TextStyle(
                  fontSize: 12.sp, color: theme.textMuted),
            ),
          ],
        ),
      );
    }

    // No results
    if (state.result == null || state.result!.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Icon(Icons.search_off_rounded,
                size: 16, color: theme.textMuted),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                'No results found for "${state.query}"',
                style: TextStyle(
                    fontSize: 12.sp, color: theme.textMuted),
              ),
            ),
          ],
        ),
      );
    }

    final List<Widget> rows = [];

    // ── EXHIBITIONS ──────────────────────────────────────
    if (state.result!.exhibitions.isNotEmpty) {
      rows.add(_SectionHeader(
        icon: Icons.event_rounded,
        label: 'Exhibitions',
        count: state.result!.exhibitions.length,
      ));
      for (final ex in state.result!.exhibitions) {
        rows.add(_ExhibitionRow(
          item: ex,
          onTap: () => onTap('exhibition', ex),
        ));
      }
    }

    // ── COMPANIES ────────────────────────────────────────
    if (state.result!.companies.isNotEmpty) {
      rows.add(_SectionHeader(
        icon: Icons.business_rounded,
        label: 'Companies',
        count: state.result!.companies.length,
      ));
      for (final co in state.result!.companies) {
        rows.add(_CompanyRow(
          item: co,
          onTap: () => onTap('company', co),
        ));
      }
    }

    // ── PRODUCTS ─────────────────────────────────────────
    if (state.result!.products.isNotEmpty) {
      rows.add(_SectionHeader(
        icon: Icons.inventory_2_rounded,
        label: 'Products',
        count: state.result!.products.length,
      ));
      for (final pr in state.result!.products) {
        rows.add(_ProductRow(
          item: pr,
          onTap: () => onTap('product', pr),
        ));
      }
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

// ─────────────────────────────────────────────────────────────
// Section header
// ─────────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;

  const _SectionHeader({
    required this.icon,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 8.h, 14.w, 6.h),
      color: theme.surfaceAlt,
      child: Row(
        children: [
          Icon(icon, size: 11.sp, color: theme.accentGold),
          SizedBox(width: 5.w),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w700,
              color: theme.accentGold,
              letterSpacing: 1.1,
            ),
          ),
          const Spacer(),
          Container(
            padding:
            EdgeInsets.symmetric(horizontal: 7.w, vertical: 1.5.h),
            decoration: BoxDecoration(
              color: theme.accentGold.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count found',
              style: TextStyle(
                fontSize: 8.5.sp,
                fontWeight: FontWeight.w700,
                color: theme.accentGold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ─────────────────────────────────────────────────────────────
// Exhibition row — shows: name, venue, city+country, date, category
// REMOVED: email, addedBy, url, createdBy, etc.
// ─────────────────────────────────────────────────────────────
class _ExhibitionRow extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onTap;

  const _ExhibitionRow({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final name     = item['exhibition_name'] ?? 'Unknown';
    final venue    = item['venue'] ?? '';
    final city     = item['city'] ?? '';
    final country  = item['country'] ?? '';
    final category = item['category'] ?? '';
    final imageUrl = item['exhibtion_url'] ?? '';
    final startDate = item['starting_date'] != null
        ? item['starting_date'].toString().split('T').first
        : '';
    final endDate = item['ending_date'] != null
        ? item['ending_date'].toString().split('T').first
        : '';

    return InkWell(
      onTap: onTap,
      splashColor: theme.accentGold.withOpacity(0.06),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: imageUrl.isNotEmpty
                  ? Image.network(
                imageUrl,
                width: 48.w,
                height: 48.w,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _imgPlaceholder(
                    Icons.event_rounded, theme.primaryAccent),
              )
                  : _imgPlaceholder(Icons.event_rounded, theme.primaryAccent),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Name ──────────────────────────────────
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textMain,
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // ── Category badge ─────────────────────────
                  if (category.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 6.w, vertical: 1.5.h),
                      decoration: BoxDecoration(
                        color: theme.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 8.5.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.primaryAccent,
                        ),
                      ),
                    ),

                  SizedBox(height: 3.h),

                  // ── Venue ──────────────────────────────────
                  if (venue.isNotEmpty)
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 9.sp, color: theme.accentGold),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            [venue, city, country]
                                .where((e) => e.isNotEmpty)
                                .join(', '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 9.sp,
                                color: theme.textSecondary),
                          ),
                        ),
                      ],
                    ),

                  SizedBox(height: 3.h),

                  // ── Date range ─────────────────────────────
                  if (startDate.isNotEmpty)
                    Row(
                      children: [
                        Icon(Icons.calendar_today_rounded,
                            size: 9.sp, color: theme.accentGold),
                        SizedBox(width: 2.w),
                        Text(
                          endDate.isNotEmpty
                              ? '$startDate → $endDate'
                              : startDate,
                          style: TextStyle(
                              fontSize: 9.sp,
                              color: theme.textSecondary),
                        ),
                      ],
                    ),
                ],
              ),
            ),

            SizedBox(width: 6.w),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 10.sp, color: theme.textSecondary),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Company row — shows: name, nature, address, category
// REMOVED: email, phone, website, url fields
// ─────────────────────────────────────────────────────────────
class _CompanyRow extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onTap;

  const _CompanyRow({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final name     = item['name'] ?? item['company_name'] ?? 'Unknown';
    final nature   = item['nature'] ?? '';
    final address  = item['address'] ?? '';
    final category = item['category'] ?? '';
    final imageUrl = item['company_url'] ?? '';

    return InkWell(
      onTap: onTap,
      splashColor: theme.accentGold.withOpacity(0.06),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: imageUrl.isNotEmpty
                  ? Image.network(
                imageUrl,
                width: 48.w,
                height: 48.w,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _imgPlaceholder(
                    Icons.business_rounded, theme.primaryAccent),
              )
                  : _imgPlaceholder(
                  Icons.business_rounded, theme.primaryAccent),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Name ──────────────────────────────────
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textMain,
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // ── Nature + Category badges ───────────────
                  Row(
                    children: [
                      if (nature.isNotEmpty)
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6.w, vertical: 1.5.h),
                          decoration: BoxDecoration(
                            color: theme.primaryLight.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            nature,
                            style: TextStyle(
                              fontSize: 8.5.sp,
                              fontWeight: FontWeight.w600,
                              color: theme.primaryAccent,
                            ),
                          ),
                        ),
                      if (nature.isNotEmpty && category.isNotEmpty)
                        SizedBox(width: 5.w),
                      if (category.isNotEmpty)
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6.w, vertical: 1.5.h),
                          decoration: BoxDecoration(
                            color: theme.primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            category,
                            style: TextStyle(
                              fontSize: 8.5.sp,
                              fontWeight: FontWeight.w600,
                              color: theme.primaryAccent,
                            ),
                          ),
                        ),
                    ],
                  ),

                  // ── Address ───────────────────────────────
                  if (address.isNotEmpty) ...[
                    SizedBox(height: 3.h),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 9.sp, color: theme.accentGold),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            address,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 9.sp,
                                color: theme.textSecondary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            SizedBox(width: 6.w),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 10.sp, color: theme.textSecondary),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Product row — shows: name, price, category, details snippet
// REMOVED: url, internal IDs, technical fields
// ─────────────────────────────────────────────────────────────
class _ProductRow extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onTap;

  const _ProductRow({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final name     = item['name'] ?? item['product_name'] ?? 'Unknown';
    final price    = item['price'];
    final category = item['category'] ?? '';
    final details  = item['details'] ?? '';
    final imageUrl = item['product_url'] ?? '';

    return InkWell(
      onTap: onTap,
      splashColor: theme.accentGold.withOpacity(0.06),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: imageUrl.isNotEmpty
                  ? Image.network(
                imageUrl,
                width: 48.w,
                height: 48.w,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _imgPlaceholder(
                    Icons.inventory_2_rounded,
                    const Color(0xFF6B6560)),
              )
                  : _imgPlaceholder(
                  Icons.inventory_2_rounded,
                  const Color(0xFF6B6560)),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Name ──────────────────────────────────
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textMain,
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // ── Category badge ─────────────────────────
                  if (category.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 6.w, vertical: 1.5.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B6560).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 8.5.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF6B6560),
                        ),
                      ),
                    ),

                  SizedBox(height: 3.h),

                  // ── Price + details ────────────────────────
                  Row(
                    children: [
                      if (price != null)
                        Text(
                          '₹${price.toString()}',
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.green[700],
                          ),
                        ),
                      if (price != null && details.isNotEmpty)
                        Text(
                          '  •  ',
                          style: TextStyle(
                              fontSize: 9.sp,
                              color: theme.textMuted),
                        ),
                      if (details.isNotEmpty)
                        Expanded(
                          child: Text(
                            details,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 9.sp,
                                color: theme.textSecondary),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(width: 6.w),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 10.sp, color: theme.textSecondary),
          ],
        ),
      ),
    );
  }
}




// ─────────────────────────────────────────────────────────────
// Exhibition row
// ─────────────────────────────────────────────────────────────
// class _ExhibitionRow extends StatelessWidget {
//   final Map<String, dynamic> item;
//   final VoidCallback onTap;
//
//   const _ExhibitionRow({required this.item, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     final name = item['exhibition_name'] ?? 'Unknown';
//     final venue = item['venue'] ?? '';
//     final city = item['city'] ?? '';
//     final country = item['country'] ?? '';
//     final imageUrl = item['exhibtion_url'] ?? '';
//     final startDate = item['starting_date'] != null
//         ? item['starting_date'].toString().split('T').first
//         : '';
//
//     return InkWell(
//       onTap: onTap,
//       splashColor: AppColorsNew.gold.withOpacity(0.06),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8.r),
//               child: imageUrl.isNotEmpty
//                   ? Image.network(
//                 imageUrl,
//                 width: 44.w,
//                 height: 44.w,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) => _imgPlaceholder(
//                     Icons.event_rounded, AppColorsNew.primary),
//               )
//                   : _imgPlaceholder(
//                   Icons.event_rounded, AppColorsNew.primary),
//             ),
//             SizedBox(width: 10.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     name,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.w600,
//                       color: AppColorsNew.textDark,
//                     ),
//                   ),
//                   if (venue.isNotEmpty) ...[
//                     SizedBox(height: 2.h),
//                     Text(
//                       venue,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                           fontSize: 10.sp,
//                           color: AppColorsNew.textMuted),
//                     ),
//                   ],
//                   SizedBox(height: 3.h),
//                   Row(
//                     children: [
//                       if (city.isNotEmpty || country.isNotEmpty) ...[
//                         Icon(Icons.location_on_outlined,
//                             size: 9.sp, color: AppColorsNew.gold),
//                         SizedBox(width: 2.w),
//                         Text(
//                           [city, country]
//                               .where((e) => e.isNotEmpty)
//                               .join(', '),
//                           style: TextStyle(
//                               fontSize: 9.sp,
//                               color: AppColorsNew.textLight),
//                         ),
//                         SizedBox(width: 8.w),
//                       ],
//                       if (startDate.isNotEmpty) ...[
//                         Icon(Icons.calendar_today_rounded,
//                             size: 9.sp, color: AppColorsNew.gold),
//                         SizedBox(width: 2.w),
//                         Text(
//                           startDate,
//                           style: TextStyle(
//                               fontSize: 9.sp,
//                               color: AppColorsNew.textLight),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(width: 6.w),
//             Icon(Icons.arrow_forward_ios_rounded,
//                 size: 10.sp, color: AppColorsNew.textLight),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ─────────────────────────────────────────────────────────────
// // Company row
// // ─────────────────────────────────────────────────────────────
// class _CompanyRow extends StatelessWidget {
//   final Map<String, dynamic> item;
//   final VoidCallback onTap;
//
//   const _CompanyRow({required this.item, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     final name = item['name'] ?? item['company_name'] ?? 'Unknown';
//     final nature = item['nature'] ?? '';
//     final address = item['address'] ?? '';
//     final imageUrl = item['company_url'] ?? '';
//
//     return InkWell(
//       onTap: onTap,
//       splashColor: AppColorsNew.gold.withOpacity(0.06),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8.r),
//               child: imageUrl.isNotEmpty
//                   ? Image.network(
//                 imageUrl,
//                 width: 44.w,
//                 height: 44.w,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) => _imgPlaceholder(
//                     Icons.business_rounded,
//                     AppColorsNew.secondary),
//               )
//                   : _imgPlaceholder(
//                   Icons.business_rounded, AppColorsNew.secondary),
//             ),
//             SizedBox(width: 10.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     name,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.w600,
//                       color: AppColorsNew.textDark,
//                     ),
//                   ),
//                   if (nature.isNotEmpty) ...[
//                     SizedBox(height: 2.h),
//                     Text(
//                       nature,
//                       style: TextStyle(
//                           fontSize: 10.sp,
//                           color: AppColorsNew.textMuted),
//                     ),
//                   ],
//                   if (address.isNotEmpty) ...[
//                     SizedBox(height: 2.h),
//                     Row(
//                       children: [
//                         Icon(Icons.location_on_outlined,
//                             size: 9.sp, color: AppColorsNew.gold),
//                         SizedBox(width: 2.w),
//                         Expanded(
//                           child: Text(
//                             address,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                                 fontSize: 9.sp,
//                                 color: AppColorsNew.textLight),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             SizedBox(width: 6.w),
//             Icon(Icons.arrow_forward_ios_rounded,
//                 size: 10.sp, color: AppColorsNew.textLight),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ─────────────────────────────────────────────────────────────
// // Product row
// // ─────────────────────────────────────────────────────────────
// class _ProductRow extends StatelessWidget {
//   final Map<String, dynamic> item;
//   final VoidCallback onTap;
//
//   const _ProductRow({required this.item, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     final name = item['name'] ?? item['product_name'] ?? 'Unknown';
//     final price = item['price'];
//     final category = item['category'] ?? '';
//     final imageUrl = item['product_url'] ?? '';
//
//     return InkWell(
//       onTap: onTap,
//       splashColor: AppColorsNew.gold.withOpacity(0.06),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8.r),
//               child: imageUrl.isNotEmpty
//                   ? Image.network(
//                 imageUrl,
//                 width: 44.w,
//                 height: 44.w,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) => _imgPlaceholder(
//                     Icons.inventory_2_rounded,
//                     const Color(0xFF6B6560)),
//               )
//                   : _imgPlaceholder(
//                   Icons.inventory_2_rounded,
//                   const Color(0xFF6B6560)),
//             ),
//             SizedBox(width: 10.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     name,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.w600,
//                       color: AppColorsNew.textDark,
//                     ),
//                   ),
//                   if (price != null) ...[
//                     SizedBox(height: 2.h),
//                     Text(
//                       '₹${price.toString()}',
//                       style: TextStyle(
//                         fontSize: 11.sp,
//                         fontWeight: FontWeight.w700,
//                         color: Colors.green[700],
//                       ),
//                     ),
//                   ],
//                   if (category.isNotEmpty) ...[
//                     SizedBox(height: 2.h),
//                     Text(
//                       category,
//                       style: TextStyle(
//                           fontSize: 9.sp,
//                           color: AppColorsNew.textLight),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             SizedBox(width: 6.w),
//             Icon(Icons.arrow_forward_ios_rounded,
//                 size: 10.sp, color: AppColorsNew.textLight),
//           ],
//         ),
//       ),
//     );
//   }
// }

// ─────────────────────────────────────────────────────────────
// Shared image placeholder
// ─────────────────────────────────────────────────────────────
Widget _imgPlaceholder(IconData icon, Color color) {
  return Container(
    width: 44,
    height: 44,
    decoration: BoxDecoration(
      color: color.withOpacity(0.08),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(icon, size: 20, color: color.withOpacity(0.5)),
  );
}

// ─────────────────────────────────────────────────────────────
// Nav button
// ─────────────────────────────────────────────────────────────
class _NavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _NavButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.10),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.18),
            width: 1,
          ),
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}














// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../core/theme/app_colors.dart';
//
// class ClassyAppBar extends StatefulWidget implements PreferredSizeWidget {
//   const ClassyAppBar({super.key});
//
//   @override
//   Size get preferredSize => Size.fromHeight(130.h);
//
//   @override
//   State<ClassyAppBar> createState() => _ClassyAppBarState();
// }
//
// class _ClassyAppBarState extends State<ClassyAppBar> {
//   final TextEditingController _controller = TextEditingController();
//   final FocusNode _focusNode = FocusNode();
//   bool _focused = false;
//
//   void _dismissKeyboard() {
//     _focusNode.unfocus();
//     FocusScope.of(context).unfocus();
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _focusNode.addListener(
//             () => setState(() => _focused = _focusNode.hasFocus));
//     _controller.addListener(() => setState(() {}));
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     _focusNode.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: _dismissKeyboard,
//       behavior: HitTestBehavior.translucent,
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: AppColorsNew.navyGradient,
//         ),
//         child: SafeArea(
//           bottom: false,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Padding(
//                 padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
//                 child: SizedBox(
//                   height: 46.h,
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Builder(
//                           builder: (context) => _NavButton(
//                             icon: Icons.menu_rounded,
//                             onTap: () {
//
//                               _dismissKeyboard();
//                               Scaffold.of(context).openDrawer();
//                             },
//                           ),
//                         ),
//                       ),
//                       Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Image.asset(
//                             "assets/images/AppIcon.png",
//                             height: 28.h,
//                             fit: BoxFit.contain,
//                           ),
//                           SizedBox(height: 2.h),
//                           Container(
//                             width: 24.w,
//                             height: 1.5,
//                             decoration: BoxDecoration(
//                               gradient: AppColorsNew.goldGradient,
//                               borderRadius: BorderRadius.circular(1),
//                             ),
//                           ),
//                         ],
//                       ),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: _NavButton(
//                           icon: Icons.tune_rounded,
//                           onTap: () {
//                             _dismissKeyboard();
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(height: 12.h),
//               Padding(
//                 padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
//                 child: Container(
//                   height: 42.h,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.10),
//                     borderRadius: BorderRadius.circular(22),
//                     border: Border.all(
//                       color: _focused
//                           ? AppColorsNew.gold
//                           : Colors.white.withOpacity(0.18),
//                       width: 1.2,
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       SizedBox(width: 14.w),
//                       Icon(
//                         Icons.search_rounded,
//                         size: 18,
//                         color: _focused
//                             ? AppColorsNew.gold
//                             : Colors.white.withOpacity(0.55),
//                       ),
//                       SizedBox(width: 10.w),
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           focusNode: _focusNode,
//                           textInputAction: TextInputAction.search,
//                           onSubmitted: (_) => _dismissKeyboard(),
//                           style: TextStyle(
//                             fontSize: 13.sp,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.white,
//                           ),
//                           decoration: InputDecoration(
//                             hintText: "Search exhibitions...",
//                             hintStyle: TextStyle(
//                               fontSize: 13.sp,
//                               color: Colors.white.withOpacity(0.45),
//                             ),
//                             border: InputBorder.none,
//                             isDense: true,
//                           ),
//                         ),
//                       ),
//                       if (_controller.text.isNotEmpty)
//                         GestureDetector(
//                           onTap: () {
//                             _controller.clear();
//                             _dismissKeyboard();
//                           },
//                           child: Padding(
//                             padding: EdgeInsets.only(right: 14.w),
//                             child: Icon(
//                               Icons.close_rounded,
//                               size: 16,
//                               color: Colors.white.withOpacity(0.6),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 1,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.transparent,
//                       AppColorsNew.gold.withOpacity(0.6),
//                       Colors.transparent,
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _NavButton extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   const _NavButton({required this.icon, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 38,
//         height: 38,
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.10),
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: Colors.white.withOpacity(0.18),
//             width: 1,
//           ),
//         ),
//         child: Icon(icon, size: 18, color: Colors.white),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/all_exhibitin_enm.dart';
import '../model/location_model.dart';
import '../viewmodel/location_viewmodel.dart';
import '../viewmodel/exhibition_viewmodel.dart';
import 'all_events_screen.dart';

class LocationFilterSheet extends ConsumerWidget {
  const LocationFilterSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationState = ref.watch(locationProvider);
    final theme = context.appTheme;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.92, // increased from 0.85
      ),
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          /// ── Drag Indicator ──────────────────────────────
          Container(
            width: 42.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: theme.border,
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          SizedBox(height: 18.h),

          /// ── Title ───────────────────────────────────────
          Text(
            "Refine Your Location",
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: theme.primaryAccent,
            ),
          ),

          SizedBox(height: 6.h),

          Text(
            "Select your destination for a tailored experience",
            style: TextStyle(
              fontSize: 11.sp,
              color: theme.textMuted,
            ),
          ),

          SizedBox(height: 20.h),

          /// ── Scrollable body ─────────────────────────────
          Flexible(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  /// COUNTRY
                  _FieldLabel("COUNTRY"),
                  _SearchableDropdown<Country>(
                    value: locationState.selectedCountry,
                    hint: "Select Country",
                    searchHint: "Search country...",
                    items: locationState.countries,
                    labelBuilder: (c) => c.name,
                    onChanged: (v) {
                      if (v != null) {
                        ref.read(locationProvider.notifier).selectCountry(v);
                      }
                    },
                  ),

                  SizedBox(height: 16.h),

                  /// STATE
                  _FieldLabel("PROVINCE / STATE"),
                  _SearchableDropdown<StateModel>(
                    value: locationState.selectedState,
                    hint: "Select State",
                    searchHint: "Search state...",
                    items: locationState.states,
                    labelBuilder: (s) => s.name,
                    onChanged: (v) {
                      if (v != null) {
                        ref.read(locationProvider.notifier).selectState(v);
                      }
                    },
                  ),

                  SizedBox(height: 16.h),

                  /// CITY
                  _FieldLabel("CITY"),
                  _SearchableDropdown<City>(
                    value: locationState.selectedCity,
                    hint: "Select City",
                    searchHint: "Search city...",
                    items: locationState.cities,
                    labelBuilder: (c) => c.name,
                    onChanged: (v) {
                      if (v != null) {
                        ref.read(locationProvider.notifier).selectCity(v);
                      }
                    },
                  ),

                  SizedBox(height: 24.h),

                  /// ── CONFIRM BUTTON ───────────────────────
                  GestureDetector(
                    onTap: () {
                      if (locationState.selectedCountry == null ||
                          locationState.selectedState == null ||
                          locationState.selectedCity == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                            const Text("Please select all location fields"),
                            backgroundColor: theme.primary,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                        );
                        return;
                      }

                      final country = locationState.selectedCountry!.name;
                      final stateName = locationState.selectedState!.name;
                      final city = locationState.selectedCity!.name;

                      final navigator = Navigator.of(context);
                      navigator.pop();
                      navigator.push(
                        MaterialPageRoute(
                          builder: (_) => AllEventsScreen(
                            title: "Exhibitions in $city",
                            type: ExhibitionType.location,
                            filterCountry: country,
                            filterState: stateName,
                            filterCity: city,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 15.h),
                      decoration: BoxDecoration(
                        gradient: theme.navyGradient,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: theme.primary.withOpacity(0.28),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Confirm Location",
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10.h),

                  /// ── CANCEL BUTTON ────────────────────────
                  GestureDetector(
                    onTap: () {
                      ref.read(exhibitionProvider.notifier).clearFilter();
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: theme.border,
                          width: 1.2,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: theme.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
class _SearchableDropdown<T> extends StatelessWidget {
  final T? value;
  final String hint;
  final String searchHint;
  final List<T> items;
  final String Function(T) labelBuilder;
  final ValueChanged<T?> onChanged;

  const _SearchableDropdown({
    super.key,
    required this.value,
    required this.hint,
    required this.searchHint,
    required this.items,
    required this.labelBuilder,
    required this.onChanged,
  });

  void _open(BuildContext context) {
    // ✅ Dismiss keyboard before opening nested sheet
    FocusScope.of(context).unfocus();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SearchModal<T>(
        items: items,
        labelBuilder: labelBuilder,
        searchHint: searchHint,
        selectedValue: value,
        onSelected: (val) {
          onChanged(val);
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final label = value != null ? labelBuilder(value as T) : null;

    return GestureDetector(
      onTap: () => _open(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: theme.surfaceAlt,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: theme.border, width: 1.2),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label ?? hint,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: label != null
                      ? theme.textMain
                      : theme.textSecondary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.keyboard_arrow_down_rounded,
                color: theme.accentGold, size: 20.sp),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
class _SearchModal<T> extends StatefulWidget {
  final List<T> items;
  final String Function(T) labelBuilder;
  final String searchHint;
  final T? selectedValue;
  final ValueChanged<T> onSelected;

  const _SearchModal({
    super.key,
    required this.items,
    required this.labelBuilder,
    required this.searchHint,
    required this.selectedValue,
    required this.onSelected,
  });

  @override
  State<_SearchModal<T>> createState() => _SearchModalState<T>();
}

class _SearchModalState<T> extends State<_SearchModal<T>> {
  late List<T> _filtered;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _filtered = widget.items;
  }

  void _onSearch(String q) {
    setState(() {
      _query = q;
      _filtered = widget.items
          .where((item) => widget
          .labelBuilder(item)
          .toLowerCase()
          .contains(q.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.70,
      ),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        children: [

          SizedBox(height: 12.h),

          /// Drag bar
          Container(
            width: 36.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: theme.border,
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          SizedBox(height: 14.h),

          /// ── Search Field ─────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: TextField(
              autofocus: true,
              onChanged: _onSearch,
              style: TextStyle(fontSize: 13.sp, color: theme.textMain),
              decoration: InputDecoration(
                hintText: widget.searchHint,
                hintStyle: TextStyle(
                    fontSize: 13.sp, color: theme.textMuted),
                prefixIcon: Icon(Icons.search_rounded,
                    color: theme.accentGold, size: 18.sp),
                suffixIcon: _query.isNotEmpty
                    ? GestureDetector(
                  onTap: () {
                    _onSearch('');
                  },
                  child: Icon(Icons.close_rounded,
                      color: theme.textSecondary, size: 16.sp),
                )
                    : null,
                filled: true,
                fillColor: theme.surfaceAlt,
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 11),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  BorderSide(color: theme.border, width: 1.2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  BorderSide(color: theme.border, width: 1.2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  BorderSide(color: theme.accentGold, width: 1.5),
                ),
              ),
            ),
          ),

          SizedBox(height: 8.h),
          Divider(height: 1, color: theme.border),

          /// ── Compact List ─────────────────────────────────
          Flexible(
            child: _filtered.isEmpty
                ? Padding(
              padding: EdgeInsets.symmetric(vertical: 36.h),
              child: Text(
                'No results for "$_query"',
                style: TextStyle(
                    fontSize: 12.sp, color: theme.textMuted),
              ),
            )
                : ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: _filtered.length,
              itemExtent: 40,
              itemBuilder: (context, index) {
                final item = _filtered[index];
                final label = widget.labelBuilder(item);
                final isSelected = item == widget.selectedValue;

                return InkWell(
                  onTap: () => widget.onSelected(item),
                  splashColor: theme.accentGold.withOpacity(0.08),
                  highlightColor: theme.accentGold.withOpacity(0.05),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    color: isSelected
                        ? theme.accentGold.withOpacity(0.07)
                        : Colors.transparent,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: isSelected
                                  ? theme.accentGold
                                  : theme.textMain,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isSelected)
                          Icon(Icons.check_rounded,
                              color: theme.accentGold,
                              size: 15.sp),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(
              height: MediaQuery.of(context).viewInsets.bottom + 8.h),
        ],
      ),
    );
  }
}

/// ── Field Label ─────────────────────────────────────────────
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.only(bottom: 7.h),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 9.sp,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
            color: theme.accentGold,
          ),
        ),
      ),
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../core/theme/app_colors.dart';
// import '../model/location_model.dart';
// import '../viewmodel/location_viewmodel.dart';
// import '../viewmodel/exhibition_viewmodel.dart';
//
// class LocationFilterSheet extends ConsumerWidget {
//   const LocationFilterSheet({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final locationState = ref.watch(locationProvider);
//
//     return Container(
//       // ── FIX: cap height so content never overflows ───────
//       // constraints: BoxConstraints(
//       //   maxHeight: MediaQuery.of(context).size.height * 0.85,
//       // ),
//
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.92, // was 0.85
//       ),
//
//       padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
//       decoration: BoxDecoration(
//         color: AppColorsNew.surface,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//
//           /// ── Drag Indicator ──────────────────────────────
//           Container(
//             width: 42.w,
//             height: 4.h,
//             decoration: BoxDecoration(
//               color: AppColorsNew.border,
//               borderRadius: BorderRadius.circular(20),
//             ),
//           ),
//
//           SizedBox(height: 18.h),
//
//           /// ── Title ───────────────────────────────────────
//           Text(
//             "Refine Your Location",
//             style: TextStyle(
//               fontSize: 20.sp,
//               fontWeight: FontWeight.w700,
//               color: AppColorsNew.primary,
//             ),
//           ),
//
//           SizedBox(height: 6.h),
//
//           Text(
//             "Select your destination for a tailored experience",
//             style: TextStyle(
//               fontSize: 11.sp,
//               color: AppColorsNew.textMuted,
//             ),
//           ),
//
//           SizedBox(height: 20.h),
//
//           /// ── Scrollable body (prevents overflow) ─────────
//           Flexible(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//
//                   /// COUNTRY
//                   _FieldLabel("COUNTRY"),
//                   _SearchableDropdown<Country>(
//                     value: locationState.selectedCountry,
//                     hint: "Select Country",
//                     searchHint: "Search country...",
//                     items: locationState.countries,
//                     labelBuilder: (c) => c.name,
//                     onChanged: (v) {
//                       if (v != null) {
//                         ref.read(locationProvider.notifier).selectCountry(v);
//                       }
//                     },
//                   ),
//
//                   SizedBox(height: 16.h),
//
//                   /// STATE
//                   _FieldLabel("PROVINCE / STATE"),
//                   _SearchableDropdown<StateModel>(
//                     value: locationState.selectedState,
//                     hint: "Select State",
//                     searchHint: "Search state...",
//                     items: locationState.states,
//                     labelBuilder: (s) => s.name,
//                     onChanged: (v) {
//                       if (v != null) {
//                         ref.read(locationProvider.notifier).selectState(v);
//                       }
//                     },
//                   ),
//
//                   SizedBox(height: 16.h),
//
//                   /// CITY
//                   _FieldLabel("CITY"),
//                   _SearchableDropdown<City>(
//                     value: locationState.selectedCity,
//                     hint: "Select City",
//                     searchHint: "Search city...",
//                     items: locationState.cities,
//                     labelBuilder: (c) => c.name,
//                     onChanged: (v) {
//                       if (v != null) {
//                         ref.read(locationProvider.notifier).selectCity(v);
//                       }
//                     },
//                   ),
//
//                   SizedBox(height: 24.h),
//
//                   /// ── CONFIRM BUTTON ───────────────────────
//                   GestureDetector(
//                     onTap: () {
//                       if (locationState.selectedCountry == null ||
//                           locationState.selectedState == null ||
//                           locationState.selectedCity == null) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content:
//                             const Text("Please select all location fields"),
//                             backgroundColor: AppColorsNew.primary,
//                             behavior: SnackBarBehavior.floating,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10.r),
//                             ),
//                           ),
//                         );
//                         return;
//                       }
//
//                       ref.read(exhibitionProvider.notifier)
//                           .applyLocationFilter(
//                         country: locationState.selectedCountry!.isoCode,
//                         stateCode: locationState.selectedState!.isoCode,
//                         city: locationState.selectedCity!.name,
//                       );
//
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                       width: double.infinity,
//                       padding: EdgeInsets.symmetric(vertical: 15.h),
//                       decoration: BoxDecoration(
//                         gradient: AppColorsNew.navyGradient,
//                         borderRadius: BorderRadius.circular(12.r),
//                         boxShadow: [
//                           BoxShadow(
//                             color: AppColorsNew.primary.withOpacity(0.28),
//                             blurRadius: 12,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       alignment: Alignment.center,
//                       child: Text(
//                         "Confirm Location",
//                         style: TextStyle(
//                           fontSize: 13.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                           letterSpacing: 0.4,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(height: 10.h),
//
//                   /// ── CANCEL BUTTON ────────────────────────
//                   GestureDetector(
//                     onTap: () {
//                       ref.read(exhibitionProvider.notifier).clearFilter();
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                       width: double.infinity,
//                       padding: EdgeInsets.symmetric(vertical: 14.h),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12.r),
//                         border: Border.all(
//                           color: AppColorsNew.rule,
//                           width: 1.2,
//                         ),
//                       ),
//                       alignment: Alignment.center,
//                       child: Text(
//                         "Cancel",
//                         style: TextStyle(
//                           fontSize: 12.sp,
//                           color: AppColorsNew.textLight,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(height: 30.h),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ─────────────────────────────────────────────────────────────
// /// Replaces DropdownButtonFormField with a tappable field that
// /// opens a second bottom sheet containing a search bar + compact list.
// // ─────────────────────────────────────────────────────────────
// class _SearchableDropdown<T> extends StatelessWidget {
//   final T? value;
//   final String hint;
//   final String searchHint;
//   final List<T> items;
//   final String Function(T) labelBuilder;
//   final ValueChanged<T?> onChanged;
//
//   const _SearchableDropdown({
//     super.key,
//     required this.value,
//     required this.hint,
//     required this.searchHint,
//     required this.items,
//     required this.labelBuilder,
//     required this.onChanged,
//   });
//
//   void _open(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _SearchModal<T>(
//         items: items,
//         labelBuilder: labelBuilder,
//         searchHint: searchHint,
//         selectedValue: value,
//         onSelected: (val) {
//           onChanged(val);
//           Navigator.pop(context);
//         },
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final label = value != null ? labelBuilder(value as T) : null;
//
//     return GestureDetector(
//       onTap: () => _open(context),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//         decoration: BoxDecoration(
//           color: AppColorsNew.surfaceAlt,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: AppColorsNew.border, width: 1.2),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Text(
//                 label ?? hint,
//                 style: TextStyle(
//                   fontSize: 13.sp,
//                   color: label != null
//                       ? AppColorsNew.textDark
//                       : AppColorsNew.textLight,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             Icon(Icons.keyboard_arrow_down_rounded,
//                 color: AppColorsNew.gold, size: 20.sp),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ─────────────────────────────────────────────────────────────
// /// Second bottom sheet: search bar + compact fixed-height list
// // ─────────────────────────────────────────────────────────────
// class _SearchModal<T> extends StatefulWidget {
//   final List<T> items;
//   final String Function(T) labelBuilder;
//   final String searchHint;
//   final T? selectedValue;
//   final ValueChanged<T> onSelected;
//
//   const _SearchModal({
//     super.key,
//     required this.items,
//     required this.labelBuilder,
//     required this.searchHint,
//     required this.selectedValue,
//     required this.onSelected,
//   });
//
//   @override
//   State<_SearchModal<T>> createState() => _SearchModalState<T>();
// }
//
// class _SearchModalState<T> extends State<_SearchModal<T>> {
//   late List<T> _filtered;
//   String _query = '';
//
//   @override
//   void initState() {
//     super.initState();
//     _filtered = widget.items;
//   }
//
//   void _onSearch(String q) {
//     setState(() {
//       _query = q;
//       _filtered = widget.items
//           .where((item) => widget
//           .labelBuilder(item)
//           .toLowerCase()
//           .contains(q.toLowerCase()))
//           .toList();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // 70% screen height for the search modal
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.70,
//       ),
//       decoration: BoxDecoration(
//         color: AppColorsNew.surface,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
//       ),
//       child: Column(
//         children: [
//
//           SizedBox(height: 12.h),
//
//           /// Drag bar
//           Container(
//             width: 36.w,
//             height: 4.h,
//             decoration: BoxDecoration(
//               color: AppColorsNew.border,
//               borderRadius: BorderRadius.circular(20),
//             ),
//           ),
//
//           SizedBox(height: 14.h),
//
//           /// ── Search Field ─────────────────────────────────
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.w),
//             child: TextField(
//               autofocus: true,
//               onChanged: _onSearch,
//               style:
//               TextStyle(fontSize: 13.sp, color: AppColorsNew.textDark),
//               decoration: InputDecoration(
//                 hintText: widget.searchHint,
//                 hintStyle: TextStyle(
//                     fontSize: 13.sp, color: AppColorsNew.textMuted),
//                 prefixIcon: Icon(Icons.search_rounded,
//                     color: AppColorsNew.gold, size: 18.sp),
//                 suffixIcon: _query.isNotEmpty
//                     ? GestureDetector(
//                   onTap: () {
//                     _onSearch('');
//                   },
//                   child: Icon(Icons.close_rounded,
//                       color: AppColorsNew.textLight, size: 16.sp),
//                 )
//                     : null,
//                 filled: true,
//                 fillColor: AppColorsNew.surfaceAlt,
//                 contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 14, vertical: 11),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide:
//                   BorderSide(color: AppColorsNew.border, width: 1.2),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide:
//                   BorderSide(color: AppColorsNew.border, width: 1.2),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide:
//                   BorderSide(color: AppColorsNew.gold, width: 1.5),
//                 ),
//               ),
//             ),
//           ),
//
//           SizedBox(height: 8.h),
//           Divider(height: 1, color: AppColorsNew.border),
//
//           /// ── Compact List ─────────────────────────────────
//           Flexible(
//             child: _filtered.isEmpty
//                 ? Padding(
//               padding: EdgeInsets.symmetric(vertical: 36.h),
//               child: Text(
//                 'No results for "$_query"',
//                 style: TextStyle(
//                     fontSize: 12.sp, color: AppColorsNew.textMuted),
//               ),
//             )
//                 : ListView.builder(
//               physics: const BouncingScrollPhysics(),
//               itemCount: _filtered.length,
//               itemExtent: 40, // ← compact row height
//               itemBuilder: (context, index) {
//                 final item = _filtered[index];
//                 final label = widget.labelBuilder(item);
//                 final isSelected = item == widget.selectedValue;
//
//                 return InkWell(
//                   onTap: () => widget.onSelected(item),
//                   splashColor:
//                   AppColorsNew.gold.withOpacity(0.08),
//                   highlightColor:
//                   AppColorsNew.gold.withOpacity(0.05),
//                   child: Container(
//                     padding: EdgeInsets.symmetric(
//                         horizontal: 20.w),
//                     color: isSelected
//                         ? AppColorsNew.gold.withOpacity(0.07)
//                         : Colors.transparent,
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             label,
//                             style: TextStyle(
//                               fontSize: 12.sp, // compact size
//                               color: isSelected
//                                   ? AppColorsNew.gold
//                                   : AppColorsNew.textDark,
//                               fontWeight: isSelected
//                                   ? FontWeight.w600
//                                   : FontWeight.w400,
//                             ),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         if (isSelected)
//                           Icon(Icons.check_rounded,
//                               color: AppColorsNew.gold,
//                               size: 15.sp),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           SizedBox(
//               height: MediaQuery.of(context).viewInsets.bottom + 8.h),
//         ],
//       ),
//     );
//   }
// }
//
// /// ── Field Label ─────────────────────────────────────────────
// class _FieldLabel extends StatelessWidget {
//   final String text;
//   const _FieldLabel(this.text);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 7.h),
//       child: Align(
//         alignment: Alignment.centerLeft,
//         child: Text(
//           text,
//           style: TextStyle(
//             fontSize: 9.sp,
//             letterSpacing: 1.4,
//             fontWeight: FontWeight.w700,
//             color: AppColorsNew.gold,
//           ),
//         ),
//       ),
//     );
//   }
// }

/// ── How to call ─────────────────────────────────────────────
///
/// if (i == 2) {
///   showModalBottomSheet(
///     context: context,
///     isScrollControlled: false,
///     backgroundColor: Colors.transparent,
///     builder: (_) {
///       return FractionallySizedBox(
///         // heightFactor: 0.70,
///         child: const LocationFilterSheet(),
///       );
///     },
///   );
///   return;
/// }
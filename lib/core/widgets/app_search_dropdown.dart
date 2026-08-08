import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

class AppSearchDropdown<T> extends StatelessWidget {
  final String label;
  final String hint;

  final T? selectedItem;

  final List<T> items;

  final String Function(T item) itemAsString;

  final void Function(T?) onChanged;

  const AppSearchDropdown({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.itemAsString,
    required this.onChanged,
    this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: theme.textMain,
          ),
        ),

        SizedBox(height: 8.h),

        DropdownSearch<T>(
          items: items,

          selectedItem: selectedItem,

          itemAsString: itemAsString,

          popupProps: PopupProps.modalBottomSheet(
            showSearchBox: true,

            searchFieldProps: TextFieldProps(
              style: TextStyle(color: theme.textMain),
              decoration: InputDecoration(
                hintText: "Search...",
                hintStyle: TextStyle(color: theme.textSecondary),
                prefixIcon: Icon(Icons.search, color: theme.textSecondary),
                filled: true,
                fillColor: theme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: BorderSide(color: theme.border),
                ),
              ),
            ),

            modalBottomSheetProps:
            const ModalBottomSheetProps(
              useSafeArea: true,
            ),

            containerBuilder: (context, popupWidget) {
              return Container(
                decoration: BoxDecoration(
                  color: theme.surface,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: popupWidget,
              );
            },
          ),

          dropdownDecoratorProps:
          DropDownDecoratorProps(
            baseStyle: TextStyle(color: theme.textMain),
            dropdownSearchDecoration:
            InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: theme.textSecondary),

              filled: true,

              fillColor: theme.surface,

              contentPadding:
              EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 18.h,
              ),

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18.r),

                borderSide: BorderSide(
                  color: theme.border,
                ),
              ),

              enabledBorder:
              OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18.r),

                borderSide: BorderSide(
                  color: theme.border,
                ),
              ),

              focusedBorder:
              OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18.r),

                borderSide: BorderSide(
                  color: theme.accentGold,
                  width: 1.5,
                ),
              ),
            ),
          ),

          onChanged: onChanged,
        ),
      ],
    );
  }
}
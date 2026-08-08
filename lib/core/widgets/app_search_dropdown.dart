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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppThemeColors.textPrimary,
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
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
            ),

            modalBottomSheetProps:
            const ModalBottomSheetProps(
              useSafeArea: true,
            ),

            containerBuilder: (context, popupWidget) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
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
            dropdownSearchDecoration:
            InputDecoration(
              hintText: hint,

              filled: true,

              fillColor: Colors.white,

              contentPadding:
              EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 18.h,
              ),

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18.r),

                borderSide: const BorderSide(
                  color: AppThemeColors.border,
                ),
              ),

              enabledBorder:
              OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18.r),

                borderSide: const BorderSide(
                  color: AppThemeColors.border,
                ),
              ),

              focusedBorder:
              OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18.r),

                borderSide: const BorderSide(
                  color: AppThemeColors.gold,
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
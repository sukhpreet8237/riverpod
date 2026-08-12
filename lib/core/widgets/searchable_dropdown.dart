import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

/// Tappable field that opens a bottom sheet with a search bar + compact
/// list, used in place of a plain [DropdownButtonFormField] wherever the
/// option list is fetched from an API (country / state / city, etc.).
class SearchableDropdown<T> extends StatelessWidget {
  final T? value;
  final String hint;
  final String searchHint;
  final List<T> items;
  final String Function(T) labelBuilder;
  final ValueChanged<T?> onChanged;
  final bool enabled;

  const SearchableDropdown({
    super.key,
    required this.value,
    required this.hint,
    required this.searchHint,
    required this.items,
    required this.labelBuilder,
    required this.onChanged,
    this.enabled = true,
  });

  void _open(BuildContext context) {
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
      onTap: enabled ? () => _open(context) : null,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: enabled ? theme.surfaceAlt : theme.surfaceAlt.withOpacity(0.5),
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
              height: MediaQuery.of(context).viewInsets.bottom +
                  MediaQuery.of(context).padding.bottom +
                  8.h),
        ],
      ),
    );
  }
}

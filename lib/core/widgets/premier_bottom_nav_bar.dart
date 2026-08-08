// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../core/theme/app_colors.dart';
//
// class ClassyBottomNav extends StatelessWidget {
//   final int selectedIndex;
//   final Function(int) onTap;
//
//   const ClassyBottomNav({
//     super.key,
//     required this.selectedIndex,
//     required this.onTap,
//   });
//
//   static const _items = [
//     _Item(icon: Icons.explore_outlined, active: Icons.explore_rounded, label: 'Explore'),
//     _Item(icon: Icons.calendar_today_outlined, active: Icons.calendar_month_rounded, label: 'Events'),
//     _Item(icon: Icons.location_on_outlined, active: Icons.location_on_rounded, label: 'Nearby'),
//     _Item(icon: Icons.person_outline_rounded, active: Icons.person_rounded, label: 'Profile'),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//         boxShadow: [
//           BoxShadow(color: AppColors.primary.withOpacity(0.08), blurRadius: 22, offset: const Offset(0, -4)),
//           BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 5, offset: const Offset(0, -1)),
//         ],
//       ),
//       child: SafeArea(
//         top: false,
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: List.generate(
//               _items.length,
//                   (i) => _Tile(item: _items[i], selected: selectedIndex == i, onTap: () => onTap(i)),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _Item {
//   final IconData icon, active;
//   final String label;
//   const _Item({required this.icon, required this.active, required this.label});
// }
//
// class _Tile extends StatelessWidget {
//   final _Item item;
//   final bool selected;
//   final VoidCallback onTap;
//   const _Tile({required this.item, required this.selected, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       behavior: HitTestBehavior.opaque,
//       child: SizedBox(
//         width: 62.w,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 240),
//               curve: Curves.easeOutCubic,
//               padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
//               decoration: BoxDecoration(
//                 color: selected ? AppColors.primary.withOpacity(0.10) : Colors.transparent,
//                 borderRadius: BorderRadius.circular(11),
//               ),
//               child: Icon(
//                 selected ? item.active : item.icon,
//                 size: 21,
//                 color: selected ? AppColors.primary : AppColors.textLight,
//               ),
//             ),
//             SizedBox(height: 2.h),
//             AnimatedDefaultTextStyle(
//               duration: const Duration(milliseconds: 240),
//               style: TextStyle(
//                 fontSize: 9.5.sp,
//                 fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
//                 color: selected ? AppColors.primary : AppColors.textLight,
//               ),
//               child: Text(item.label),
//             ),
//             SizedBox(height: 3.h),
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 240),
//               width: selected ? 12.w : 0,
//               height: 2.5,
//               decoration: BoxDecoration(
//                 color: AppColors.primary,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }











import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';

class ClassyBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const ClassyBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  static const _items = [
    _Item(icon: Icons.explore_outlined, active: Icons.explore_rounded, label: 'Explore'),
    _Item(icon: Icons.calendar_today_outlined, active: Icons.calendar_month_rounded, label: 'Events'),
    _Item(icon: Icons.location_on_outlined, active: Icons.location_on_rounded, label: 'Nearby'),
    _Item(icon: Icons.person_outline_rounded, active: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
              color: theme.primary.withOpacity(0.08),
              blurRadius: 22,
              offset: const Offset(0, -4)),
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 5,
              offset: const Offset(0, -1)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              _items.length,
                  (i) => _Tile(
                item: _items[i],
                selected: selectedIndex == i,
                onTap: () => onTap(i),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Item {
  final IconData icon, active;
  final String label;
  const _Item({required this.icon, required this.active, required this.label});
}

class _Tile extends StatelessWidget {
  final _Item item;
  final bool selected;
  final VoidCallback onTap;
  const _Tile({required this.item, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 62.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: selected
                    ? theme.primary.withOpacity(0.10)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                selected ? item.active : item.icon,
                size: 21,
                color: selected ? theme.primary : theme.textSecondary,
              ),
            ),
            SizedBox(height: 2.h),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 240),
              style: TextStyle(
                fontSize: 9.5.sp,
                fontWeight:
                selected ? FontWeight.w700 : FontWeight.w400,
                color:
                selected ? theme.primary : theme.textSecondary,
              ),
              child: Text(item.label),
            ),
            SizedBox(height: 3.h),
            AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              width: selected ? 12.w : 0,
              height: 2.5,
              decoration: BoxDecoration(
                color: theme.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
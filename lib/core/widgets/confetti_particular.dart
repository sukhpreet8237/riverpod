// import 'package:flutter/material.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
//
// class ConfettiParticle extends StatelessWidget {
//   final int index;
//   final AnimationController controller;
//
//   const ConfettiParticle({
//     super.key,
//     required this.index,
//     required this.controller,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     final colors = [
//       AppColors.primary.withOpacity(0.7),
//       AppColors.secondary.withOpacity(0.8),
//       AppColors.primary.withOpacity(0.4),
//     ];
//
//     return AnimatedBuilder(
//       animation: controller,
//       builder: (context, _) {
//
//         final value = (controller.value + index * 0.07) % 1.0;
//
//         final xOffset = (index % 5 - 2) * 50.0;
//         final yOffset = -80 + (value * 260);
//         final opacity = (1.0 - value).clamp(0.0, 1.0);
//         final size = 6.0 + (index % 3) * 3;
//
//         return Positioned(
//           left: MediaQuery.of(context).size.width / 2 + xOffset,
//           top: 120 + yOffset,
//           child: Opacity(
//             opacity: opacity,
//             child: Container(
//               width: size,
//               height: size,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: colors[index % colors.length],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }


import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Confetti particle widget that uses the Onexhib brand palette.
/// Each particle varies in size, shape (circle vs rounded square),
/// spread, and fall speed for a natural feel.
class ConfettiParticle extends StatelessWidget {
  final int index;
  final AnimationController controller;

  const ConfettiParticle({
    super.key,
    required this.index,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    /// Brand-matched particle colours
    final colors = [
      theme.accentGold,       // warm gold
      theme.accentGoldLight,  // soft gold
      theme.accent,     // terracotta
      theme.sage,       // forest green
      theme.primaryLight, // navy tint
    ];

    final isSquare = index % 3 == 0;
    final size = 5.0 + (index % 4) * 1.8;

    /// Spread particles across most of the screen width
    final spreadX = (index % 9 - 4.0) * 44.0;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = (controller.value + index * .06) % 1.0;
        final y = -50.0 + t * 400;
        final opacity = (1 - t * 1.15).clamp(0.0, 1.0);

        return Positioned(
          left: MediaQuery.of(context).size.width / 2 + spreadX,
          top: 60 + y,
          child: Opacity(
            opacity: opacity * .8,
            child: Transform.rotate(
              angle: t * 5.5,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: colors[index % colors.length],
                  borderRadius: isSquare
                      ? BorderRadius.circular(2)
                      : BorderRadius.circular(size / 2),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
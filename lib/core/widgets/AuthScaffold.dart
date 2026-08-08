import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AuthScaffold extends StatelessWidget {
  final Widget child;

  const AuthScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppThemeColors.background,
              AppThemeColors.gold.withOpacity(.05),
              AppThemeColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: child,
        ),
      ),

      );

  }
}
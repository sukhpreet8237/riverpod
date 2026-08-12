import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/widgets/why_exhibit_section.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/News_List_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/congratulation_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/email_verification_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/forgot_password_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/layout_floor_plan_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/login_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/news_feed_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/profile_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/why_exhibit_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/signup_screen.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_screen.dart';
import 'package:riverpod_sm_practise/features/contact_support/contact_Support_screen.dart';
import 'package:riverpod_sm_practise/features/privacy_policy/privacy_policy_screen.dart';
import 'package:riverpod_sm_practise/features/terms_and_conditions/terms_screen.dart';
import 'package:riverpod_sm_practise/final/finallcode.dart';
import '../../features/auth/presentation/welcome_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(
      path: '/welcome',
      name: 'welcome',
      builder: (context, state) => const WelcomeScreen(),
     //   builder: (context, state) => const WelcomeScreenNavyGold(),
     //   builder: (context, state) => const WelcomeScreenLightTeal(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) =>  SignUpScreen(),
    //  builder: (context, state) =>  SignUpScreenNavyGold(),
   //   builder: (context, state) =>  SignUpScreenTealLight(),
    ),
    GoRoute(
      path: '/email',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;

        return EmailVerificationScreen(
          email: data['email'],
          userId: data['userId'],
        );
      },
    ),
    GoRoute(
      path: '/congratulations',
      name: 'congratulations',
      builder: (context, state) => const CongratulationsScreen(),
     // builder: (context, state) => const CongratulationsScreenNavyGold(),
     // builder: (context, state) => const CongratulationsScreenTealLight(),
    ),


    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    //  builder: (context, state) => const LoginScreenNavyGold(),
     // builder: (context, state) => const LoginScreenTealLight(),
    ),

    GoRoute(
      path: '/forgot-password',
      name: 'forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),

    GoRoute(
      path: '/exhibition',
      name: 'exhibition',
      builder: (context, state) => const ExploreScreen(),
    ),
    GoRoute(
      path: '/layout',
      builder: (context, state) {
        final layoutUrl = state.extra as String;
        return LayoutFloorPlanScreen(layoutUrl: layoutUrl);
      },
    ),

    GoRoute(
      path: '/news-feed',
      name: 'news-feed',
      builder: (context, state) => const NewsListScreen(),
    ),
    GoRoute(path: '/Whyexhibitdetail',
    name: 'Whyexhibitdetail',
      builder: (context, state) => const WhyExhibitDetailScreen(),
    ),

    GoRoute(path: '/Privacy-Policy',
      name: 'Privacy-Policy',
      builder: (context, state) => const PrivacyPolicyScreen(),
    ),
    GoRoute(path: '/Terms-Conditions',
      name: 'Terms-Conditions',
      builder: (context, state) => const TermsScreen(),
    ),
    GoRoute(path: '/Wishlist',
      name: 'Wishlist',
      builder: (context, state) => const WishlistScreen(),
    ),
    GoRoute(
      path: '/Support',
      name: 'Support',
      builder: (context, state) => const ContactSupportScreen(),
    ),


// ============================================================
//  router.dart  — relevant snippet
//  Fix: remove `const`, read user from your auth provider at runtime
// ============================================================

    GoRoute(
      path: '/User-Profile',
      name: 'User-Profile',
      builder: (context, state) {
        // Read the stored UserModel from login state (never null after login)
        final user = ProviderScope.containerOf(context)
            .read(loginViewModelProvider)
            .user;
        // Fallback guard — should never be null if route is only
        // reachable after a successful login
        if (user == null) {
          return const Scaffold(
            body: Center(child: Text('Session expired. Please log in again.')),
          );
        }
        return ProfileScreen(user: user);
      },
    ),
  ],
);











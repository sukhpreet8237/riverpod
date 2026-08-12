import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/all_exhibitin_enm.dart';
import 'package:riverpod_sm_practise/core/widgets/app_side_drawer.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/all_events_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/explore_widgets/explore_app_bar.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/explore_widgets/explore_banner.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/explore_widgets/explore_cards.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/explore_widgets/explore_constants.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/explore_widgets/explore_footer.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/explore_widgets/explore_media.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/explore_widgets/explore_search.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/location_filter_sheet.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/organiser_permission_dialog.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/news_viewmodel.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/addexhibitionscreen.dart';

// =============================================================================
// MAIN SCREEN
// =============================================================================
class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});
  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  int _selectedIndex = 0;
  late AnimationController _shimmerController,
      _entranceController,
      _counterPulseController;
  bool _keyboardWasOpen = false;
  final FocusScopeNode _focusScopeNode = FocusScopeNode();
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    final bottomInset = WidgetsBinding
        .instance.platformDispatcher.views.first.viewInsets.bottom;
    final isKeyboardOpen = bottomInset > 0.0;
    if (!isKeyboardOpen && _keyboardWasOpen) {
      // Some keyboards (e.g. Gboard's predictive-text strip) briefly report
      // a 0 inset between keystrokes, which looked like "keyboard closed"
      // and force-dismissed focus mid-typing. Re-check the inset once more
      // after the delay and only dismiss if it's genuinely still closed.
      Future.delayed(const Duration(milliseconds: 100), () {
        if (!mounted) return;
        final stillClosed = WidgetsBinding
                .instance.platformDispatcher.views.first.viewInsets.bottom ==
            0.0;
        if (stillClosed) _hardDismissKeyboard();
      });
    }
    _keyboardWasOpen = isKeyboardOpen;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scrollController.addListener(() {
      final scrolled = _scrollController.offset > 20;
      if (scrolled != _isScrolled) setState(() => _isScrolled = scrolled);
    });
    Future.microtask(() => ref.read(newsProvider.notifier).fetchNews());
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark));
    _shimmerController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500))
      ..repeat();
    _counterPulseController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat(reverse: true);
    _entranceController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));

    Future.microtask(() => ref.read(exhibitionProvider.notifier).loadHome());
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _entranceController.forward();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _shimmerController.dispose();
    _entranceController.dispose();
    _counterPulseController.dispose();
    _focusScopeNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _hardDismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
    FocusScope.of(context).unfocus();
    _focusScopeNode.requestFocus();
    _focusScopeNode.unfocus();
  }

  void _dismissKeyboard() {
    FocusScope.of(context).unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  PageRouteBuilder _route(Widget page) => PageRouteBuilder(
    pageBuilder: (_, a, __) => page,
    transitionsBuilder: (_, a, __, child) => FadeTransition(
        opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
        child: child),
    transitionDuration: const Duration(milliseconds: 260),
  );

  void _navigateToDetail(Exhibition e) => Navigator.push(context,
      _route(ExhibitionDetailScreen(exhibitionId: e.id.toString(), event: e)));

  void _navigateToAll(String title, ExhibitionType type) {
    _dismissKeyboard();
    Navigator.push(
      context,
      _route(AllEventsScreen(title: title, type: type)),
    );
  }

  void _onAddExhibitionTap() {
    final role = ref.read(loginViewModelProvider).user?.role ?? "visitor";
    if (role == "ORGANISER") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AddExhibitionScreen()),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => const OrganiserPermissionDialog(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    final state = ref.watch(exhibitionProvider);

    final ongoingEvents = state.ongoingExhibitions;
    final upcomingEvents = state.upcomingExhibitions;
    final previousEvents = state.previousExhibitions;

    // Dashboard limits — full list available via View All
    final ongoingDash = ongoingEvents.take(kDashboardLimit).toList();
    final upcomingDash = upcomingEvents.take(kDashboardLimit).toList();
    final previousDash = previousEvents.take(kDashboardLimit).toList();

    return Scaffold(
      backgroundColor: theme.bg,
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: ExploreAppBar(isScrolled: _isScrolled, theme: theme),
      drawer: const AppSideDrawer(),
      body: state.isLoading
          ? ShimmerLoader(theme: theme, controller: _shimmerController)
          : RefreshIndicator(
        color: theme.accent,
        backgroundColor: theme.surface,
        displacement: 20,
        onRefresh: () => ref.read(exhibitionProvider.notifier).loadHome(),
        child: GestureDetector(
          onTap: _dismissKeyboard,
          behavior: HitTestBehavior.translucent,
          child: CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Space for AppBar
              SliverToBoxAdapter(child: SizedBox(height: 86.h)),

              // Search + heading
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.00,
                      child: ExploreSearchHeader(theme: theme))),

              // Hero banner
              if (upcomingEvents.isNotEmpty)
                SliverToBoxAdapter(
                    child: _Entrance(
                        c: _entranceController,
                        d: 0.08,
                        child: ExploreBanner(
                            events: upcomingEvents.take(5).toList(),
                            theme: theme))),

              // Stats row
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.16,
                      child: CounterRow(
                        theme: theme,
                        ongoingCount: state.ongoingTotal,
                        upcomingCount: state.upcomingTotal,
                        previousCount: state.previousTotal,
                      ))),

              // Add Exhibition CTA
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.20,
                      child: AddExhibitionBanner(
                        theme: theme,
                        onTap: _onAddExhibitionTap,
                      ))),

              // Trending Now
              if (ongoingDash.isNotEmpty)
                SliverToBoxAdapter(
                    child: _Entrance(
                        c: _entranceController,
                        d: 0.22,
                        child: HorizontalEventSection(
                          title: 'Trending Now',
                          subtitle: 'Live exhibitions happening right now',
                          badge: 'LIVE',
                          badgeColor: theme.accent,
                          events: ongoingDash,
                          theme: theme,
                          onTap: _navigateToDetail,
                          onViewAll: () => _navigateToAll(
                              'Trending Now', ExhibitionType.ongoing),
                        ))),

              // Promo banner
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.28,
                      child: PromoBanner(theme: theme))),

              // Upcoming
              if (upcomingDash.isNotEmpty)
                SliverToBoxAdapter(
                    child: _Entrance(
                        c: _entranceController,
                        d: 0.34,
                        child: HorizontalEventSection(
                          title: 'Upcoming Exhibitions',
                          subtitle: "Don't miss what's coming next",
                          badge: 'UPCOMING',
                          badgeColor: theme.sage,
                          events: upcomingDash,
                          theme: theme,
                          onTap: _navigateToDetail,
                          onViewAll: () => _navigateToAll(
                              'Upcoming Exhibitions', ExhibitionType.upcoming),
                        ))),

              // Previous — same card style as trending/upcoming
              if (previousDash.isNotEmpty)
                SliverToBoxAdapter(
                    child: _Entrance(
                        c: _entranceController,
                        d: 0.40,
                        child: HorizontalEventSection(
                          title: 'Previously Held',
                          subtitle: 'Exhibitions you might have missed',
                          badge: 'PAST',
                          badgeColor: theme.accentGold,
                          events: previousDash,
                          theme: theme,
                          onTap: _navigateToDetail,
                          onViewAll: () => _navigateToAll(
                              'Previous Exhibitions', ExhibitionType.previous),
                        ))),

              // Shows
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.46,
                      child: ShowsSection(theme: theme))),

              // Video ad
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.52,
                      child: PremiumAdvertisementVideo(theme: theme))),

              // News
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.58,
                      child: NewsSection(theme: theme))),

              // Why Exhibit
              SliverToBoxAdapter(
                  child: _Entrance(
                      c: _entranceController,
                      d: 0.66,
                      child: WhyExhibitCard(theme: theme))),

              SliverToBoxAdapter(child: SizedBox(height: 110.h)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: _selectedIndex,
        theme: theme,
        onTap: (i) {
          _hardDismissKeyboard();
          switch (i) {
            case 1: // Nearby
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const LocationFilterSheet(),
              ).then((_) => _hardDismissKeyboard());
              return;
            case 2: // Saved
              context.push('/Wishlist');
              return;
            case 3: // Profile
              context.push('/User-Profile');
              return;
          }
          setState(() => _selectedIndex = i);
        },
      ),
    );
  }
}

// =============================================================================
// ENTRANCE ANIMATION
// =============================================================================
class _Entrance extends StatelessWidget {
  final AnimationController c;
  final double d;
  final Widget child;
  const _Entrance({required this.c, required this.d, required this.child});

  @override
  Widget build(BuildContext context) {
    final s = d.clamp(0.0, 0.82);
    final e = (d + 0.2).clamp(0.0, 1.0);
    final slide = Tween<double>(begin: 28, end: 0).animate(
        CurvedAnimation(
            parent: c, curve: Interval(s, e, curve: Curves.easeOutCubic)));
    final opacity = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: c, curve: Interval(s, e, curve: Curves.easeOut)));
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) => Opacity(
        opacity: opacity.value,
        child: Transform.translate(offset: Offset(0, slide.value), child: child),
      ),
    );
  }
}

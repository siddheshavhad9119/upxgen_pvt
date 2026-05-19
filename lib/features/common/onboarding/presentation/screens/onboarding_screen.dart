import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/utils/role_utils.dart';
import 'package:upxgen/features/common/onboarding/data/models/walkthrough_response.dart';
import 'package:upxgen/features/common/onboarding/presentation/controller/walkthrough_controller.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  /// Fallback static pages used when API returns empty or fails
  /// (mirrors Kotlin's hardcoded adapter items as a safety net)
  static const List<_StaticPage> _staticPages = [
    _StaticPage(
      title: "Find Skilled & Local Internship Opportunities Faster with upXgen",
      subtitle:
      "No Agents, No Long Queues. Get Job Offers From Verified Employers Directly On",
    ),
    _StaticPage(
      title: "Employers Reach Out To You",
      subtitle:
      "Create Your Profile Once & Start Receiving Job Offers From Companies Near Your Locally",
    ),
    _StaticPage(
      title: "Boost Your Knowledge with upXgen",
      subtitle:
      "Work Smart, Not Hard.\nGet Vetter-Paying Gigs & Consistent Opportunities Every Day.",
    ),
    _StaticPage(
      title: "Start Your Journey With upXgen",
      subtitle:
      "Explore Exciting Internships That Help You Learn, Grow, & Build Your Career",
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Kotlin: fetchWalkthroughData(getLanguage())
      ref
          .read(walkthroughControllerProvider.notifier)
          .fetchWalkthrough(language: _getLanguage());
    });
  }

  /// Kotlin equivalent:
  /// ```kotlin
  /// private fun getLanguage(): String {
  ///   return when (languageName) {
  ///     "mr" -> "Marathi"
  ///     "hi" -> "Hindi"
  ///     else -> "English"
  ///   }
  /// }
  /// ```
  String _getLanguage() {
    final locale = Platform.localeName.split('_').first; // e.g. "hi", "mr"
    switch (locale) {
      case 'mr':
        return 'Marathi';
      case 'hi':
        return 'Hindi';
      default:
        return 'English';
    }
  }

  int _pageCount(List<WalkthroughItem> items) =>
      items.isNotEmpty ? items.length : _staticPages.length;

  void _next(List<WalkthroughItem> items) {
    final count = _pageCount(items);
    if (_currentIndex < count - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skip(List<WalkthroughItem> items) {
    // Kotlin: binding.btnSkip.setOnClickListener { finishOnboarding() }
    _finishOnboarding();
  }

  /// Kotlin equivalent:
  /// ```kotlin
  /// private fun finishOnboarding() {
  ///   getSharedPreferences("app_prefs", MODE_PRIVATE)
  ///     .edit().putBoolean("onboarding_completed", true).apply()
  ///   startActivity(Intent(this, RoleSelectedActivity::class.java))
  ///   finish()
  /// }
  /// ```
  // Future<void> _finishOnboarding() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setBool('onboarding_completed', true);
  //   if (mounted) context.go(AppRoutes.selectRole);
  // }

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);
    if (!mounted) return;

    // ← ADD THIS: if already logged in, skip select role, go to home
    final appPrefs = AppPrefs.instance;
    if (appPrefs.isLoggedIn && appPrefs.userId.isNotEmpty) {
      final role = RoleUtils.resolve(
        isLoggedIn: appPrefs.isLoggedIn,
        roleId: appPrefs.roleId,
        appRole: appPrefs.appRole,
      );
      context.go(RoleUtils.homeRouteFor(role));
      return;
    }

    context.go(AppRoutes.selectRole);
  }

  /// Kotlin equivalent:
  /// ```kotlin
  /// private fun updateButtonVisibility(position: Int) {
  ///   when (position) {
  ///     0                        -> show btnNext only
  ///     walkthroughList.size - 1 -> show btnContinue only
  ///     else                     -> show btnSkip + btnNext
  ///   }
  /// }
  /// ```
  _ButtonState _buttonState(int position, int pageCount) {
    if (position == 0) return _ButtonState.nextOnly;
    if (position == pageCount - 1) return _ButtonState.continueOnly;
    return _ButtonState.skipAndNext;
  }

  @override
  Widget build(BuildContext context) {
    final walkthroughState = ref.watch(walkthroughControllerProvider);

    return walkthroughState.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => _buildScaffold(context, []),
      data: (response) => _buildScaffold(context, response?.data ?? []),
    );
  }

  Widget _buildScaffold(BuildContext context, List<WalkthroughItem> items) {
    final pageCount = _pageCount(items);
    final btnState = _buttonState(_currentIndex, pageCount);

    return Scaffold(
      appBar: AppBar(
        // Skip button in AppBar: visible only on middle pages (not first, not last)
        // Kotlin: btnSkip → VISIBLE in else branch, GONE on page 0 and last page
        // actions: btnState == _ButtonState.skipAndNext
        //     ? [
        //   TextButton(
        //     //onPressed: () => _skip(items),
        //     onPressed: () => _skip(items),
        //     child: const Text("Skip"),
        //   ),
        // ]
        //     : null,
        actions: btnState == _ButtonState.skipAndNext
            ? [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: InkWell(
              onTap: () => _skip(items),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.primary, // Filled color
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "Skip",
                  style: TextStyle(
                    color: context.colorScheme.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ]
            : null,
      ),

      body: SafeArea(
        child: PageView.builder(
          controller: _controller,
          itemCount: pageCount,
          onPageChanged: (index) => setState(() => _currentIndex = index),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // IMAGE
                  Expanded(
                    flex: 3,
                    child: _buildImage(items, index),
                  ),

                  const SizedBox(height: 20),

                  // TITLE
                  Text(
                    items.isNotEmpty
                        ? items[index].title
                        : _staticPages[index].title,
                    textAlign: TextAlign.center,
                    style: context.textTheme.headlineSmall,
                  ),

                  const SizedBox(height: 12),

                  // SUBTITLE / DESCRIPTION
                  Text(
                    items.isNotEmpty
                        ? items[index].description
                        : _staticPages[index].subtitle,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyLarge,
                  ),

                  const Spacer(),
                ],
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildIndicators(context, pageCount),
              const SizedBox(height: 20),
              _buildButtons(context, items, btnState),
            ],
          ),
        ),
      ),
    );
  }

  /// Glide equivalent: loads network image if URL present, else shows asset fallback
  /// Kotlin:
  /// ```kotlin
  /// if (!item.image.isNullOrEmpty()) {
  ///   Glide.with(...).load(item.image.toSafeUrl()).centerCrop()...
  /// } else {
  ///   holder.imageView.setImageResource(R.drawable.no_data_found)
  /// }
  /// ```
  Widget _buildImage(List<WalkthroughItem> items, int index) {
    if (items.isNotEmpty) {
      final url = items[index].image.trim();
      if (url.isNotEmpty) {
        return CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.contain,
          placeholder: (_, __) =>
          const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          errorWidget: (_, __, ___) =>
              Image.asset(AppAssets.splashLogo, fit: BoxFit.contain),
        );
      }
    }
    return Image.asset(AppAssets.splashLogo, fit: BoxFit.contain);
  }

  /// Kotlin equivalent of btnNext / btnContinue row
  /// btnBack is always GONE (Kotlin has it commented out too)
  Widget _buildButtons(
      BuildContext context,
      List<WalkthroughItem> items,
      _ButtonState btnState,
      ) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: switch (btnState) {
        _ButtonState.nextOnly => ElevatedButton(
          onPressed: () => _next(items),
          child: const Text("Next"),
        ),
        _ButtonState.skipAndNext => ElevatedButton(
          onPressed: () => _next(items),
          child: const Text("Next"),
        ),
        _ButtonState.continueOnly => ElevatedButton(
          onPressed: _finishOnboarding,
          child: const Text("Continue"),
        ),
      },
    );
  }

  Widget _buildIndicators(BuildContext context, int pageCount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pageCount,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentIndex == index ? 24 : 8,
          decoration: BoxDecoration(
            color: _currentIndex == index
                ? context.colorScheme.primary
                : context.colorScheme.outlineVariant,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}

enum _ButtonState { nextOnly, skipAndNext, continueOnly }

class _StaticPage {
  final String title;
  final String subtitle;
  const _StaticPage({required this.title, required this.subtitle});
}
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<_OnboardModel> _pages = [
    _OnboardModel(
      image: AppAssets.splashLogo,
      title: "Find Skilled & Local Internship Opportunities Faster with upXgen",
      subtitle:
          "No Agents, No Long Queues. Get Job Offers From Verified Employers Directly On",
    ),
    _OnboardModel(
      image: AppAssets.splashLogo,
      title: "Employers Reach Out To You",
      subtitle:
          "Create Your Profile Once & Start Receiving Job Offers From Companies Near Your Locally",
    ),
    _OnboardModel(
      image: AppAssets.splashLogo,
      title: "Boost Your Knowledge with upXgen",
      subtitle:
          "Work Smart, Not Hard.\nGet Vetter-Paying Gigs & Consistent Opportunities Every Day.",
    ),
    _OnboardModel(
      image: AppAssets.splashLogo,
      title: "Start Your Journey With upXgen",
      subtitle:
          "Explore Exciting Internships That Help You Learn, Grow, & Build Your Career",
    ),
  ];

  void _next() {
    if (_currentIndex < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      context.go(AppRoutes.selectRole);
    }
  }

  void _skip() {
    _controller.jumpToPage(_pages.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// APP BAR (Always consistent)
      appBar: AppBar(
        actions: _currentIndex == _pages.length - 1
            ? null
            : [TextButton(onPressed: _skip, child: const Text("Skip"))],
      ),

      /// BODY (Only scrollable content)
      body: SafeArea(
        child: PageView.builder(
          controller: _controller,
          itemCount: _pages.length,
          onPageChanged: (index) {
            setState(() => _currentIndex = index);
          },
          itemBuilder: (context, index) {
            final page = _pages[index];

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  /// IMAGE (Top 3/4)
                  Expanded(
                    flex: 3,
                    child: Image.asset(page.image, fit: BoxFit.contain),
                  ),

                  const SizedBox(height: 20),

                  /// TITLE
                  Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: context.textTheme.headlineSmall,
                  ),

                  const SizedBox(height: 12),

                  /// SUBTITLE
                  Text(
                    page.subtitle,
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

      /// FIXED BOTTOM AREA (Indicator + Button)
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// INDICATORS (Fixed)
              _buildIndicators(context),

              const SizedBox(height: 20),

              /// BUTTON (Fixed)
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _next,
                  child: Text(
                    _currentIndex == _pages.length - 1 ? "Continue" : "Next",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicators(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _pages.length,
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

class _OnboardModel {
  final String image;
  final String title;
  final String subtitle;

  _OnboardModel({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

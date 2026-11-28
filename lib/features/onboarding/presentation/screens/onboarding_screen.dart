import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/router/route_paths.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/get_started_button.dart';
import '../widgets/movie_poster_collage.dart';
import '../widgets/onboarding_content.dart';
import '../widgets/page_indicator.dart';

/// Full 3-screen Onboarding experience for Movix.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;

  final List<Map<String, String>> _pages = const [
    {
      'title': 'Welcome to Movix',
      'description':
          'The best movie streaming app of the century to make your days great!',
    },
    {
      'title': 'Explore Blockbusters',
      'description':
          'Discover thousands of trending movies and TV series with high-quality trailers.',
    },
    {
      'title': 'Stream Anywhere',
      'description':
          'Save your favorites to your watchlist and enjoy cinema right in your pocket.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onButtonPressed(int currentPage) {
    if (currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      context.go(RoutePaths.login);
    }
  }

  void _onSkip() {
    context.go(RoutePaths.login);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    final isLastPage = state.currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppColors.darkBackground,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      ),
      body: Stack(
        children: [
          // Full-screen PageView for all 3 screens
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              ref.read(onboardingProvider.notifier).setPage(index);
            },
            itemBuilder: (context, index) {
              final page = _pages[index];
              return Stack(
                children: [
                  // Movie poster collage in upper area
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: MoviePosterCollage(
                      alignment: index == 0
                          ? Alignment.topCenter
                          : (index == 1
                                ? Alignment.center
                                : Alignment.bottomCenter),
                    ),
                  ),
                  // Content text for this page
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 144,
                    child: OnboardingContent(
                      title: page['title']!,
                      description: page['description']!,
                    ),
                  ),
                ],
              );
            },
          ),

          // Top Skip Button (visible on screens 1 & 2)
          if (!isLastPage)
            Positioned(
              top: 16,
              right: 20,
              child: SafeArea(
                child: TextButton(
                  onPressed: _onSkip,
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColors.darkTextSecondary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

          // Bottom Controls: Page Indicator + Action Button
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 20.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 3-dot indicator
                    PageIndicator(
                      count: _pages.length,
                      currentIndex: state.currentPage,
                    ),
                    const SizedBox(height: 24.0),
                    // Next / Get Started button
                    GetStartedButton(
                      text: isLastPage ? 'Get Started' : 'Next',
                      onPressed: () => _onButtonPressed(state.currentPage),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

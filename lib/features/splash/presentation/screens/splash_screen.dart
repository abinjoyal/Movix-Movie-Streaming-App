import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/router/route_paths.dart';
import '../providers/splash_provider.dart';
import '../widgets/splash_loader.dart';

/// Splash Screen for Movix.
/// Displays pure white background, centered Movix "M" logo, and a red circular loader.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _hasNavigated = false;

  void _navigateToTarget(SplashTarget target) {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;

    final destination = target == SplashTarget.home
        ? RoutePaths.home
        : RoutePaths.onboarding;

    context.go(destination);
  }

  @override
  Widget build(BuildContext context) {
    // Listen for completion of initialization
    ref.listen<AsyncValue<SplashTarget>>(
      splashInitializationProvider,
      (previous, next) {
        next.whenData(_navigateToTarget);
      },
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        backgroundColor: Colors.white,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: Colors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
      ),
      body: SafeArea(
        child: SizedBox.expand(
          child: Column(
            children: [
              const Spacer(flex: 3),
              Image.asset(
                AppAssets.logo,
                width: 124,
                height: 124,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 48),
              const SplashLoader(size: 28),
              const Spacer(flex: 4),
            ],
          ),
        ),
      ),
    );
  }
}


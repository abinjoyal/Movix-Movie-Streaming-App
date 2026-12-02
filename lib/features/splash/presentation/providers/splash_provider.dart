import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/supabase/supabase_service.dart';
import '../../../../core/utils/logger.dart';

/// Target destination after splash initialization.
enum SplashTarget {
  onboarding,
  home,
}

/// Provider managing initial application verification and auth check.
final splashInitializationProvider = FutureProvider<SplashTarget>((ref) async {
  // Enforce a minimum display duration so the splash transition feels natural
  await Future.delayed(const Duration(milliseconds: 2000));

  try {
    if (SupabaseService.isInitialized) {
      final client = SupabaseService.client;
      final session = client?.auth.currentSession;
      if (session != null) {
        AppLogger.i('Active user session detected. Navigating to Home.');
        return SplashTarget.home;
      }
    }
  } catch (e, stackTrace) {
    AppLogger.e('Splash auth check error: $e', error: e, stackTrace: stackTrace);
  }

  // Navigate to Onboarding by default for unauthenticated users
  AppLogger.i('No active session. Navigating to Onboarding.');
  return SplashTarget.onboarding;
});


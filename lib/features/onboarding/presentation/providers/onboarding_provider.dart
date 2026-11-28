import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State for the onboarding flow.
class OnboardingState {
  final int currentPage;
  final int totalPages;

  const OnboardingState({
    this.currentPage = 0,
    this.totalPages = 3,
  });

  bool get isLastPage => currentPage == totalPages - 1;

  OnboardingState copyWith({int? currentPage, int? totalPages}) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
    );
  }
}

/// Notifier that manages the active onboarding page index.
class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(const OnboardingState());

  void setPage(int index) {
    if (state.currentPage != index) {
      state = state.copyWith(currentPage: index);
    }
  }
}

/// Provider exposing [OnboardingState].
final onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier();
});


import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';

/// Small onboarding page indicator with an active red pill and subtle grey inactive dots.
class PageIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;

  const PageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4.0),
          width: isActive ? 24.0 : 8.0,
          height: 8.0,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryRed : const Color(0xFF383842),
            borderRadius: BorderRadius.circular(4.0),
          ),
        );
      }),
    );
  }
}


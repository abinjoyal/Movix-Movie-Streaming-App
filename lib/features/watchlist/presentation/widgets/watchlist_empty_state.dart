import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Empty state illustration & message matching Figma Screen 45.
class WatchlistEmptyState extends StatelessWidget {
  final VoidCallback? onExploreTap;

  const WatchlistEmptyState({
    super.key,
    this.onExploreTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 36.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. Two Overlapping Clipboards Illustration Matching Figma
            SizedBox(
              width: 180,
              height: 180,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back slanted sheet
                  Transform.rotate(
                    angle: -0.18,
                    child: Container(
                      width: 120,
                      height: 150,
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E202B) : const Color(0xFFF9F9FB),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isDark ? const Color(0xFF2E323E) : const Color(0xFFE0E0E0),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 38,
                            height: 14,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryRed,
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(4),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Front clipboard
                  Container(
                    width: 125,
                    height: 155,
                    margin: const EdgeInsets.only(left: 20, top: 12),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF242734) : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isDark ? const Color(0xFF383B48) : const Color(0xFFD6D6D6),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Red clip at top
                        Container(
                          width: 44,
                          height: 16,
                          decoration: const BoxDecoration(
                            color: AppColors.primaryRed,
                            borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(4),
                            ),
                          ),
                        ),
                        const Spacer(),
                        // Inner blank placeholder rectangle
                        Container(
                          width: 95,
                          height: 105,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1B1D26)
                                : const Color(0xFFF2F2F5),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 2. Heading
            const Text(
              'Your List is Empty',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryRed,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 12),

            // 3. Description
            Text(
              'It seems that you haven\'t added any movies to this list',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : const Color(0xFF757575),
              ),
            ),
            const SizedBox(height: 28),

            // 4. Explore Button
            if (onExploreTap != null)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryRed,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: onExploreTap,
                child: const Text(
                  'Explore Movies',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}


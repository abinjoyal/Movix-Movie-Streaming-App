import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

class PremiumCard extends StatelessWidget {
  final bool isPremium;
  final VoidCallback onTap;

  const PremiumCard({
    super.key,
    required this.isPremium,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final cardBgColor =
        isDark ? const Color(0xFF1B1B22) : Colors.white;
    final subtitleColor =
        isDark ? const Color(0xFF9E9E9E) : const Color(0xFF757575);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.primaryRed,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryRed.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 16.0),
            child: Row(
              children: [
                // Red Crown Icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF331418)
                        : const Color(0xFFFEEAEB),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.workspace_premium_rounded,
                      size: 28,
                      color: AppColors.primaryRed,
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Title & Description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isPremium ? 'VIP Premium Active' : 'Join Premium!',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryRed,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isPremium
                            ? 'All movies unlocked in 4K HDR with unlimited downloads.'
                            : 'Enjoy watching Full HD movies without restrictions and without ads',
                        style: TextStyle(
                          fontSize: 12,
                          color: subtitleColor,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),

                // Right Arrow Chevron
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppColors.primaryRed,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


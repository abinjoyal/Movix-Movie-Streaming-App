import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/subscription.dart';
import 'subscription_benefits.dart';

class PremiumPlanCard extends StatelessWidget {
  final SubscriptionPlan plan;
  final bool isSelected;
  final VoidCallback onTap;

  const PremiumPlanCard({
    super.key,
    required this.plan,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final cardBg = isDark ? const Color(0xFF1B1B22) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final borderColor = isSelected
        ? AppColors.primaryRed
        : (isDark ? const Color(0xFF2C2C38) : const Color(0xFFE0E0E0));

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: borderColor,
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: AppColors.primaryRed.withValues(alpha: 0.12),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Column(
          children: [
            // Red Crown Icon
            const Icon(
              Icons.workspace_premium_rounded,
              color: AppColors.primaryRed,
              size: 40,
            ),
            const SizedBox(height: 12),

            // Price & Period
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '${plan.currency}${plan.price}',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                    color: textColor,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '/${plan.billingPeriod}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Divider(
              color: isDark ? const Color(0xFF2C2C38) : const Color(0xFFEEEEEE),
              thickness: 1,
            ),
            const SizedBox(height: 12),

            // Benefits list
            ...plan.benefits.map((b) => SubscriptionBenefitItem(text: b)),
          ],
        ),
      ),
    );
  }
}


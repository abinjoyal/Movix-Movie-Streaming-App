import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/widgets/app_loading_indicator.dart';
import '../providers/subscription_provider.dart';
import '../widgets/premium_plan_card.dart';

/// Subscribe to Premium Screen matching Figma Screen 50.
class SubscriptionScreen extends ConsumerWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionProvider);
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final subtitleColor =
        isDark ? const Color(0xFFB0B0B0) : const Color(0xFF616161);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : const Color(0xFF1F1F1F),
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: state.isLoading
          ? const Center(child: AppLoadingIndicator())
          : SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 8),

                          // 1. Heading "Subscribe to Premium"
                          const Text(
                            'Subscribe to Premium',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryRed,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // 2. Subtitle
                          Text(
                            'Enjoy watching Full HD movies, without\nrestrictions and without ads',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.4,
                              color: subtitleColor,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // 3. Plan Cards (Monthly & Yearly)
                          ...state.plans.map((plan) {
                            final isSelected =
                                state.selectedPlan?.id == plan.id;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 18.0),
                              child: PremiumPlanCard(
                                plan: plan,
                                isSelected: isSelected,
                                onTap: () {
                                  ref
                                      .read(subscriptionProvider.notifier)
                                      .selectPlan(plan);
                                },
                              ),
                            );
                          }),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                  // 4. Red "Continue" Pill Button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: state.selectedPlan == null
                            ? null
                            : () => context.push(RoutePaths.paymentMethod),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryRed,
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shadowColor:
                              AppColors.primaryRed.withValues(alpha: 0.35),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}


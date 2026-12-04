import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/route_paths.dart';
import '../../../profile/presentation/providers/profile_provider.dart';
import '../providers/subscription_provider.dart';
import '../widgets/payment_summary.dart';
import '../widgets/premium_plan_card.dart';
import '../widgets/subscription_success_dialog.dart';

/// Review Summary Screen matching Figma Screen 54.
class ReviewSummaryScreen extends ConsumerWidget {
  const ReviewSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionProvider);
    final plan = state.selectedPlan;
    final method = state.selectedPaymentMethod;
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final cardBg = isDark ? const Color(0xFF1B1B22) : const Color(0xFFF9F9FB);
    final borderColor = isDark ? const Color(0xFF2C2C38) : const Color(0xFFEEEEEE);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Review Summary',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      body: plan == null
          ? const Center(child: Text('No plan selected.'))
          : SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Plan Summary Card
                          PremiumPlanCard(
                            plan: plan,
                            isSelected: true,
                            onTap: () {},
                          ),
                          const SizedBox(height: 20),

                          // 2. Financial Breakdown Card
                          PaymentSummaryCard(
                            amount: plan.price,
                            tax: state.taxAmount,
                            total: state.totalAmount,
                          ),
                          const SizedBox(height: 20),

                          // 3. Selected Payment Method Tile
                          if (method != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                              decoration: BoxDecoration(
                                color: cardBg,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: borderColor),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.credit_card_rounded,
                                    color: AppColors.primaryRed,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      method.title,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: textColor,
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => context.push(RoutePaths.paymentSelection),
                                    child: const Text(
                                      'Change',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primaryRed,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),

                  // 4. Red "Confirm Payment" Pill Button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: state.isPaymentProcessing
                            ? null
                            : () async {
                                final success = await ref
                                    .read(subscriptionProvider.notifier)
                                    .processPayment();

                                if (!context.mounted) return;

                                if (success) {
                                  // Update VIP status in profileProvider
                                  await ref.read(profileProvider.notifier).upgradeToPremium();

                                  // Show Congratulations Success Dialog (Figma Screen 55)
                                  if (!context.mounted) return;
                                  SubscriptionSuccessDialog.show(
                                    context,
                                    onDismiss: () {
                                      Navigator.of(context).pop();
                                      context.go(RoutePaths.home);
                                    },
                                  );
                                } else {
                                  context.showSnackBar(
                                    state.errorMessage ?? 'Payment failed',
                                    isError: true,
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryRed,
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shadowColor: AppColors.primaryRed.withValues(alpha: 0.35),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        child: state.isPaymentProcessing
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Confirm Payment',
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


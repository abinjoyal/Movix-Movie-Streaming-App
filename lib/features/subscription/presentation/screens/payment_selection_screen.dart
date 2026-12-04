import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/route_paths.dart';
import '../providers/subscription_provider.dart';
import '../widgets/payment_method_card.dart';

/// Payment Selection Screen matching Figma Screen 53.
class PaymentSelectionScreen extends ConsumerWidget {
  const PaymentSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionProvider);
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final subtitleColor =
        isDark ? const Color(0xFF9E9E9E) : const Color(0xFF757575);
    final addCardBg =
        isDark ? const Color(0xFF331418) : const Color(0xFFFEEAEB);
    final addCardTextColor =
        isDark ? const Color(0xFFFF5252) : AppColors.primaryRed;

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
          'Payment',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.qr_code_scanner_rounded, color: textColor),
            onPressed: () => context.showSnackBar('Scan card feature ready.'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                children: [
                  Text(
                    'Select the payment method you want to use',
                    style: TextStyle(
                      fontSize: 14,
                      color: subtitleColor,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // List of all payment methods (including saved card)
                  ...state.paymentMethods.map((method) {
                    final isSelected =
                        state.selectedPaymentMethod?.id == method.id;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14.0),
                      child: PaymentMethodCard(
                        method: method,
                        isSelected: isSelected,
                        onTap: () {
                          ref
                              .read(subscriptionProvider.notifier)
                              .selectPaymentMethod(method);
                        },
                      ),
                    );
                  }),
                  const SizedBox(height: 12),

                  // "Add New Card" Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => context.push(RoutePaths.addCard),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: addCardBg,
                        foregroundColor: addCardTextColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                      child: const Text(
                        'Add New Card',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Red "Continue" Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: state.selectedPaymentMethod == null
                      ? null
                      : () => context.push(RoutePaths.reviewSummary),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryRed,
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shadowColor: AppColors.primaryRed.withValues(alpha: 0.35),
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


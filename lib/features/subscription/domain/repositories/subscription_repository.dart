import '../entities/payment_method.dart';
import '../entities/subscription.dart';

abstract class SubscriptionRepository {
  Future<List<SubscriptionPlan>> getSubscriptionPlans();
  Future<List<PaymentMethodItem>> getSavedPaymentMethods();
  Future<PaymentMethodItem> saveCardPaymentMethod({
    required String cardHolderName,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  });
  Future<UserSubscription> processSubscriptionPayment({
    required String planId,
    required String paymentMethodId,
    required double totalAmount,
  });
  Future<UserSubscription?> getCurrentSubscription(String userId);
}


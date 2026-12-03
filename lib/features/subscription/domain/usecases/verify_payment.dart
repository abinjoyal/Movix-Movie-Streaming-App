import '../entities/subscription.dart';
import '../repositories/subscription_repository.dart';

class VerifyPaymentUseCase {
  final SubscriptionRepository _repository;

  VerifyPaymentUseCase(this._repository);

  Future<UserSubscription> call({
    required String planId,
    required String paymentMethodId,
    required double totalAmount,
  }) {
    return _repository.processSubscriptionPayment(
      planId: planId,
      paymentMethodId: paymentMethodId,
      totalAmount: totalAmount,
    );
  }
}


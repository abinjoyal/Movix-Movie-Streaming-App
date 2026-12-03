import '../entities/payment_method.dart';
import '../repositories/subscription_repository.dart';

class CreatePaymentUseCase {
  final SubscriptionRepository _repository;

  CreatePaymentUseCase(this._repository);

  Future<PaymentMethodItem> call({
    required String cardHolderName,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  }) {
    return _repository.saveCardPaymentMethod(
      cardHolderName: cardHolderName,
      cardNumber: cardNumber,
      expiryDate: expiryDate,
      cvv: cvv,
    );
  }
}


import '../../domain/entities/payment_method.dart';
import '../models/payment_model.dart';

abstract class PaymentRemoteDataSource {
  Future<List<PaymentMethodModel>> getPaymentMethods();
  Future<PaymentMethodModel> addCardPaymentMethod({
    required String cardHolderName,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  });
}

class PaymentRemoteDataSourceImpl implements PaymentRemoteDataSource {
  final List<PaymentMethodModel> _methods = [
    const PaymentMethodModel(
      id: 'method_paypal',
      type: PaymentType.paypal,
      title: 'PayPal',
      subtitle: 'Pay via verified PayPal account',
      isDefault: true,
    ),
    const PaymentMethodModel(
      id: 'method_google_pay',
      type: PaymentType.googlePay,
      title: 'Google Pay',
      subtitle: 'Fast one-tap checkout',
      isDefault: false,
    ),
    const PaymentMethodModel(
      id: 'method_apple_pay',
      type: PaymentType.applePay,
      title: 'Apple Pay',
      subtitle: 'Secured with Touch/Face ID',
      isDefault: false,
    ),
  ];

  @override
  Future<List<PaymentMethodModel>> getPaymentMethods() async {
    return List.unmodifiable(_methods);
  }

  @override
  Future<PaymentMethodModel> addCardPaymentMethod({
    required String cardHolderName,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  }) async {
    final cleanedNumber = cardNumber.replaceAll(RegExp(r'\s+'), '');
    final last4 = cleanedNumber.length >= 4
        ? cleanedNumber.substring(cleanedNumber.length - 4)
        : '4679';

    final newCard = PaymentMethodModel(
      id: 'card_${DateTime.now().millisecondsSinceEpoch}',
      type: PaymentType.creditCard,
      title: '•••• •••• •••• $last4',
      cardHolderName: cardHolderName,
      cardNumberLast4: last4,
      expiryDate: expiryDate,
      isDefault: true,
    );

    // Set all others to false
    for (int i = 0; i < _methods.length; i++) {
      _methods[i] = _methods[i].copyWith(isDefault: false) as PaymentMethodModel;
    }
    _methods.add(newCard);

    return newCard;
  }
}


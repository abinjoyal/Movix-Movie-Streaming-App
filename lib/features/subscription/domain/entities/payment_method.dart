enum PaymentType {
  paypal,
  googlePay,
  applePay,
  creditCard,
}

class PaymentMethodItem {
  final String id;
  final PaymentType type;
  final String title;
  final String? subtitle;
  final String? cardHolderName;
  final String? cardNumberLast4;
  final String? expiryDate;
  final bool isDefault;

  const PaymentMethodItem({
    required this.id,
    required this.type,
    required this.title,
    this.subtitle,
    this.cardHolderName,
    this.cardNumberLast4,
    this.expiryDate,
    this.isDefault = false,
  });

  PaymentMethodItem copyWith({
    String? id,
    PaymentType? type,
    String? title,
    String? subtitle,
    String? cardHolderName,
    String? cardNumberLast4,
    String? expiryDate,
    bool? isDefault,
  }) {
    return PaymentMethodItem(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      cardHolderName: cardHolderName ?? this.cardHolderName,
      cardNumberLast4: cardNumberLast4 ?? this.cardNumberLast4,
      expiryDate: expiryDate ?? this.expiryDate,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}


import '../../domain/entities/payment_method.dart';

class PaymentMethodModel extends PaymentMethodItem {
  const PaymentMethodModel({
    required super.id,
    required super.type,
    required super.title,
    super.subtitle,
    super.cardHolderName,
    super.cardNumberLast4,
    super.expiryDate,
    super.isDefault,
  });

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodModel(
      id: json['id'] as String,
      type: PaymentType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => PaymentType.creditCard,
      ),
      title: json['title'] as String,
      subtitle: json['subtitle'] as String?,
      cardHolderName: json['card_holder_name'] as String?,
      cardNumberLast4: json['card_number_last4'] as String?,
      expiryDate: json['expiry_date'] as String?,
      isDefault: json['is_default'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'title': title,
      'subtitle': subtitle,
      'card_holder_name': cardHolderName,
      'card_number_last4': cardNumberLast4,
      'expiry_date': expiryDate,
      'is_default': isDefault,
    };
  }
}


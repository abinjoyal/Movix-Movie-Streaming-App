import '../../domain/entities/subscription.dart';

class SubscriptionPlanModel extends SubscriptionPlan {
  const SubscriptionPlanModel({
    required super.id,
    required super.name,
    required super.price,
    super.currency,
    required super.billingPeriod,
    required super.benefits,
    super.isPopular,
  });

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlanModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? '\$',
      billingPeriod: json['billing_period'] as String? ?? 'month',
      benefits: (json['benefits'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      isPopular: json['is_popular'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'currency': currency,
      'billing_period': billingPeriod,
      'benefits': benefits,
      'is_popular': isPopular,
    };
  }
}

class UserSubscriptionModel extends UserSubscription {
  const UserSubscriptionModel({
    required super.id,
    required super.userId,
    required super.planId,
    required super.paymentStatus,
    required super.subscriptionStatus,
    required super.paymentProvider,
    required super.transactionId,
    required super.startDate,
    required super.endDate,
    required super.createdAt,
  });

  factory UserSubscriptionModel.fromJson(Map<String, dynamic> json) {
    return UserSubscriptionModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      planId: json['plan_id'] as String,
      paymentStatus: json['payment_status'] as String? ?? 'completed',
      subscriptionStatus: json['subscription_status'] as String? ?? 'active',
      paymentProvider: json['payment_provider'] as String? ?? 'stripe',
      transactionId: json['transaction_id'] as String? ?? '',
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'] as String)
          : DateTime.now(),
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : DateTime.now().add(const Duration(days: 30)),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'plan_id': planId,
      'payment_status': paymentStatus,
      'subscription_status': subscriptionStatus,
      'payment_provider': paymentProvider,
      'transaction_id': transactionId,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}


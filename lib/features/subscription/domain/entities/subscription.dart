class SubscriptionPlan {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String billingPeriod; // 'month' or 'year'
  final List<String> benefits;
  final bool isPopular;

  const SubscriptionPlan({
    required this.id,
    required this.name,
    required this.price,
    this.currency = '\$',
    required this.billingPeriod,
    required this.benefits,
    this.isPopular = false,
  });

  String get formattedPrice => '$currency$price / $billingPeriod';
}

class UserSubscription {
  final String id;
  final String userId;
  final String planId;
  final String paymentStatus; // 'completed', 'pending', 'failed'
  final String subscriptionStatus; // 'active', 'canceled', 'expired'
  final String paymentProvider; // 'stripe', 'paypal', 'apple_pay', 'google_pay'
  final String transactionId;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;

  const UserSubscription({
    required this.id,
    required this.userId,
    required this.planId,
    required this.paymentStatus,
    required this.subscriptionStatus,
    required this.paymentProvider,
    required this.transactionId,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
  });

  bool get isActive => subscriptionStatus == 'active';
}


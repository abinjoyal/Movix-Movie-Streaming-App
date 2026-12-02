import '../../domain/entities/payment_method.dart';
import '../../domain/entities/subscription.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../datasources/payment_remote_datasource.dart';
import '../datasources/subscription_remote_datasource.dart';
import '../models/subscription_model.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource _subscriptionDataSource;
  final PaymentRemoteDataSource _paymentDataSource;

  SubscriptionRepositoryImpl(
    this._subscriptionDataSource,
    this._paymentDataSource,
  );

  @override
  Future<List<SubscriptionPlan>> getSubscriptionPlans() async {
    return _subscriptionDataSource.getPlans();
  }

  @override
  Future<List<PaymentMethodItem>> getSavedPaymentMethods() async {
    return _paymentDataSource.getPaymentMethods();
  }

  @override
  Future<PaymentMethodItem> saveCardPaymentMethod({
    required String cardHolderName,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  }) async {
    return _paymentDataSource.addCardPaymentMethod(
      cardHolderName: cardHolderName,
      cardNumber: cardNumber,
      expiryDate: expiryDate,
      cvv: cvv,
    );
  }

  @override
  Future<UserSubscription> processSubscriptionPayment({
    required String planId,
    required String paymentMethodId,
    required double totalAmount,
  }) async {
    final now = DateTime.now();
    final isYearly = planId.contains('year');
    final endDate = isYearly ? now.add(const Duration(days: 365)) : now.add(const Duration(days: 30));

    final model = UserSubscriptionModel(
      id: 'sub_${now.millisecondsSinceEpoch}',
      userId: 'user_andrew_ainsley',
      planId: planId,
      paymentStatus: 'completed',
      subscriptionStatus: 'active',
      paymentProvider: paymentMethodId,
      transactionId: 'txn_${now.millisecondsSinceEpoch}',
      startDate: now,
      endDate: endDate,
      createdAt: now,
    );

    return _subscriptionDataSource.createSubscription(model);
  }

  @override
  Future<UserSubscription?> getCurrentSubscription(String userId) async {
    return _subscriptionDataSource.getCurrentSubscription(userId);
  }
}


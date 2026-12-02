import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/supabase/supabase_config.dart';
import '../../../../core/supabase/supabase_service.dart';
import '../models/subscription_model.dart';

abstract class SubscriptionRemoteDataSource {
  Future<List<SubscriptionPlanModel>> getPlans();
  Future<UserSubscriptionModel> createSubscription(UserSubscriptionModel subscription);
  Future<UserSubscriptionModel?> getCurrentSubscription(String userId);
}

class SubscriptionRemoteDataSourceImpl implements SubscriptionRemoteDataSource {
  final SupabaseClient? _client;

  final List<SubscriptionPlanModel> _availablePlans = const [
    SubscriptionPlanModel(
      id: 'plan_monthly',
      name: 'Monthly Premium',
      price: 9.99,
      billingPeriod: 'month',
      benefits: [
        'Watch all you want. Ad-free.',
        'Allows streaming of 4K',
        'Video & Audio Quality is Better',
      ],
      isPopular: false,
    ),
    SubscriptionPlanModel(
      id: 'plan_yearly',
      name: 'Yearly Premium',
      price: 99.99,
      billingPeriod: 'year',
      benefits: [
        'Watch all you want. Ad-free.',
        'Allows streaming of 4K',
        'Video & Audio Quality is Better',
      ],
      isPopular: true,
    ),
  ];

  SubscriptionRemoteDataSourceImpl(this._client);

  @override
  Future<List<SubscriptionPlanModel>> getPlans() async {
    return _availablePlans;
  }

  @override
  Future<UserSubscriptionModel> createSubscription(
    UserSubscriptionModel subscription,
  ) async {
    final client = _client;
    if (SupabaseConfig.isConfigured &&
        SupabaseService.isInitialized &&
        client != null) {
      try {
        await client.from('subscriptions').insert(subscription.toJson());
      } catch (_) {}
    }
    return subscription;
  }

  @override
  Future<UserSubscriptionModel?> getCurrentSubscription(String userId) async {
    final client = _client;
    if (!SupabaseConfig.isConfigured ||
        !SupabaseService.isInitialized ||
        client == null) {
      return null;
    }

    try {
      final data = await client
          .from('subscriptions')
          .select()
          .eq('user_id', userId)
          .eq('subscription_status', 'active')
          .order('created_at', ascending: false)
          .maybeSingle();

      if (data == null) return null;
      return UserSubscriptionModel.fromJson(data);
    } catch (_) {
      return null;
    }
  }
}


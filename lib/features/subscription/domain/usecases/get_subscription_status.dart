import '../entities/subscription.dart';
import '../repositories/subscription_repository.dart';

class GetSubscriptionStatusUseCase {
  final SubscriptionRepository _repository;

  GetSubscriptionStatusUseCase(this._repository);

  Future<UserSubscription?> call(String userId) {
    return _repository.getCurrentSubscription(userId);
  }
}


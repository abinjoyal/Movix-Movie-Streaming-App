import '../entities/subscription.dart';
import '../repositories/subscription_repository.dart';

class GetSubscriptionPlansUseCase {
  final SubscriptionRepository _repository;

  GetSubscriptionPlansUseCase(this._repository);

  Future<List<SubscriptionPlan>> call() {
    return _repository.getSubscriptionPlans();
  }
}


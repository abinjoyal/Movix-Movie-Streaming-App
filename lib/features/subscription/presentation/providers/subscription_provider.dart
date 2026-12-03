import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/supabase/supabase_service.dart';
import '../../data/datasources/payment_remote_datasource.dart';
import '../../data/datasources/subscription_remote_datasource.dart';
import '../../data/repositories/subscription_repository_impl.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/entities/subscription.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../../domain/usecases/create_payment.dart';
import '../../domain/usecases/get_subscription_plans.dart';
import '../../domain/usecases/get_subscription_status.dart';
import '../../domain/usecases/verify_payment.dart';

class SubscriptionState {
  final bool isLoading;
  final List<SubscriptionPlan> plans;
  final SubscriptionPlan? selectedPlan;
  final List<PaymentMethodItem> paymentMethods;
  final PaymentMethodItem? selectedPaymentMethod;
  final UserSubscription? activeSubscription;
  final bool isPaymentProcessing;
  final String? errorMessage;

  const SubscriptionState({
    this.isLoading = false,
    this.plans = const [],
    this.selectedPlan,
    this.paymentMethods = const [],
    this.selectedPaymentMethod,
    this.activeSubscription,
    this.isPaymentProcessing = false,
    this.errorMessage,
  });

  SubscriptionState copyWith({
    bool? isLoading,
    List<SubscriptionPlan>? plans,
    SubscriptionPlan? selectedPlan,
    List<PaymentMethodItem>? paymentMethods,
    PaymentMethodItem? selectedPaymentMethod,
    UserSubscription? activeSubscription,
    bool? isPaymentProcessing,
    String? errorMessage,
  }) {
    return SubscriptionState(
      isLoading: isLoading ?? this.isLoading,
      plans: plans ?? this.plans,
      selectedPlan: selectedPlan ?? this.selectedPlan,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
      activeSubscription: activeSubscription ?? this.activeSubscription,
      isPaymentProcessing: isPaymentProcessing ?? this.isPaymentProcessing,
      errorMessage: errorMessage,
    );
  }

  double get taxAmount => 1.99;
  double get totalAmount => (selectedPlan?.price ?? 9.99) + taxAmount;
}

class SubscriptionNotifier extends StateNotifier<SubscriptionState> {
  final GetSubscriptionPlansUseCase _getPlans;
  final CreatePaymentUseCase _createPayment;
  final VerifyPaymentUseCase _verifyPayment;
  final GetSubscriptionStatusUseCase _getStatus;

  SubscriptionNotifier(
    this._getPlans,
    this._createPayment,
    this._verifyPayment,
    this._getStatus,
  ) : super(const SubscriptionState()) {
    loadData();
  }

  String get _currentUserId =>
      SupabaseService.client?.auth.currentUser?.id ?? 'user_andrew_ainsley';

  Future<void> loadData() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final plans = await _getPlans();
      final currentSubscription = await _getStatus(_currentUserId);
      // Default to monthly plan
      final defaultPlan = plans.isNotEmpty ? plans.first : null;
      state = state.copyWith(
        isLoading: false,
        plans: plans,
        selectedPlan: defaultPlan,
        activeSubscription: currentSubscription,
      );
      await loadPaymentMethods();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load subscription plans',
      );
    }
  }

  Future<void> refreshStatus() async {
    try {
      final currentSubscription = await _getStatus(_currentUserId);
      state = state.copyWith(activeSubscription: currentSubscription);
    } catch (_) {}
  }

  Future<void> loadPaymentMethods() async {
    final methods = [
      const PaymentMethodItem(
        id: 'method_paypal',
        type: PaymentType.paypal,
        title: 'PayPal',
        subtitle: 'Pay via verified PayPal account',
        isDefault: true,
      ),
      const PaymentMethodItem(
        id: 'method_google_pay',
        type: PaymentType.googlePay,
        title: 'Google Pay',
        subtitle: 'Fast one-tap checkout',
      ),
      const PaymentMethodItem(
        id: 'method_apple_pay',
        type: PaymentType.applePay,
        title: 'Apple Pay',
        subtitle: 'Secured with Touch/Face ID',
      ),
    ];

    state = state.copyWith(
      paymentMethods: methods,
      selectedPaymentMethod: methods.first,
    );
  }

  void selectPlan(SubscriptionPlan plan) {
    state = state.copyWith(selectedPlan: plan);
  }

  void selectPaymentMethod(PaymentMethodItem method) {
    state = state.copyWith(selectedPaymentMethod: method);
  }

  Future<PaymentMethodItem> addNewCard({
    required String cardHolderName,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  }) async {
    state = state.copyWith(isLoading: true);
    final card = await _createPayment(
      cardHolderName: cardHolderName,
      cardNumber: cardNumber,
      expiryDate: expiryDate,
      cvv: cvv,
    );

    final updatedMethods = [...state.paymentMethods, card];
    state = state.copyWith(
      isLoading: false,
      paymentMethods: updatedMethods,
      selectedPaymentMethod: card,
    );
    return card;
  }

  Future<bool> processPayment() async {
    final plan = state.selectedPlan;
    final method = state.selectedPaymentMethod;
    if (plan == null || method == null) return false;

    state = state.copyWith(isPaymentProcessing: true, errorMessage: null);
    try {
      final subscription = await _verifyPayment(
        planId: plan.id,
        paymentMethodId: method.id,
        totalAmount: state.totalAmount,
      );

      state = state.copyWith(
        isPaymentProcessing: false,
        activeSubscription: subscription,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isPaymentProcessing: false,
        errorMessage: 'Payment processing failed. Please try again.',
      );
      return false;
    }
  }
}

// ---------------- Providers ----------------

final subscriptionRemoteDataSourceProvider =
    Provider<SubscriptionRemoteDataSource>((ref) {
  return SubscriptionRemoteDataSourceImpl(ref.watch(supabaseClientProvider));
});

final paymentRemoteDataSourceProvider =
    Provider<PaymentRemoteDataSource>((ref) {
  return PaymentRemoteDataSourceImpl();
});

final subscriptionRepositoryProvider =
    Provider<SubscriptionRepository>((ref) {
  return SubscriptionRepositoryImpl(
    ref.watch(subscriptionRemoteDataSourceProvider),
    ref.watch(paymentRemoteDataSourceProvider),
  );
});

final getSubscriptionPlansUseCaseProvider =
    Provider<GetSubscriptionPlansUseCase>((ref) {
  return GetSubscriptionPlansUseCase(ref.watch(subscriptionRepositoryProvider));
});

final createPaymentUseCaseProvider = Provider<CreatePaymentUseCase>((ref) {
  return CreatePaymentUseCase(ref.watch(subscriptionRepositoryProvider));
});

final verifyPaymentUseCaseProvider = Provider<VerifyPaymentUseCase>((ref) {
  return VerifyPaymentUseCase(ref.watch(subscriptionRepositoryProvider));
});

final getSubscriptionStatusUseCaseProvider =
    Provider<GetSubscriptionStatusUseCase>((ref) {
  return GetSubscriptionStatusUseCase(ref.watch(subscriptionRepositoryProvider));
});

final subscriptionProvider =
    StateNotifierProvider<SubscriptionNotifier, SubscriptionState>((ref) {
  return SubscriptionNotifier(
    ref.watch(getSubscriptionPlansUseCaseProvider),
    ref.watch(createPaymentUseCaseProvider),
    ref.watch(verifyPaymentUseCaseProvider),
    ref.watch(getSubscriptionStatusUseCaseProvider),
  );
});


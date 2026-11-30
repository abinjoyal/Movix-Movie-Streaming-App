import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/supabase/supabase_service.dart';
import '../../data/datasources/profile_remote_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/update_profile.dart';

class ProfileState {
  final bool isLoading;
  final UserProfile? profile;
  final String? errorMessage;
  final String? successMessage;

  const ProfileState({
    this.isLoading = false,
    this.profile,
    this.errorMessage,
    this.successMessage,
  });

  ProfileState copyWith({
    bool? isLoading,
    UserProfile? profile,
    String? errorMessage,
    String? successMessage,
  }) {
    return ProfileState(
      isLoading: isLoading ?? this.isLoading,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  final GetProfileUseCase _getProfile;
  final UpdateProfileUseCase _updateProfile;

  ProfileNotifier(
    this._getProfile,
    this._updateProfile,
  ) : super(const ProfileState()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final profile = await _getProfile();
      state = state.copyWith(isLoading: false, profile: profile);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load profile',
      );
    }
  }

  Future<bool> updateProfileData({
    required String fullName,
    required String email,
    String? avatarUrl,
    String? preferredLanguage,
  }) async {
    final current = state.profile;
    if (current == null) return false;

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final updated = current.copyWith(
        fullName: fullName.trim(),
        email: email.trim(),
        avatarUrl: avatarUrl ?? current.avatarUrl,
        preferredLanguage: preferredLanguage ?? current.preferredLanguage,
        updatedAt: DateTime.now(),
      );

      final result = await _updateProfile(updated);
      state = state.copyWith(
        isLoading: false,
        profile: result,
        successMessage: 'Profile updated successfully!',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to update profile.',
      );
      return false;
    }
  }

  Future<void> updateLanguage(String language) async {
    final current = state.profile;
    if (current == null) return;

    try {
      final updated = current.copyWith(preferredLanguage: language);
      final result = await _updateProfile(updated);
      state = state.copyWith(profile: result);
    } catch (_) {}
  }

  Future<void> toggleNotifications(bool enabled) async {
    final current = state.profile;
    if (current == null) return;

    try {
      final updated = current.copyWith(notificationsEnabled: enabled);
      final result = await _updateProfile(updated);
      state = state.copyWith(profile: result);
    } catch (_) {}
  }

  Future<void> upgradeToPremium() async {
    final current = state.profile;
    if (current == null) return;

    try {
      final updated = current.copyWith(subscriptionStatus: 'premium');
      final result = await _updateProfile(updated);
      state = state.copyWith(
        profile: result,
        successMessage: 'Welcome to Movix VIP Premium!',
      );
    } catch (_) {}
  }
}

// ---------------- Providers ----------------

final profileRemoteDataSourceProvider =
    Provider<ProfileRemoteDataSource>((ref) {
  return ProfileRemoteDataSourceImpl(ref.watch(supabaseClientProvider));
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(ref.watch(profileRemoteDataSourceProvider));
});

final getProfileUseCaseProvider = Provider<GetProfileUseCase>((ref) {
  return GetProfileUseCase(ref.watch(profileRepositoryProvider));
});

final updateProfileUseCaseProvider = Provider<UpdateProfileUseCase>((ref) {
  return UpdateProfileUseCase(ref.watch(profileRepositoryProvider));
});

final profileProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier(
    ref.watch(getProfileUseCaseProvider),
    ref.watch(updateProfileUseCaseProvider),
  );
});


import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/supabase/supabase_config.dart';
import '../../../../core/supabase/supabase_service.dart';
import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
  Future<ProfileModel> updateProfile(ProfileModel profile);
  Future<String> uploadAvatar(String imagePath);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final SupabaseClient? _client;

  ProfileModel _fallbackProfile = ProfileModel(
    id: 'user_andrew_ainsley',
    fullName: 'Andrew Ainsley',
    email: 'andrew_ainsley@yourdomain.com',
    avatarUrl: AppAssets.avatarPlaceholder,
    subscriptionStatus: 'free',
    preferredLanguage: 'English (US)',
    notificationsEnabled: true,
    createdAt: DateTime.now().subtract(const Duration(days: 30)),
    updatedAt: DateTime.now(),
  );

  ProfileRemoteDataSourceImpl(this._client);

  @override
  Future<ProfileModel> getProfile() async {
    final client = _client;
    if (!SupabaseConfig.isConfigured || !SupabaseService.isInitialized || client == null) {
      return _fallbackProfile;
    }

    try {
      final user = client.auth.currentUser;
      if (user == null) return _fallbackProfile;

      final data = await client
          .from('profiles')
          .select()
          .eq('id', user.id)
          .maybeSingle();

      if (data == null) {
        // Create initial profile in Supabase
        final newProfile = _fallbackProfile.copyWith(
          id: user.id,
          email: user.email ?? _fallbackProfile.email,
        );
        final model = ProfileModel.fromEntity(newProfile);
        await client.from('profiles').insert(model.toJson());
        _fallbackProfile = model;
        return model;
      }

      final profile = ProfileModel.fromJson(data);
      _fallbackProfile = profile;
      return profile;
    } catch (_) {
      return _fallbackProfile;
    }
  }

  @override
  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    _fallbackProfile = profile;
    final client = _client;

    if (!SupabaseConfig.isConfigured || !SupabaseService.isInitialized || client == null) {
      return profile;
    }

    try {
      final user = client.auth.currentUser;
      final userId = user?.id ?? profile.id;
      final updatedData = profile.copyWith(id: userId, updatedAt: DateTime.now());
      final model = ProfileModel.fromEntity(updatedData);

      await client
          .from('profiles')
          .upsert(model.toJson());

      _fallbackProfile = model;
      return model;
    } catch (_) {
      return profile;
    }
  }

  @override
  Future<String> uploadAvatar(String imagePath) async {
    return AppAssets.resolveProfileAvatar(imagePath);
  }
}

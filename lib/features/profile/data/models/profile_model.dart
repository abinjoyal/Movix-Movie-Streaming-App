import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/user_profile.dart';

class ProfileModel extends UserProfile {
  const ProfileModel({
    required super.id,
    required super.fullName,
    required super.email,
    super.avatarUrl,
    super.subscriptionStatus,
    super.preferredLanguage,
    super.notificationsEnabled,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as String? ?? 'user_1',
      fullName: json['full_name'] as String? ?? 'Andrew Ainsley',
      email: json['email'] as String? ?? 'andrew_ainsley@yourdomain.com',
      avatarUrl: AppAssets.resolveProfileAvatar(json['avatar_url'] as String?),
      subscriptionStatus: json['subscription_status'] as String? ?? 'free',
      preferredLanguage: json['preferred_language'] as String? ?? 'English (US)',
      notificationsEnabled: json['notifications_enabled'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'avatar_url': avatarUrl,
      'subscription_status': subscriptionStatus,
      'preferred_language': preferredLanguage,
      'notifications_enabled': notificationsEnabled,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory ProfileModel.fromEntity(UserProfile entity) {
    return ProfileModel(
      id: entity.id,
      fullName: entity.fullName,
      email: entity.email,
      avatarUrl: entity.avatarUrl,
      subscriptionStatus: entity.subscriptionStatus,
      preferredLanguage: entity.preferredLanguage,
      notificationsEnabled: entity.notificationsEnabled,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}


/// Domain entity representing the user's profile and settings.
class UserProfile {
  final String id;
  final String fullName;
  final String email;
  final String? avatarUrl;
  final String subscriptionStatus; // 'free' or 'premium'
  final String preferredLanguage;
  final bool notificationsEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    this.avatarUrl,
    this.subscriptionStatus = 'free',
    this.preferredLanguage = 'English (US)',
    this.notificationsEnabled = true,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isPremium => subscriptionStatus.toLowerCase() == 'premium';

  UserProfile copyWith({
    String? id,
    String? fullName,
    String? email,
    String? avatarUrl,
    String? subscriptionStatus,
    String? preferredLanguage,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}


import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/user_profile.dart';

class ProfileAvatar extends StatelessWidget {
  final UserProfile profile;
  final VoidCallback? onEditTap;

  const ProfileAvatar({
    super.key,
    required this.profile,
    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final nameColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final emailColor =
        isDark ? const Color(0xFF9E9E9E) : const Color(0xFF757575);

    return Column(
      children: [
        // Avatar with Edit Badge
        GestureDetector(
          onTap: onEditTap,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? const Color(0xFF262630) : const Color(0xFFEEEEEE),
                  border: Border.all(
                    color: isDark ? const Color(0xFF333342) : Colors.white,
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    AppAssets.resolveProfileAvatar(profile.avatarUrl),
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.person_rounded,
                      size: 54,
                    ),
                  ),
                ),
              ),

              // Red Edit Pencil Badge
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: AppColors.primaryRed,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isDark ? AppColors.darkBackground : Colors.white,
                      width: 2,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.edit_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Full Name
        Text(
          profile.fullName,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.3,
            color: nameColor,
          ),
        ),
        const SizedBox(height: 4),

        // Email
        Text(
          profile.email,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: emailColor,
          ),
        ),
      ],
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../authentication/presentation/providers/auth_provider.dart';
import '../../../home/presentation/widgets/bottom_navigation_bar.dart';
import '../providers/profile_provider.dart';
import '../widgets/logout_bottom_sheet.dart';
import '../widgets/premium_card.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_item.dart';

/// Movix Profile Screen matching Figma Screen 49.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);
    final profile = profileState.profile;
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final isDarkModeActive = ref.watch(themeModeProvider) == ThemeMode.dark;

    return Scaffold(
      backgroundColor: bgColor,
      bottomNavigationBar: MovixBottomNavBar(
        currentIndex: 4, // Profile is active (index 4)
        onTap: (index) {
          if (index == 0) {
            context.go(RoutePaths.home);
          } else if (index == 1) {
            context.go(RoutePaths.explore);
          } else if (index == 2) {
            context.go(RoutePaths.watchlist);
          } else if (index == 3) {
            context.go(RoutePaths.download);
          }
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // 1. Profile Header
              const ProfileHeader(),
              const SizedBox(height: 8),

              // 2. User Avatar & Info
              if (profile != null)
                ProfileAvatar(
                  profile: profile,
                  onEditTap: () => context.push(RoutePaths.editProfile),
                ),
              const SizedBox(height: 12),

              // 3. Premium Membership Card
              PremiumCard(
                isPremium: profile?.isPremium ?? false,
                onTap: () => context.push(RoutePaths.subscription),
              ),
              const SizedBox(height: 8),

              // 4. Vertical Settings Menu List matching Figma Screen 49
              // 1) Edit Profile
              ProfileMenuItem(
                icon: Icons.person_outline_rounded,
                title: 'Edit Profile',
                onTap: () => context.push(RoutePaths.editProfile),
              ),

              // 2) Notification Feed (Figma 24)
              ProfileMenuItem(
                icon: Icons.notifications_none_rounded,
                title: 'Notification',
                onTap: () => context.push(RoutePaths.notifications),
              ),

              // 3) Download Settings (Screen 58)
              ProfileMenuItem(
                icon: Icons.file_download_outlined,
                title: 'Download',
                onTap: () => context.push(RoutePaths.downloadSettings),
              ),

              // 4) Security (Screen 59)
              ProfileMenuItem(
                icon: Icons.security_rounded,
                title: 'Security',
                onTap: () => context.push(RoutePaths.securitySettings),
              ),

              // 5) Language (Screen 60)
              ProfileMenuItem(
                icon: Icons.language_rounded,
                title: 'Language',
                trailingValue: profile?.preferredLanguage ?? 'English (US)',
                onTap: () => context.push(RoutePaths.languageSettings),
              ),

              // 6) Dark Mode (Live Toggle Switch)
              ProfileMenuItem(
                icon: Icons.visibility_outlined,
                title: 'Dark Mode',
                showSwitch: true,
                switchValue: isDarkModeActive,
                onSwitchChanged: (val) {
                  ref.read(themeModeProvider.notifier).toggleTheme();
                },
              ),

              // 7) Help Center (Screens 62-64)
              ProfileMenuItem(
                icon: Icons.help_outline_rounded,
                title: 'Help Center',
                onTap: () => context.push(RoutePaths.helpCenter),
              ),

              // 8) Privacy Policy (Screen 61)
              ProfileMenuItem(
                icon: Icons.lock_outline_rounded,
                title: 'Privacy Policy',
                onTap: () => context.push(RoutePaths.privacyPolicy),
              ),

              // 9) About Us
              ProfileMenuItem(
                icon: Icons.info_outline_rounded,
                title: 'About Us',
                onTap: () => context.push(RoutePaths.aboutUs),
              ),

              // 10) Logout (Screen 65 Bottom Sheet)
              ProfileMenuItem(
                icon: Icons.logout_rounded,
                title: 'Logout',
                isDestructive: true,
                showChevron: false,
                onTap: () {
                  LogoutBottomSheet.show(
                    context,
                    onConfirmLogout: () async {
                      await ref.read(authProvider.notifier).signOut();
                      if (context.mounted) {
                        context.go(RoutePaths.login);
                      }
                    },
                  );
                },
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}


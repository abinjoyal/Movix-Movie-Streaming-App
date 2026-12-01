import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movix/core/router/route_paths.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Security Settings Screen matching Figma Screen 59.
class SecuritySettingsScreen extends StatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  State<SecuritySettingsScreen> createState() => _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends State<SecuritySettingsScreen> {
  bool _rememberMe = true;
  bool _faceId = false;
  bool _biometricId = true;

  void _showInfo(String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.isDarkMode
            ? const Color(0xFF1E202B)
            : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(message),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryRed,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final sectionTitleColor = isDark
        ? const Color(0xFF9E9E9E)
        : const Color(0xFF757575);
    final buttonBg = isDark ? const Color(0xFF331418) : const Color(0xFFFEEAEB);
    final buttonTextColor = isDark
        ? const Color(0xFFFF5252)
        : AppColors.primaryRed;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Security',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section 1: Control
            Text(
              'Control',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: sectionTitleColor,
              ),
            ),
            const SizedBox(height: 8),

            _buildNavTile('Security Alerts', textColor, () {
              _showInfo(
                'Security Alerts',
                'No active security issues detected. Your account is protected.',
              );
            }),
            _buildNavTile('Manage Devices', textColor, () {
              _showInfo(
                'Manage Devices',
                'Current Device: Android Emulator (Active)\nLast login: Today at 4:20 PM',
              );
            }),
            _buildNavTile('Manage Permission', textColor, () {
              _showInfo(
                'Manage Permission',
                'Storage: Allowed\nNotifications: Allowed\nNetwork: Full Access',
              );
            }),

            const SizedBox(height: 24),

            // Section 2: Security
            Text(
              'Security',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: sectionTitleColor,
              ),
            ),
            const SizedBox(height: 8),

            _buildSwitchTile(
              'Remember me',
              _rememberMe,
              (val) => setState(() => _rememberMe = val),
              textColor,
            ),
            _buildSwitchTile(
              'Face ID',
              _faceId,
              (val) => setState(() => _faceId = val),
              textColor,
            ),
            _buildSwitchTile(
              'Biometric ID',
              _biometricId,
              (val) => setState(() => _biometricId = val),
              textColor,
            ),
            _buildNavTile('Google Authenticator', textColor, () {
              _showInfo(
                'Google Authenticator',
                'Scan QR code in Authenticator app to enable 2FA verification.',
              );
            }),

            const SizedBox(height: 36),

            // Action Button 1: Change PIN
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => context.showSnackBar(
                  'PIN reset instructions sent to your email.',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonBg,
                  foregroundColor: buttonTextColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: const Text(
                  'Change PIN',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Action Button 2: Change Password
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => context.push(RoutePaths.forgotPassword),
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonBg,
                  foregroundColor: buttonTextColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: const Text(
                  'Change Password',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildNavTile(String title, Color textColor, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
    Color textColor,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: AppColors.primaryRed,
              activeTrackColor: AppColors.primaryRed.withValues(alpha: 0.4),
            ),
          ),
        ],
      ),
    );
  }
}

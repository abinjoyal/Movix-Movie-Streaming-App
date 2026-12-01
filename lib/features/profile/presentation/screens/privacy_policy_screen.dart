import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Privacy Policy Screen matching Figma Screen 61.
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final bodyColor = isDark ? const Color(0xFFB0B0B0) : const Color(0xFF616161);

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
          'Privacy Policy',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: '1. Types of Data We Collect',
              body:
                  'We collect personal data such as your name, email address, profile avatar, and account authentication credentials when you register for Movix.\n\nWe also collect device diagnostics, network performance data, language preferences, and your offline movie download choices to personalize and maintain your cinematic streaming experience.',
              titleColor: textColor,
              bodyColor: bodyColor,
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: '2. Use of Your Personal Data',
              body:
                  'Movix uses your data to deliver fast streaming playback, manage offline movie caches, process VIP subscription tiers, and recommend relevant movies and television series based on your watchlist history.\n\nWe may send you essential account alerts, security verification notices, and optional notifications for new movie releases and app updates.',
              titleColor: textColor,
              bodyColor: bodyColor,
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: '3. Disclosure of Your Personal Data',
              body:
                  'We never sell your personal data. Your data is only shared with trusted cloud infrastructure providers such as Supabase for database storage and The Movie Database (TMDB) for catalog content delivery.\n\nAll data is transmitted via end-to-end TLS encryption and safeguarded by strict Row Level Security (RLS) standards.',
              titleColor: textColor,
              bodyColor: bodyColor,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String body,
    required Color titleColor,
    required Color bodyColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: titleColor,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          body,
          style: TextStyle(
            fontSize: 14,
            height: 1.6,
            color: bodyColor,
          ),
        ),
      ],
    );
  }
}


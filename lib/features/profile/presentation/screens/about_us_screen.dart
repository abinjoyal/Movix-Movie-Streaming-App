import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/context_extensions.dart';

/// About Us Screen for Movix.
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final subtitleColor = isDark ? const Color(0xFFB0B0B0) : const Color(0xFF616161);
    final cardBg = isDark ? const Color(0xFF1E202B) : const Color(0xFFF9F9FB);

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
          'About Movix',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 12),
            // Logo
            Image.asset(
              AppAssets.logo,
              width: 72,
              height: 72,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 16),

            // App Name & Version
            Text(
              'Movix Streaming',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Version 1.0.0 (Build 100)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: subtitleColor,
              ),
            ),
            const SizedBox(height: 24),

            // Description Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Movix is a next-generation movie streaming platform designed with a premium cinema aesthetic. Explore trending releases, top-rated global cinema, offline downloads, and tailored recommendations with seamless cross-device synchronization.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: textColor,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // TMDB Attribution
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.movie_filter_rounded,
                      color: AppColors.primaryRed, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Movie data and posters provided by The Movie Database (TMDB).',
                      style: TextStyle(
                        fontSize: 12,
                        color: subtitleColor,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Footer
            Text(
              '© 2026 Movix Inc. All rights reserved.',
              style: TextStyle(fontSize: 12, color: subtitleColor),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}


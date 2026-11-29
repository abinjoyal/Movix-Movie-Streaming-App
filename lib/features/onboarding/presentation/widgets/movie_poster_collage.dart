import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/constants/app_assets.dart';

/// Upper movie poster collage with tilted, overlapping posters and a bottom dark gradient overlay.
class MoviePosterCollage extends StatelessWidget {
  final Alignment alignment;

  const MoviePosterCollage({
    super.key,
    this.alignment = Alignment.topCenter,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        // Tilted, overlapping poster collage image
        SizedBox(
          height: screenHeight * 0.62,
          width: double.infinity,
          child: Image.asset(
            AppAssets.onboarding1,
            fit: BoxFit.cover,
            alignment: alignment,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.darkSurface,
              child: const Icon(
                Icons.movie_creation_outlined,
                size: 64,
                color: AppColors.darkTextMuted,
              ),
            ),
          ),
        ),

        // Subtle dark gradient overlay at the bottom for text readability
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.4, 0.75, 1.0],
                colors: [
                  Colors.transparent,
                  AppColors.darkBackground.withValues(alpha: 0.3),
                  AppColors.darkBackground.withValues(alpha: 0.85),
                  AppColors.darkBackground,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

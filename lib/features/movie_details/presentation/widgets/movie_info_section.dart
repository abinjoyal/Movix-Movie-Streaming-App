import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../domain/entities/movie_details.dart';

class MovieInfoSection extends StatelessWidget {
  final MovieDetails movie;
  final bool isInWatchlist;
  final VoidCallback onToggleWatchlist;
  final VoidCallback onShare;
  final VoidCallback? onRatingTap;

  const MovieInfoSection({
    super.key,
    required this.movie,
    required this.isInWatchlist,
    required this.onToggleWatchlist,
    required this.onShare,
    this.onRatingTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title + Watchlist + Share icons
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                movie.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                  color: textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip:
                  isInWatchlist ? 'Remove from My List' : 'Add to My List',
              visualDensity: VisualDensity.compact,
              onPressed: onToggleWatchlist,
              icon: Icon(
                isInWatchlist
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: isInWatchlist ? AppColors.primaryRed : textPrimary,
                size: 24,
              ),
            ),
            IconButton(
              tooltip: 'Share',
              visualDensity: VisualDensity.compact,
              onPressed: onShare,
              icon: Icon(
                Icons.send_outlined,
                color: textPrimary,
                size: 22,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Metadata row: star + rating + chevron + year + outlined chips
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            InkWell(
              onTap: onRatingTap,
              borderRadius: BorderRadius.circular(8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: AppColors.primaryRed,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    movie.formattedRating,
                    style: const TextStyle(
                      color: AppColors.primaryRed,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.primaryRed,
                    size: 18,
                  ),
                ],
              ),
            ),
            if (movie.releaseYear.isNotEmpty)
              Text(
                movie.releaseYear,
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            _MetadataTag(label: movie.certification),
            _MetadataTag(label: movie.primaryCountry),
            if (movie.hasSubtitles) const _MetadataTag(label: 'Subtitle'),
            if (movie.formattedRuntime.isNotEmpty)
              Text(
                movie.formattedRuntime,
                style: TextStyle(
                  color: textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _MetadataTag extends StatelessWidget {
  final String label;

  const _MetadataTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primaryRed, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primaryRed,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}


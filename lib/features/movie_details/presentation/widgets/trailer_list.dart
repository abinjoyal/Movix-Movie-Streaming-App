import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/app_cached_image.dart';
import '../../domain/entities/movie_details.dart';

class TrailerList extends StatelessWidget {
  final List<MovieTrailer> trailers;
  final String fallbackBackdropUrl;
  final ValueChanged<MovieTrailer>? onTrailerTap;

  const TrailerList({
    super.key,
    required this.trailers,
    required this.fallbackBackdropUrl,
    this.onTrailerTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    if (trailers.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.videocam_off_outlined, size: 42, color: textSecondary),
              const SizedBox(height: 12),
              Text(
                'No trailers available yet.',
                style: TextStyle(color: textSecondary, fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      itemCount: trailers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final trailer = trailers[index];
        final thumbUrl = trailer.thumbnailUrl.isNotEmpty
            ? trailer.thumbnailUrl
            : fallbackBackdropUrl;

        final typeBadgeLabel =
            trailer.official && !trailer.type.toLowerCase().contains('official')
                ? 'Official ${trailer.type}'
                : trailer.type;

        return InkWell(
          onTap: () {
            if (onTrailerTap != null) {
              onTrailerTap!(trailer);
            } else {
              showTrailerPreviewSheet(
                context,
                trailer,
                fallbackBackdropUrl: fallbackBackdropUrl,
              );
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 132,
                  height: 84,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AppCachedImage(
                        imageUrl: thumbUrl,
                        width: 132,
                        height: 84,
                        fit: BoxFit.cover,
                        errorIcon: Icons.play_circle_outline_rounded,
                        errorIconSize: 28,
                      ),
                      Container(
                        color: Colors.black.withValues(alpha: 0.25),
                      ),
                      Center(
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.9),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            color: AppColors.primaryRed,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trailer.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _buildSubtitle(trailer),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryRed.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        typeBadgeLabel,
                        style: const TextStyle(
                          color: AppColors.primaryRed,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _buildSubtitle(MovieTrailer trailer) {
    final parts = <String>[];
    if (trailer.durationLabel != null &&
        trailer.durationLabel!.trim().isNotEmpty) {
      parts.add(trailer.durationLabel!.trim());
    }
    if (trailer.site.isNotEmpty) {
      parts.add(trailer.site);
    }
    if (trailer.publishedAt != null && trailer.publishedAt!.length >= 10) {
      parts.add(trailer.publishedAt!.substring(0, 10));
    }
    return parts.isEmpty ? 'Trailer Video' : parts.join(' • ');
  }
}

/// Presents an in-app authorized trailer preview & link modal sheet.
Future<void> showTrailerPreviewSheet(
  BuildContext context,
  MovieTrailer trailer, {
  required String fallbackBackdropUrl,
}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final sheetBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;
  final textPrimary =
      isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
  final textSecondary =
      isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
  final thumbUrl = trailer.thumbnailUrl.isNotEmpty
      ? trailer.thumbnailUrl
      : fallbackBackdropUrl;
  final watchUrl = trailer.watchUrl;

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: sheetBg,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: textSecondary.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AppCachedImage(
                        imageUrl: thumbUrl,
                        fit: BoxFit.cover,
                        errorIcon: Icons.movie_outlined,
                      ),
                      Container(color: Colors.black.withValues(alpha: 0.30)),
                      const Center(
                        child: Icon(
                          Icons.play_circle_fill_rounded,
                          color: AppColors.primaryRed,
                          size: 56,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                trailer.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${trailer.type} • ${trailer.site}',
                style: TextStyle(fontSize: 12.5, color: textSecondary),
              ),
              if (watchUrl.isNotEmpty) ...[
                const SizedBox(height: 12),
                SelectableText(
                  watchUrl,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.primaryRed,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: watchUrl));
                      if (sheetContext.mounted) {
                        Navigator.of(sheetContext).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Trailer link copied to clipboard to open in your player.',
                            ),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryRed,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: const Text('Copy Trailer URL'),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );
}


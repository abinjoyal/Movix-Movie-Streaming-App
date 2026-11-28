import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/widgets/app_cached_image.dart';
import '../../../../core/widgets/app_loading_indicator.dart';
import '../../domain/entities/movie_details.dart';

class SimilarMoviesGrid extends StatelessWidget {
  final List<SimilarMovie> movies;
  final bool isLoadingMore;
  final bool hasMore;
  final VoidCallback onLoadMore;

  const SimilarMoviesGrid({
    super.key,
    required this.movies,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    if (movies.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.movie_filter_outlined, size: 42, color: textSecondary),
              const SizedBox(height: 12),
              Text(
                'No similar movies available right now.',
                style: TextStyle(color: textSecondary, fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 14,
              childAspectRatio: 0.61,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final movie = movies[index];
                return InkWell(
                  onTap: () => context.push(
                    movie.isTvMaze
                        ? RoutePaths.tvDetailsPath(movie.id)
                        : RoutePaths.movieDetailsPath(movie.id),
                  ),
                  borderRadius: BorderRadius.circular(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              AppCachedImage(
                                imageUrl: movie.fullPosterUrl,
                                fit: BoxFit.cover,
                                errorIcon: Icons.movie_creation_outlined,
                                errorIconSize: 34,
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryRed,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    movie.formattedRating,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        movie.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: textPrimary,
                        ),
                      ),
                    ],
                  ),
                );
              },
              childCount: movies.length,
            ),
          ),
        ),
        if (hasMore)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              child: isLoadingMore
                  ? const AppLoadingIndicator(size: 26)
                  : OutlinedButton(
                      onPressed: onLoadMore,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primaryRed),
                        foregroundColor: AppColors.primaryRed,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text('Load More Recommendations'),
                    ),
            ),
          ),
      ],
    );
  }
}


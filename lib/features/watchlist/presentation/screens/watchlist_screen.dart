import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/widgets/app_loading_indicator.dart';
import '../../../home/presentation/widgets/bottom_navigation_bar.dart';
import '../providers/watchlist_provider.dart';
import '../widgets/category_filter_tabs.dart';
import '../widgets/watchlist_empty_state.dart';
import '../widgets/watchlist_header.dart';
import '../widgets/watchlist_movie_grid.dart';

/// Movix My List / Watchlist Screen matching Figma Screens 45 & 46.
class WatchlistScreen extends ConsumerWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(watchlistProvider);
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      bottomNavigationBar: MovixBottomNavBar(
        currentIndex: 2, // My List is active
        onTap: (index) {
          if (index == 0) {
            context.go(RoutePaths.home);
          } else if (index == 1) {
            context.go(RoutePaths.explore);
          } else if (index == 3) {
            context.go(RoutePaths.download);
          } else if (index == 4) {
            context.go(RoutePaths.profile);
          }
        },
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. My List Header with Red "M" Logo & Search Icon
            WatchlistHeader(
              onSearchTap: () {
                context.push(RoutePaths.explore);
              },
            ),

            // 2. Horizontally Scrollable Category Filter Tabs
            CategoryFilterTabs(
              categories: WatchlistNotifier.categories,
              selectedCategory: state.selectedCategory,
              onSelect: (cat) {
                ref.read(watchlistProvider.notifier).selectCategory(cat);
              },
            ),
            const SizedBox(height: 12),

            // 3. Dynamic Body: Empty State (Screen 45) or Movie Grid (Screen 46)
            Expanded(
              child: state.isLoading
                  ? const Center(child: AppLoadingIndicator())
                  : state.isEmpty
                      // Figma Screen 45: Empty Watchlist
                      ? WatchlistEmptyState(
                          onExploreTap: () {
                            context.go(RoutePaths.explore);
                          },
                        )
                      // Figma Screen 46: 2-Column Movie Grid
                      : RefreshIndicator(
                          color: AppColors.primaryRed,
                          backgroundColor:
                              isDark ? AppColors.darkSurface : Colors.white,
                          onRefresh: () =>
                              ref.read(watchlistProvider.notifier).loadWatchlist(),
                          child: WatchlistMovieGrid(
                            items: state.items,
                            onItemTap: (item) {
                              context.push(
                                RoutePaths.movieDetailsPath(item.tmdbId),
                              );
                            },
                            onRemove: (item) {
                              ref
                                  .read(watchlistProvider.notifier)
                                  .removeItem(item.id);
                              context.showSnackBar(
                                'Removed ${item.title} from My List',
                              );
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}


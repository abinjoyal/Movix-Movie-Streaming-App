import 'package:flutter/material.dart';
import '../../domain/entities/watchlist_item.dart';
import 'watchlist_movie_card.dart';

/// 2-column responsive grid displaying saved watchlist movies.
class WatchlistMovieGrid extends StatelessWidget {
  final List<WatchlistItem> items;
  final void Function(WatchlistItem item)? onItemTap;
  final void Function(WatchlistItem item)? onRemove;

  const WatchlistMovieGrid({
    super.key,
    required this.items,
    this.onItemTap,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 16,
        childAspectRatio: 0.68,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return WatchlistMovieCard(
          item: item,
          onTap: () => onItemTap?.call(item),
          onRemove: onRemove != null ? () => onRemove!(item) : null,
        );
      },
    );
  }
}


import '../entities/watchlist_item.dart';

abstract class WatchlistRepository {
  /// Fetch all saved movies/shows for the current user.
  Future<List<WatchlistItem>> getWatchlist({String? category});

  /// Add a movie/show to the watchlist.
  Future<WatchlistItem> addToWatchlist(WatchlistItem item);

  /// Remove a movie/show from the watchlist.
  Future<void> removeFromWatchlist(String itemId);

  /// Check if a movie is already in the watchlist.
  Future<bool> isInWatchlist(int tmdbId);
}


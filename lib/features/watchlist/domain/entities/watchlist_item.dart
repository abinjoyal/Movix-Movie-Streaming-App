/// Domain entity representing a movie or show in the user's Watchlist / My List.
class WatchlistItem {
  final String id;
  final String userId;
  final int tmdbId;
  final String title;
  final String posterPath;
  final double voteAverage;
  final String contentType; // 'Movie', 'TV Series', 'Anime', 'Drama'
  final DateTime createdAt;

  const WatchlistItem({
    required this.id,
    required this.userId,
    required this.tmdbId,
    required this.title,
    required this.posterPath,
    required this.voteAverage,
    required this.contentType,
    required this.createdAt,
  });

  String get fullPosterUrl {
    if (posterPath.trim().isEmpty) return '';
    if (posterPath.startsWith('http')) return posterPath;
    final path = posterPath.startsWith('/') ? posterPath : '/$posterPath';
    return 'https://image.tmdb.org/t/p/w500$path';
  }

  String get formattedRating => voteAverage.toStringAsFixed(1);
}


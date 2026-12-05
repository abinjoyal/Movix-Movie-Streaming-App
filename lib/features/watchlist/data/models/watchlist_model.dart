import '../../domain/entities/watchlist_item.dart';

/// Data model for WatchlistItem with Supabase / JSON serialization.
class WatchlistModel extends WatchlistItem {
  const WatchlistModel({
    required super.id,
    required super.userId,
    required super.tmdbId,
    required super.title,
    required super.posterPath,
    required super.voteAverage,
    required super.contentType,
    required super.createdAt,
  });

  factory WatchlistModel.fromJson(Map<String, dynamic> json) {
    return WatchlistModel(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      tmdbId: (json['tmdb_id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? 'Untitled',
      posterPath: json['poster_path'] as String? ?? '',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      contentType: json['content_type'] as String? ?? 'Movie',
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'tmdb_id': tmdbId,
      'title': title,
      'poster_path': posterPath,
      'vote_average': voteAverage,
      'content_type': contentType,
      'created_at': createdAt.toIso8601String(),
    };
  }
}


import 'package:movix/core/supabase/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/utils/logger.dart';
import '../models/watchlist_model.dart';

abstract class WatchlistRemoteDataSource {
  Future<List<WatchlistModel>> getWatchlist({String? category});
  Future<WatchlistModel> addToWatchlist(WatchlistModel item);
  Future<void> removeFromWatchlist(String itemId);
  Future<bool> isInWatchlist(int tmdbId);
}

class WatchlistRemoteDataSourceImpl implements WatchlistRemoteDataSource {
  bool get _isSupabaseConfigured =>
      SupabaseConfig.url.isNotEmpty &&
      SupabaseConfig.url != 'https://your-project.supabase.co';

  SupabaseClient? get _client {
    if (!_isSupabaseConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  // In-memory fallback list initialized with the exact Figma Screen 46 movies!
  static final List<WatchlistModel> _fallbackWatchlist = [
    // WatchlistModel(
    //   id: 'w1',
    //   userId: 'default_user',
    //   tmdbId: 438148,
    //   title: 'Minions: The Rise of Gru',
    //   posterPath: '/wKiOkZTN9larnCsYLstIQWZsNqw.jpg',
    //   voteAverage: 9.8,
    //   contentType: 'Movie',
    //   createdAt: DateTime.now().subtract(const Duration(days: 1)),
    // ),
    WatchlistModel(
      id: 'w2',
      userId: 'default_user',
      tmdbId: 616037,
      title: 'Thor: Love and Thunder',
      posterPath: '/pIkRyD18kl4FhoCNQuWxWu5cBLM.jpg',
      voteAverage: 9.7,
      contentType: 'Movie',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    WatchlistModel(
      id: 'w3',
      userId: 'default_user',
      tmdbId: 436270,
      title: 'Black Adam',
      posterPath: '/pFlaoHTZeyNkG83vxsAJiGzfSsa.jpg',
      voteAverage: 9.6,
      contentType: 'Movie',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    WatchlistModel(
      id: 'w4',
      userId: 'default_user',
      tmdbId: 76600,
      title: 'Avatar: The Way of Water',
      posterPath: '/t6HIqrRAclMCA60NsSmeqe9RmNV.jpg',
      voteAverage: 9.5,
      contentType: 'Movie',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    WatchlistModel(
      id: 'w5',
      userId: 'default_user',
      tmdbId: 99966,
      title: 'All of Us Are Dead',
      posterPath: '/pTEFqAjLd5YTsMD6NSUxV6Dq7A6.jpg',
      voteAverage: 9.5,
      contentType: 'Drama',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    WatchlistModel(
      id: 'w6',
      userId: 'default_user',
      tmdbId: 1429,
      title: 'Attack on Titan',
      posterPath: '/rqbCbjB19amtOtFQbb3K2lgm2zv.jpg',
      voteAverage: 9.6,
      contentType: 'Anime',
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
  ];

  @override
  Future<List<WatchlistModel>> getWatchlist({String? category}) async {
    final client = _client;
    final userId = client?.auth.currentUser?.id;

    if (client != null && userId != null) {
      try {
        var query = client.from('watchlist').select().eq('user_id', userId);
        if (category != null && category != 'All Categories') {
          query = query.eq('content_type', category);
        }
        final response = await query.order('created_at', ascending: false);
        return (response as List<dynamic>)
            .map(
              (json) => WatchlistModel.fromJson(json as Map<String, dynamic>),
            )
            .toList();
      } catch (e) {
        AppLogger.w('Failed to fetch watchlist from Supabase: $e');
      }
    }

    // Fallback filter
    if (category == null || category == 'All Categories') {
      return List.from(_fallbackWatchlist);
    }
    return _fallbackWatchlist
        .where((item) => item.contentType == category)
        .toList();
  }

  @override
  Future<WatchlistModel> addToWatchlist(WatchlistModel item) async {
    final client = _client;
    final userId = client?.auth.currentUser?.id ?? 'default_user';

    final toInsert = item.toJson()..['user_id'] = userId;

    if (client != null && client.auth.currentUser != null) {
      try {
        final response = await client
            .from('watchlist')
            .upsert(toInsert, onConflict: 'user_id,tmdb_id,content_type')
            .select()
            .single();
        return WatchlistModel.fromJson(response);
      } catch (e) {
        AppLogger.w('Failed to insert into Supabase watchlist: $e');
      }
    }

    // In-memory insertion
    _fallbackWatchlist.removeWhere((i) => i.tmdbId == item.tmdbId);
    _fallbackWatchlist.insert(0, item);
    return item;
  }

  @override
  Future<void> removeFromWatchlist(String itemId) async {
    final client = _client;

    if (client != null && client.auth.currentUser != null) {
      try {
        await client.from('watchlist').delete().eq('id', itemId);
        return;
      } catch (e) {
        AppLogger.w('Failed to delete from Supabase watchlist: $e');
      }
    }

    _fallbackWatchlist.removeWhere((item) => item.id == itemId);
  }

  @override
  Future<bool> isInWatchlist(int tmdbId) async {
    final client = _client;
    final userId = client?.auth.currentUser?.id;

    if (client != null && userId != null) {
      try {
        final response = await client
            .from('watchlist')
            .select('id')
            .eq('user_id', userId)
            .eq('tmdb_id', tmdbId)
            .maybeSingle();
        return response != null;
      } catch (e) {
        AppLogger.w('Failed to check watchlist status in Supabase: $e');
      }
    }

    return _fallbackWatchlist.any((item) => item.tmdbId == tmdbId);
  }
}

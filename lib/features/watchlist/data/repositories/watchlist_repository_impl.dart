import '../../domain/entities/watchlist_item.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../datasources/watchlist_remote_datasource.dart';
import '../models/watchlist_model.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistRemoteDataSource _remoteDataSource;

  WatchlistRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<WatchlistItem>> getWatchlist({String? category}) async {
    return await _remoteDataSource.getWatchlist(category: category);
  }

  @override
  Future<WatchlistItem> addToWatchlist(WatchlistItem item) async {
    final model = WatchlistModel(
      id: item.id.isNotEmpty ? item.id : DateTime.now().millisecondsSinceEpoch.toString(),
      userId: item.userId,
      tmdbId: item.tmdbId,
      title: item.title,
      posterPath: item.posterPath,
      voteAverage: item.voteAverage,
      contentType: item.contentType,
      createdAt: item.createdAt,
    );
    return await _remoteDataSource.addToWatchlist(model);
  }

  @override
  Future<void> removeFromWatchlist(String itemId) async {
    await _remoteDataSource.removeFromWatchlist(itemId);
  }

  @override
  Future<bool> isInWatchlist(int tmdbId) async {
    return await _remoteDataSource.isInWatchlist(tmdbId);
  }
}


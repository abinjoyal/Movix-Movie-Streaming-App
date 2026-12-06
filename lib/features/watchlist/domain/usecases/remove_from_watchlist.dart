import '../repositories/watchlist_repository.dart';

class RemoveFromWatchlistUseCase {
  final WatchlistRepository _repository;

  RemoveFromWatchlistUseCase(this._repository);

  Future<void> call(String itemId) async {
    await _repository.removeFromWatchlist(itemId);
  }
}


import '../entities/watchlist_item.dart';
import '../repositories/watchlist_repository.dart';

class AddToWatchlistUseCase {
  final WatchlistRepository _repository;

  AddToWatchlistUseCase(this._repository);

  Future<WatchlistItem> call(WatchlistItem item) async {
    return await _repository.addToWatchlist(item);
  }
}


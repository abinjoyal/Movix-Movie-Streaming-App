import '../entities/watchlist_item.dart';
import '../repositories/watchlist_repository.dart';

class GetWatchlistUseCase {
  final WatchlistRepository _repository;

  GetWatchlistUseCase(this._repository);

  Future<List<WatchlistItem>> call({String? category}) async {
    return await _repository.getWatchlist(category: category);
  }
}


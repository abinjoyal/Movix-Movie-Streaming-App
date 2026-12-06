import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/watchlist_remote_datasource.dart';
import '../../data/repositories/watchlist_repository_impl.dart';
import '../../domain/entities/watchlist_item.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../../domain/usecases/add_to_watchlist.dart';
import '../../domain/usecases/get_watchlist.dart';
import '../../domain/usecases/remove_from_watchlist.dart';

// --- Dependency Providers ---

final watchlistRemoteDataSourceProvider =
    Provider<WatchlistRemoteDataSource>((ref) {
  return WatchlistRemoteDataSourceImpl();
});

final watchlistRepositoryProvider = Provider<WatchlistRepository>((ref) {
  return WatchlistRepositoryImpl(ref.watch(watchlistRemoteDataSourceProvider));
});

final getWatchlistUseCaseProvider = Provider<GetWatchlistUseCase>((ref) {
  return GetWatchlistUseCase(ref.watch(watchlistRepositoryProvider));
});

final addToWatchlistUseCaseProvider = Provider<AddToWatchlistUseCase>((ref) {
  return AddToWatchlistUseCase(ref.watch(watchlistRepositoryProvider));
});

final removeFromWatchlistUseCaseProvider =
    Provider<RemoveFromWatchlistUseCase>((ref) {
  return RemoveFromWatchlistUseCase(ref.watch(watchlistRepositoryProvider));
});

// --- Watchlist State & Notifier ---

class WatchlistState {
  final bool isLoading;
  final String selectedCategory;
  final List<WatchlistItem> items;
  final String? errorMessage;

  const WatchlistState({
    this.isLoading = false,
    this.selectedCategory = 'All Categories',
    this.items = const [],
    this.errorMessage,
  });

  bool get isEmpty => !isLoading && items.isEmpty;

  WatchlistState copyWith({
    bool? isLoading,
    String? selectedCategory,
    List<WatchlistItem>? items,
    String? errorMessage,
  }) {
    return WatchlistState(
      isLoading: isLoading ?? this.isLoading,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }
}

class WatchlistNotifier extends StateNotifier<WatchlistState> {
  final GetWatchlistUseCase _getWatchlist;
  final AddToWatchlistUseCase _addToWatchlist;
  final RemoveFromWatchlistUseCase _removeFromWatchlist;

  static const List<String> categories = [
    'All Categories',
    'Movie',
    'TV Series',
    'Anime',
    'Drama',
  ];

  WatchlistNotifier(
    this._getWatchlist,
    this._addToWatchlist,
    this._removeFromWatchlist,
  ) : super(const WatchlistState()) {
    loadWatchlist();
  }

  Future<void> loadWatchlist() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final items = await _getWatchlist(
        category: state.selectedCategory == 'All Categories'
            ? null
            : state.selectedCategory,
      );
      state = state.copyWith(isLoading: false, items: items);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load My List',
      );
    }
  }

  Future<void> selectCategory(String category) async {
    if (state.selectedCategory == category) return;
    state = state.copyWith(selectedCategory: category, isLoading: true);
    try {
      final items = await _getWatchlist(
        category: category == 'All Categories' ? null : category,
      );
      state = state.copyWith(isLoading: false, items: items);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> addItem(WatchlistItem item) async {
    try {
      await _addToWatchlist(item);
      await loadWatchlist();
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to add movie');
    }
  }

  Future<void> removeItem(String id) async {
    try {
      await _removeFromWatchlist(id);
      final updated = state.items.where((item) => item.id != id).toList();
      state = state.copyWith(items: updated);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to remove movie');
    }
  }
}

final watchlistProvider =
    StateNotifierProvider<WatchlistNotifier, WatchlistState>((ref) {
  return WatchlistNotifier(
    ref.watch(getWatchlistUseCaseProvider),
    ref.watch(addToWatchlistUseCaseProvider),
    ref.watch(removeFromWatchlistUseCaseProvider),
  );
});


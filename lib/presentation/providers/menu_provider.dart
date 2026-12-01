import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uts_pemmob2_falix/data/datasources/menu_local_datasource.dart';
import 'package:uts_pemmob2_falix/data/repositories/menu_repository_impl.dart';
import 'package:uts_pemmob2_falix/domain/repositories/menu_repository.dart';
import 'package:uts_pemmob2_falix/domain/usecases/get_menu_items_usecase.dart';
import 'package:uts_pemmob2_falix/presentation/providers/menu_state.dart';

/// Dependency Injection Providers (Clean Architecture + Riverpod - Chapter 6).
final menuLocalDataSourceProvider = Provider<MenuLocalDataSource>((ref) {
  return const MenuLocalDataSource();
});

final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  final dataSource = ref.watch(menuLocalDataSourceProvider);
  return MenuRepositoryImpl(dataSource);
});

final getMenuItemsUseCaseProvider = Provider<GetMenuItemsUseCase>((ref) {
  final repository = ref.watch(menuRepositoryProvider);
  return GetMenuItemsUseCase(repository);
});

/// Notifier utama pengelola state pencarian, filter kategori, dan favorit.
class MenuNotifier extends Notifier<MenuState> {
  @override
  MenuState build() {
    final useCase = ref.watch(getMenuItemsUseCaseProvider);
    return MenuState(
      allItems: useCase.execute(),
      categories: useCase.getCategories(),
    );
  }

  void setCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void toggleShowFavoritesOnly() {
    state = state.copyWith(showFavoritesOnly: !state.showFavoritesOnly);
  }

  bool toggleFavoriteItem(String itemId) {
    bool nowFavorite = false;
    final updatedItems = state.allItems.map((item) {
      if (item.id == itemId) {
        nowFavorite = !item.isFavorite;
        return item.copyWith(isFavorite: nowFavorite);
      }
      return item;
    }).toList();

    state = state.copyWith(allItems: updatedItems);
    return nowFavorite;
  }

  void resetFilters() {
    state = state.copyWith(
      selectedCategory: 'All Menu',
      searchQuery: '',
      showFavoritesOnly: false,
    );
  }
}

final menuProvider = NotifierProvider<MenuNotifier, MenuState>(
  MenuNotifier.new,
);

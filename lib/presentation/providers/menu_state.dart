import 'package:uts_pemmob2_falix/domain/entities/menu_item_entity.dart';

/// Immutable State untuk halaman utama Single Screen.
class MenuState {
  final List<MenuItemEntity> allItems;
  final List<String> categories;
  final String selectedCategory;
  final String searchQuery;
  final bool showFavoritesOnly;

  const MenuState({
    required this.allItems,
    required this.categories,
    this.selectedCategory = 'All Menu',
    this.searchQuery = '',
    this.showFavoritesOnly = false,
  });

  /// Menghitung daftar item hasil filter kategori, pencarian teks, dan status favorit.
  List<MenuItemEntity> get filteredItems {
    final query = searchQuery.trim().toLowerCase();

    return allItems.where((item) {
      final matchesCategory =
          selectedCategory == 'All Menu' || item.category == selectedCategory;

      final matchesQuery = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.subtitle.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);

      final matchesFavorite = !showFavoritesOnly || item.isFavorite;

      return matchesCategory && matchesQuery && matchesFavorite;
    }).toList();
  }

  /// Jumlah item yang ditandai sebagai favorit.
  int get favoriteCount => allItems.where((item) => item.isFavorite).length;

  MenuState copyWith({
    List<MenuItemEntity>? allItems,
    List<String>? categories,
    String? selectedCategory,
    String? searchQuery,
    bool? showFavoritesOnly,
  }) {
    return MenuState(
      allItems: allItems ?? this.allItems,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
      showFavoritesOnly: showFavoritesOnly ?? this.showFavoritesOnly,
    );
  }
}

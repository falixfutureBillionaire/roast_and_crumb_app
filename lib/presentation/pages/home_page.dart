import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uts_pemmob2_falix/core/theme/app_colors.dart';
import 'package:uts_pemmob2_falix/presentation/providers/menu_provider.dart';
import 'package:uts_pemmob2_falix/presentation/widgets/category_filter_bar.dart';
import 'package:uts_pemmob2_falix/presentation/widgets/menu_detail_sheet.dart';
import 'package:uts_pemmob2_falix/presentation/widgets/menu_item_card.dart';
import 'package:uts_pemmob2_falix/presentation/widgets/promo_banner_card.dart';

/// Halaman utama Single Screen (tanpa navigasi antarhalaman - Ketentuan UTS No. 1).
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleToggleFavorite(String itemId, String itemName) {
    final isNowFavorite = ref
        .read(menuProvider.notifier)
        .toggleFavoriteItem(itemId);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(milliseconds: 1400),
          content: Text(
            isNowFavorite
                ? '$itemName ditambahkan ke Favorit'
                : '$itemName dihapus dari Favorit',
          ),
        ),
      );
  }

  void _openItemDetailSheet(String itemId) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MenuDetailSheet(itemId: itemId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuState = ref.watch(menuProvider);
    final items = menuState.filteredItems;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Bagian Header Espresso + Banner Promo ditumpuk menggunakan Stack
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                    20,
                    MediaQuery.paddingOf(context).top + 16,
                    20,
                    112,
                  ),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.espressoDark,
                        AppColors.roastBrown,
                      ],
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Baris Lokasi & Tombol Filter Favorit
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Roast & Crumb Roastery',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.70),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_rounded,
                                      color: AppColors.caramelAccent,
                                      size: 17,
                                    ),
                                    SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        'Jl. Soekarno-Hatta, Bandung',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Tombol filter Favorites Only dengan Stack counter badge
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Material(
                                color: menuState.showFavoritesOnly
                                    ? AppColors.caramelAccent
                                    : Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(14),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: () {
                                    ref
                                        .read(menuProvider.notifier)
                                        .toggleShowFavoritesOnly();
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Icon(
                                      menuState.showFavoritesOnly
                                          ? Icons.favorite_rounded
                                          : Icons.favorite_border_rounded,
                                      color: Colors.white,
                                      size: 22,
                                    ),
                                  ),
                                ),
                              ),
                              if (menuState.favoriteCount > 0)
                                Positioned(
                                  top: -5,
                                  right: -5,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.favoriteRed,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppColors.espressoDark,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Text(
                                      '${menuState.favoriteCount}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      // Search Bar interaktif menggunakan Row + Expanded + TextField
                      Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.16),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.search_rounded,
                              color: AppColors.caramelLight,
                              size: 22,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                onChanged: (value) {
                                  ref
                                      .read(menuProvider.notifier)
                                      .setSearchQuery(value);
                                },
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                cursorColor: AppColors.caramelAccent,
                                decoration: InputDecoration(
                                  hintText: 'Cari kopi, matcha, croissant...',
                                  hintStyle: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.55),
                                    fontSize: 13.5,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                            ),
                            if (menuState.searchQuery.isNotEmpty)
                              GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  ref
                                      .read(menuProvider.notifier)
                                      .setSearchQuery('');
                                },
                                child: Icon(
                                  Icons.close_rounded,
                                  color: Colors.white.withValues(alpha: 0.75),
                                  size: 20,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Banner Promo menjorok di atas perbatasan header menggunakan Positioned
                const Positioned(
                  left: 20,
                  right: 20,
                  bottom: -76,
                  child: PromoBannerCard(),
                ),
              ],
            ),
            const SizedBox(height: 94),

            // Deretan Filter Kategori (ListView horizontal)
            CategoryFilterBar(
              categories: menuState.categories,
              selectedCategory: menuState.selectedCategory,
              onCategorySelected: (category) {
                ref.read(menuProvider.notifier).setCategory(category);
              },
            ),
            const SizedBox(height: 18),

            // Judul Bagian Katalog & Info Jumlah Menu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      menuState.showFavoritesOnly
                          ? 'Menu Favorit Kamu'
                          : menuState.selectedCategory == 'All Menu'
                              ? 'Signature & Artisan Menu'
                              : menuState.selectedCategory,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${items.length} item',
                      style: const TextStyle(
                        color: AppColors.roastBrown,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Daftar Produk menggunakan GridView.builder 2 kolom (atau Empty State)
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
                child: Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.coffee_maker_outlined,
                        size: 46,
                        color: AppColors.caramelAccent,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Menu tidak ditemukan',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Coba gunakan kata kunci lain atau tampilkan semua kategori menu.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.tonalIcon(
                        onPressed: () {
                          _searchController.clear();
                          ref.read(menuProvider.notifier).resetFilters();
                        },
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Reset Semua Filter'),
                      ),
                    ],
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.66,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return MenuItemCard(
                      item: item,
                      onToggleFavorite: () =>
                          _handleToggleFavorite(item.id, item.name),
                      onTapCard: () => _openItemDetailSheet(item.id),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

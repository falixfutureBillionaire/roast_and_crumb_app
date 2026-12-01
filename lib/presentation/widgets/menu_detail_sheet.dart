import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uts_pemmob2_falix/core/extensions/currency_extension.dart';
import 'package:uts_pemmob2_falix/core/theme/app_colors.dart';
import 'package:uts_pemmob2_falix/domain/entities/menu_item_entity.dart';
import 'package:uts_pemmob2_falix/presentation/providers/menu_provider.dart';

/// Modal BottomSheet interaktif pada halaman yang sama (Single Screen - Chapter 7).
class MenuDetailSheet extends ConsumerStatefulWidget {
  final String itemId;

  const MenuDetailSheet({super.key, required this.itemId});

  @override
  ConsumerState<MenuDetailSheet> createState() => _MenuDetailSheetState();
}

class _MenuDetailSheetState extends ConsumerState<MenuDetailSheet> {
  int _selectedSizeIndex = 0;

  static const List<(String, int)> _servingOptions = [
    ('Regular', 0),
    ('Large (+Rp 5rb)', 5000),
  ];

  @override
  Widget build(BuildContext context) {
    final menuState = ref.watch(menuProvider);
    final MenuItemEntity item = menuState.allItems.firstWhere(
      (element) => element.id == widget.itemId,
    );
    final totalPrice = item.price + _servingOptions[_selectedSizeIndex].$2;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: Image.asset(
                    item.imageAsset,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.espressoDark.withValues(alpha: 0.80),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item.category,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        ref
                            .read(menuProvider.notifier)
                            .toggleFavoriteItem(item.id);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          item.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: item.isFavorite
                              ? AppColors.favoriteRed
                              : AppColors.textSecondary,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: AppColors.starGold,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${item.rating} (${item.reviewCount})',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.description,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.local_fire_department_rounded,
                size: 16,
                color: AppColors.caramelAccent,
              ),
              const SizedBox(width: 4),
              Text(
                '${item.calories} kcal • Freshly Prepared',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Pilih Ukuran Sajian',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(_servingOptions.length, (index) {
              final selected = _selectedSizeIndex == index;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: index == 0 ? 10 : 0),
                  child: ChoiceChip(
                    showCheckmark: false,
                    label: SizedBox(
                      width: double.infinity,
                      child: Text(
                        _servingOptions[index].$1,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    selected: selected,
                    onSelected: (_) {
                      setState(() => _selectedSizeIndex = index);
                    },
                    selectedColor: AppColors.espressoDark,
                    backgroundColor: AppColors.surface,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: selected
                            ? AppColors.espressoDark
                            : AppColors.border,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.caramelAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        '${item.name} (${_servingOptions[_selectedSizeIndex].$1}) ditambahkan • ${totalPrice.toRupiah()}',
                      ),
                    ),
                  );
              },
              icon: const Icon(Icons.shopping_bag_outlined, size: 19),
              label: Text(
                'Tambah Pesanan • ${totalPrice.toRupiah()}',
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

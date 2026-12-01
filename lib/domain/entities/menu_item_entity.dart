/// Entity utama pada Domain Layer (Clean Architecture - Chapter 6).
/// Merepresentasikan item menu kopi & artisan bakery secara independen dari UI.
class MenuItemEntity {
  final String id;
  final String name;
  final String subtitle;
  final String category;
  final String description;
  final int price;
  final double rating;
  final int reviewCount;
  final int calories;
  final String imageAsset;
  final String? badgeLabel;
  final bool isFavorite;

  const MenuItemEntity({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.calories,
    required this.imageAsset,
    this.badgeLabel,
    this.isFavorite = false,
  });

  MenuItemEntity copyWith({
    String? id,
    String? name,
    String? subtitle,
    String? category,
    String? description,
    int? price,
    double? rating,
    int? reviewCount,
    int? calories,
    String? imageAsset,
    String? badgeLabel,
    bool? isFavorite,
  }) {
    return MenuItemEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      category: category ?? this.category,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      calories: calories ?? this.calories,
      imageAsset: imageAsset ?? this.imageAsset,
      badgeLabel: badgeLabel ?? this.badgeLabel,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

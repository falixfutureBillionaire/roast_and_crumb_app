import 'package:uts_pemmob2_falix/domain/entities/menu_item_entity.dart';

/// Model pada Data Layer yang mewarisi MenuItemEntity (OOP Inheritance - Chapter 2).
class MenuItemModel extends MenuItemEntity {
  const MenuItemModel({
    required super.id,
    required super.name,
    required super.subtitle,
    required super.category,
    required super.description,
    required super.price,
    required super.rating,
    required super.reviewCount,
    required super.calories,
    required super.imageAsset,
    super.badgeLabel,
    super.isFavorite,
  });

  factory MenuItemModel.fromMap(Map<String, dynamic> map) {
    return MenuItemModel(
      id: map['id'] as String,
      name: map['name'] as String,
      subtitle: map['subtitle'] as String,
      category: map['category'] as String,
      description: map['description'] as String,
      price: map['price'] as int,
      rating: (map['rating'] as num).toDouble(),
      reviewCount: map['reviewCount'] as int,
      calories: map['calories'] as int,
      imageAsset: map['imageAsset'] as String,
      badgeLabel: map['badgeLabel'] as String?,
      isFavorite: map['isFavorite'] as bool? ?? false,
    );
  }
}

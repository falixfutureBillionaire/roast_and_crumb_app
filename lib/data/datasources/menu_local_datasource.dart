import 'package:uts_pemmob2_falix/data/models/menu_item_model.dart';

/// Local Data Source berisi data dummy menu Coffee & Artisan Bakery.
class MenuLocalDataSource {
  const MenuLocalDataSource();

  List<String> fetchCategories() {
    return const [
      'All Menu',
      'Signature Coffee',
      'Cold Brew',
      'Non-Coffee',
      'Artisan Pastry',
    ];
  }

  List<MenuItemModel> fetchDummyMenu() {
    const rawItems = <Map<String, dynamic>>[
      {
        'id': 'c1',
        'name': 'Caramel Velvet Latte',
        'subtitle': 'Double Espresso & Sea Salt Caramel',
        'category': 'Signature Coffee',
        'description':
            'Perpaduan house-blend Arabika Gayo double shot dengan steamed velvety milk dan saus sea-salt caramel homemade.',
        'price': 34000,
        'rating': 4.9,
        'reviewCount': 248,
        'calories': 195,
        'imageAsset': 'assets/images/caramel_macchiato.jpg',
        'badgeLabel': 'Best Seller',
        'isFavorite': true,
      },
      {
        'id': 'c2',
        'name': 'Iced Palm Sugar Oat',
        'subtitle': 'Aren Organik & Barista Oat Milk',
        'category': 'Signature Coffee',
        'description':
            'Kopi susu dingin creamy berbasis oat milk pilihan yang dipadukan dengan gula aren organik Jawa Barat.',
        'price': 32000,
        'rating': 4.8,
        'reviewCount': 192,
        'calories': 170,
        'imageAsset': 'assets/images/iced_brown_sugar.jpg',
        'badgeLabel': 'Popular',
        'isFavorite': false,
      },
      {
        'id': 'c3',
        'name': 'Citrus Cold Brew Tonic',
        'subtitle': '16-Hour Steeped & Valencia Orange',
        'category': 'Cold Brew',
        'description':
            'Ekstraksi dingin biji kopi Flores Bajawa selama 16 jam dengan sensasi sparkling tonic segar dan irisan jeruk Valencia.',
        'price': 36000,
        'rating': 4.7,
        'reviewCount': 114,
        'calories': 95,
        'imageAsset': 'assets/images/cold_brew_citrus.jpg',
        'badgeLabel': 'Refreshing',
        'isFavorite': false,
      },
      {
        'id': 'c4',
        'name': 'Uji Ceremonial Matcha',
        'subtitle': 'First-Harvest Kyoto Matcha Latte',
        'category': 'Non-Coffee',
        'description':
            'Matcha ceremonial grade asli Uji Kyoto dengan rasa umami lembut, dikocok tradisional dengan susu segar hangat atau dingin.',
        'price': 38000,
        'rating': 4.9,
        'reviewCount': 210,
        'calories': 180,
        'imageAsset': 'assets/images/uji_matcha_latte.jpg',
        'badgeLabel': 'Chef Pick',
        'isFavorite': true,
      },
      {
        'id': 'c5',
        'name': 'Belgian Dark Mocha',
        'subtitle': '70% Dark Cocoa & Fresh Milk',
        'category': 'Non-Coffee',
        'description':
            'Cokelat hitam Belgia 70% leleh dengan tekstur rich dan silky, cocok dinikmati sore hari bersama pastry hangat.',
        'price': 35000,
        'rating': 4.8,
        'reviewCount': 143,
        'calories': 240,
        'imageAsset': 'assets/images/belgian_chocolate.jpg',
        'badgeLabel': null,
        'isFavorite': false,
      },
      {
        'id': 'p1',
        'name': 'French Butter Croissant',
        'subtitle': 'Flaky 27-Layer AOP Normandy Butter',
        'category': 'Artisan Pastry',
        'description':
            'Croissant klasik Prancis dengan 27 lapisan renyah keemasan di luar dan honeycomb lembut beraroma butter AOP di dalam.',
        'price': 28000,
        'rating': 4.9,
        'reviewCount': 315,
        'calories': 260,
        'imageAsset': 'assets/images/butter_croissant.jpg',
        'badgeLabel': 'Fresh Baked',
        'isFavorite': true,
      },
      {
        'id': 'p2',
        'name': 'Roasted Almond Danish',
        'subtitle': 'Frangipane Cream & Sliced Almonds',
        'category': 'Artisan Pastry',
        'description':
            'Pastry berlapis renyah dengan isian krim almond frangipane harum dan taburan kacang almond panggang serta gula halus.',
        'price': 31000,
        'rating': 4.7,
        'reviewCount': 128,
        'calories': 290,
        'imageAsset': 'assets/images/almond_danish.jpg',
        'badgeLabel': null,
        'isFavorite': false,
      },
      {
        'id': 'p3',
        'name': 'Espresso Tiramisu Tart',
        'subtitle': 'Mascarpone Cream & Savoiardi',
        'category': 'Artisan Pastry',
        'description':
            'Dessert khas Italia dengan lapisan biskuit savoiardi celup espresso house-blend, krim mascarpone lembut, dan taburan cocoa.',
        'price': 42000,
        'rating': 4.9,
        'reviewCount': 176,
        'calories': 310,
        'imageAsset': 'assets/images/tiramisu_slice.jpg',
        'badgeLabel': 'Limited',
        'isFavorite': false,
      },
    ];

    return rawItems.map(MenuItemModel.fromMap).toList();
  }
}

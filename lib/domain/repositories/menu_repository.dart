import 'package:uts_pemmob2_falix/domain/entities/menu_item_entity.dart';

/// Kontrak abstrak Repository pada Domain Layer (Clean Architecture).
abstract class MenuRepository {
  List<MenuItemEntity> getMenuItems();
  List<String> getCategories();
}

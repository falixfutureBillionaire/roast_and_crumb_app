import 'package:uts_pemmob2_falix/data/datasources/menu_local_datasource.dart';
import 'package:uts_pemmob2_falix/domain/entities/menu_item_entity.dart';
import 'package:uts_pemmob2_falix/domain/repositories/menu_repository.dart';

/// Implementasi konkret MenuRepository pada Data Layer.
class MenuRepositoryImpl implements MenuRepository {
  final MenuLocalDataSource _localDataSource;

  const MenuRepositoryImpl(this._localDataSource);

  @override
  List<MenuItemEntity> getMenuItems() {
    return _localDataSource.fetchDummyMenu();
  }

  @override
  List<String> getCategories() {
    return _localDataSource.fetchCategories();
  }
}

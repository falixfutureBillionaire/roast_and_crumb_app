import 'package:uts_pemmob2_falix/domain/entities/menu_item_entity.dart';
import 'package:uts_pemmob2_falix/domain/repositories/menu_repository.dart';

/// UseCase pada Domain Layer untuk mengambil daftar menu dan kategori.
class GetMenuItemsUseCase {
  final MenuRepository _repository;

  const GetMenuItemsUseCase(this._repository);

  List<MenuItemEntity> execute() {
    return _repository.getMenuItems();
  }

  List<String> getCategories() {
    return _repository.getCategories();
  }
}

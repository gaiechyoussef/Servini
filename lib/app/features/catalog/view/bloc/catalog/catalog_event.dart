// Catalog Events
abstract class CatalogEvent {}

class UpdateCatalogStatusEvent extends CatalogEvent {
  final String catalogName;
  final String catalogId;
  final bool isActive;

  UpdateCatalogStatusEvent({
    required this.catalogName,
    required this.catalogId,
    required this.isActive,
  });
}

// Add this event
class LoadCatalogsEvent extends CatalogEvent {
  LoadCatalogsEvent();

  List<Object?> get props => [];
}

class LoadCatalogCategoriesEvent extends CatalogEvent {
  final String menuId;

  LoadCatalogCategoriesEvent({required this.menuId});

  List<Object?> get props => [menuId];
}

class LoadCategorySubcategoriesEvent extends CatalogEvent {
  final String categoryId;

  LoadCategorySubcategoriesEvent({required this.categoryId});

  List<Object?> get props => [categoryId];
}

class UpdateCategoryStatusEvent extends CatalogEvent {
  final String categoryName;
  final String categoryId;
  final String menuId;
  final bool isActive;

  UpdateCategoryStatusEvent({
    required this.categoryName,
    required this.categoryId,
    required this.menuId,
    required this.isActive,
  });

  List<Object?> get props => [categoryName, categoryId, menuId, isActive];
}

class UpdateCatalogNameEvent extends CatalogEvent {
  final String catalogId;
  final String newName;

  UpdateCatalogNameEvent({
    required this.catalogId,
    required this.newName,
  });

  List<Object?> get props => [catalogId, newName];
}

class EnableCatalogEvent extends CatalogEvent {
  final String catalogName;
  final String catalogId;

  EnableCatalogEvent({
    required this.catalogName,
    required this.catalogId,
  });

  List<Object?> get props => [catalogName, catalogId];
}

class DuplicateCatalogEvent extends CatalogEvent {
  final String catalogName;
  final String catalogId;

  DuplicateCatalogEvent({
    required this.catalogName,
    required this.catalogId,
  });

  List<Object?> get props => [catalogName, catalogId];
}

class LoadCategoryItemsEvent extends CatalogEvent {
  final String categoryId;

  LoadCategoryItemsEvent({required this.categoryId});

  List<Object?> get props => [categoryId];
}

class LoadItemsByMenuEvent extends CatalogEvent {
  final String menuId;

  LoadItemsByMenuEvent({required this.menuId});

  List<Object?> get props => [menuId];
}

class ChangeSelectedTaxEvent extends CatalogEvent {
  final String taxValue;

  ChangeSelectedTaxEvent({required this.taxValue});

  List<Object?> get props => [taxValue];
}

class CreateItemExtraOrChoiceEvent extends CatalogEvent {
  final Map<String, dynamic> input;
  final String type;

  CreateItemExtraOrChoiceEvent({
    required this.input,
    required this.type,
  });

  List<Object?> get props => [input, type];
}

class ToggleItemEnabledEvent extends CatalogEvent {
  final String itemName;
  final String itemId;
  final String categoryId;
  final String? parentId;
  final bool isEnabled;

  ToggleItemEnabledEvent({
    required this.itemName,
    required this.itemId,
    required this.categoryId,
    this.parentId,
    required this.isEnabled,
  });

  List<Object?> get props => [itemName, itemId, categoryId, parentId, isEnabled];
}

class LoadExtrasByMenuEvent extends CatalogEvent {
  final String menuId;
  final String type;

  LoadExtrasByMenuEvent({
    required this.menuId,
    required this.type,
  });

  List<Object?> get props => [menuId, type];
}

class UpdateExtraOrChoiceEvent extends CatalogEvent {
  final String id;
  final Map<String, dynamic> input;

  UpdateExtraOrChoiceEvent({
    required this.id,
    required this.input,
  });

  List<Object?> get props => [id, input];
}

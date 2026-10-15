import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';

abstract class CatalogState {}

class CatalogInitial extends CatalogState {}

class CatalogUpdated extends CatalogState {
  final List<CatalogEntity> catalogs;

  CatalogUpdated({required this.catalogs});
}

// Add these states if they don't exist
class CatalogLoading extends CatalogState {
  CatalogLoading();

  List<Object?> get props => [];
}

class CatalogUpdating extends CatalogState {
  CatalogUpdating();

  List<Object?> get props => [];
}

class CatalogFailure extends CatalogState {
  final String error;

  CatalogFailure({required this.error});

  List<Object?> get props => [error];
}

class CatalogCategoriesLoading extends CatalogState {}

class CatalogCategoriesLoaded extends CatalogState {
  final List<CategoryEntity> categories;

  CatalogCategoriesLoaded({required this.categories});

  List<Object?> get props => [categories];
}

class CatalogSubcategoriesLoading extends CatalogState {
  final String categoryId;

  CatalogSubcategoriesLoading({required this.categoryId});

  List<Object?> get props => [categoryId];
}

class CatalogSubcategoriesLoaded extends CatalogState {
  final String categoryId;
  final List<CategoryEntity> subcategories;

  CatalogSubcategoriesLoaded({
    required this.categoryId,
    required this.subcategories,
  });

  List<Object?> get props => [categoryId, subcategories];
}

class CatalogSubcategoriesFailure extends CatalogState {
  final String categoryId;
  final String message;

  CatalogSubcategoriesFailure({
    required this.categoryId,
    required this.message,
  });

  List<Object?> get props => [categoryId, message];
}

class CatalogItemsLoading extends CatalogState {
  CatalogItemsLoading();

  List<Object?> get props => [];
}

class CatalogItemsLoaded extends CatalogState {
  final List<CategoryItemEntity> items;

  CatalogItemsLoaded({
    required this.items,
  });

  List<Object?> get props => [items];
}

class CatalogItemsFailure extends CatalogState {
  final String message;

  CatalogItemsFailure({
    required this.message,
  });

  List<Object?> get props => [message];
}

class TaxSelectedState extends CatalogState {
  final String selectedTax;

  TaxSelectedState({required this.selectedTax});

  List<Object?> get props => [selectedTax];
}

class ItemExtraOrChoiceCreatedState extends CatalogState {
  final String id;

  ItemExtraOrChoiceCreatedState({required this.id});

  List<Object?> get props => [id];
}

class ExtraOrChoiceUpdatedState extends CatalogState {
  final String id;

  ExtraOrChoiceUpdatedState({required this.id});

  List<Object?> get props => [id];
}

class ItemEnabledToggledState extends CatalogState {
  final String itemId;
  final bool enabled;

  ItemEnabledToggledState({
    required this.itemId,
    required this.enabled,
  });

  List<Object?> get props => [itemId, enabled];
}

class ExtrasLoading extends CatalogState {
  ExtrasLoading();

  List<Object?> get props => [];
}

class ExtrasLoaded extends CatalogState {
  final List<ExtraEntity> extras;

  ExtrasLoaded({
    required this.extras,
  });

  List<Object?> get props => [extras];
}

class ExtrasFailure extends CatalogState {
  final String message;

  ExtrasFailure({
    required this.message,
  });

  List<Object?> get props => [message];
}

class ChoicesLoading extends CatalogState {
  ChoicesLoading();

  List<Object?> get props => [];
}

class ChoicesLoaded extends CatalogState {
  final List<ExtraEntity> choices;

  ChoicesLoaded({
    required this.choices,
  });

  List<Object?> get props => [choices];
}

class ChoicesFailure extends CatalogState {
  final String message;

  ChoicesFailure({
    required this.message,
  });

  List<Object?> get props => [message];
}

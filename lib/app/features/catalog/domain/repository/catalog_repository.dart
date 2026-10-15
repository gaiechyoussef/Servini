import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/config/utils/faillure.dart';

abstract class CatalogRepository {
  Future<Either<Failure, List<CategoryEntity>>> getCatalogCategories(
    String mutation,
    String menuId,
  );
  Future<Either<Failure, List<CategoryEntity>>> getCategorySubcategories(
    String mutation,
    String categoryId,
  );
  Future<Either<Failure, List<CatalogEntity>>> getAllCatalogs(
    String mutation,
  );
  Future<Either<Failure, void>> updateCatalog(
    String mutation,
    String menuId,
    Map<String, dynamic> input,
  );
  Future<Either<Failure, void>> enableCatalog(
    String mutation,
    String menuId,
  );
  Future<Either<Failure, CatalogEntity>> duplicateCatalog(
    String mutation,
    String menuId,
  );
  Future<Either<Failure, List<CategoryItemEntity>>> getManyMenuItemsList(
    String query,
  );
  Future<Either<Failure, List<CategoryItemEntity>>> getItemsByMenu(
    String query,
    String menuId,
  );
  Future<Either<Failure, void>> toggleCategoryStatus(
    String mutation,
    String categoryId,
    String menuId,
  );
  Future<Either<Failure, String>> createItemExtraOrChoice(
    String mutation,
    Map<String, dynamic> input,
    String type,
  );
  Future<Either<Failure, void>> toggleItemEnabled(
    String mutation,
    String categoryId,
    String itemId,
    String? parentId,
  );
  Future<Either<Failure, List<ExtraEntity>>> getExtraOrChoiceByMenu(
    String query,
    String menuId,
    String type,
  );
  Future<Either<Failure, void>> updateExtraOrChoice(
    String mutation,
    String id,
    Map<String, dynamic> input,
  );
}

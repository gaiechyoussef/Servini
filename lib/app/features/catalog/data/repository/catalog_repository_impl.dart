import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/data/data_source/catalog_remote_data_source.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource remoteDataSource;

  CatalogRepositoryImpl({required this.remoteDataSource});

// In your repository
  @override
  Future<Either<Failure, List<CategoryEntity>>> getCatalogCategories(
    String query,
    String menuId,
  ) async =>
      await remoteDataSource.getCatalogCategories(query, menuId);

  @override
  Future<Either<Failure, List<CategoryEntity>>> getCategorySubcategories(
    String query,
    String categoryId,
  ) async =>
      await remoteDataSource.getCategorySubcategories(
        query,
        categoryId,
      );

  @override
  Future<Either<Failure, List<CatalogEntity>>> getAllCatalogs(
          String mutation) async =>
      await remoteDataSource.getAllCatalogs(
        mutation,
      );

  @override
  Future<Either<Failure, void>> updateCatalog(
          String mutation, String menuId, Map<String, dynamic> input) async =>
      await remoteDataSource.updateCatalog(mutation, menuId, input);

  @override
  Future<Either<Failure, void>> enableCatalog(
          String mutation, String menuId) async =>
      await remoteDataSource.enableCatalog(mutation, menuId);

  @override
  Future<Either<Failure, CatalogEntity>> duplicateCatalog(
          String mutation, String menuId) async =>
      await remoteDataSource.duplicateCatalog(mutation, menuId);

  @override
  Future<Either<Failure, List<CategoryItemEntity>>> getManyMenuItemsList(
          String query) async =>
      await remoteDataSource.getManyMenuItemsList(query);

  @override
  Future<Either<Failure, List<CategoryItemEntity>>> getItemsByMenu(
          String query, String menuId) async =>
      await remoteDataSource.getItemsByMenu(query, menuId);

  @override
  Future<Either<Failure, void>> toggleCategoryStatus(
          String mutation, String categoryId, String menuId) async =>
      await remoteDataSource.toggleCategoryStatus(mutation, categoryId, menuId);

  @override
  Future<Either<Failure, String>> createItemExtraOrChoice(
          String mutation, Map<String, dynamic> input, String type) async =>
      await remoteDataSource.createItemExtraOrChoice(mutation, input, type);

  @override
  Future<Either<Failure, void>> toggleItemEnabled(
          String mutation, String categoryId, String itemId, String? parentId) async =>
      await remoteDataSource.toggleItemEnabled(mutation, categoryId, itemId, parentId);

  @override
  Future<Either<Failure, List<ExtraEntity>>> getExtraOrChoiceByMenu(
          String query, String menuId, String type) async =>
      await remoteDataSource.getExtraOrChoiceByMenu(query, menuId, type);

  @override
  Future<Either<Failure, void>> updateExtraOrChoice(
          String mutation, String id, Map<String, dynamic> input) async =>
      await remoteDataSource.updateExtraOrChoice(mutation, id, input);
}

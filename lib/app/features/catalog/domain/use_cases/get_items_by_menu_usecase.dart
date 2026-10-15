import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class GetItemsByMenuParams {
  final String query;
  final String menuId;

  GetItemsByMenuParams({
    required this.query,
    required this.menuId,
  });
}

class GetItemsByMenuUsecase
    implements UseCase<List<CategoryItemEntity>, GetItemsByMenuParams> {
  final CatalogRepository repository;

  GetItemsByMenuUsecase({required this.repository});

  @override
  Future<Either<Failure, List<CategoryItemEntity>>> call(
          GetItemsByMenuParams params) async =>
      await repository.getItemsByMenu(params.query, params.menuId);
}


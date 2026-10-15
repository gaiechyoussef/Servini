import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class GetManyMenuItemsListParams {
  final String query;

  GetManyMenuItemsListParams({
    required this.query,
  });
}

class GetManyMenuItemsListUsecase
    implements UseCase<List<CategoryItemEntity>, GetManyMenuItemsListParams> {
  final CatalogRepository repository;

  GetManyMenuItemsListUsecase({required this.repository});

  @override
  Future<Either<Failure, List<CategoryItemEntity>>> call(
      GetManyMenuItemsListParams params) async =>
      await repository.getManyMenuItemsList(
        params.query,
      );
}


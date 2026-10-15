import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class GetAllCatalogParams {
  final String query;

  GetAllCatalogParams({
    required this.query,
  });
}

class GetAllCatalogsUseCase
    implements UseCase<List<CatalogEntity>, GetAllCatalogParams> {
  final CatalogRepository repository;

  GetAllCatalogsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<CatalogEntity>>> call(
          GetAllCatalogParams params) async =>
      await repository.getAllCatalogs(
        params.query,
      );
}

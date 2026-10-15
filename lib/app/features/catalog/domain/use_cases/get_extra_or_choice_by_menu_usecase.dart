import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class GetExtraOrChoiceByMenuParams {
  final String query;
  final String menuId;
  final String type;

  GetExtraOrChoiceByMenuParams({
    required this.query,
    required this.menuId,
    required this.type,
  });
}

class GetExtraOrChoiceByMenuUsecase
    implements UseCase<List<ExtraEntity>, GetExtraOrChoiceByMenuParams> {
  final CatalogRepository repository;

  GetExtraOrChoiceByMenuUsecase({required this.repository});

  @override
  Future<Either<Failure, List<ExtraEntity>>> call(
          GetExtraOrChoiceByMenuParams params) async =>
      await repository.getExtraOrChoiceByMenu(
        params.query,
        params.menuId,
        params.type,
      );
}


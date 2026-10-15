import 'package:dartz/dartz.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/domain/entities/sales_report_entity.dart';
import 'package:srp/app/features/reports/domain/repository/reports_repository.dart';

class GetKPIDataUseCase {
  final ReportsRepository repository;

  GetKPIDataUseCase(this.repository);

  Future<Either<String, List<SalesReportEntity>>> call(
    ReportFilterType filter,
  ) async {
    return await repository.getKPIData(filter);
  }
}


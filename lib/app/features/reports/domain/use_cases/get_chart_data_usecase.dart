import 'package:dartz/dartz.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/domain/entities/sales_report_entity.dart';
import 'package:srp/app/features/reports/domain/repository/reports_repository.dart';

class GetChartDataUseCase {
  final ReportsRepository repository;

  GetChartDataUseCase(this.repository);

  Future<Either<String, SalesReportEntity>> call(
    String chartType,
    ReportFilterType filter,
  ) async {
    return await repository.getChartData(chartType, filter);
  }
}


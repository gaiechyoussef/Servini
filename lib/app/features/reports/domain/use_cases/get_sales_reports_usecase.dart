import 'package:dartz/dartz.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/domain/entities/sales_report_entity.dart';
import 'package:srp/app/features/reports/domain/repository/reports_repository.dart';

class GetSalesReportsUseCase {
  final ReportsRepository repository;

  GetSalesReportsUseCase(this.repository);

  Future<Either<String, SalesReportEntity>> call(
    ReportFilterType filter,
  ) async {
    return await repository.getSalesReports(filter);
  }
}


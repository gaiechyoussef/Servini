import 'package:dartz/dartz.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/domain/entities/sales_report_entity.dart';

abstract class ReportsRepository {
  Future<Either<String, SalesReportEntity>> getSalesReports(
    ReportFilterType filter,
  );

  Future<Either<String, List<SalesReportEntity>>> getKPIData(
    ReportFilterType filter,
  );

  Future<Either<String, SalesReportEntity>> getChartData(
    String chartType,
    ReportFilterType filter,
  );
}


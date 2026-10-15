import 'package:equatable/equatable.dart';
import 'package:srp/app/features/reports/domain/entities/chart_data_entity.dart';
import 'package:srp/app/features/reports/domain/entities/kpi_entity.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';

class SalesReportEntity extends Equatable {
  final ReportFilterType filter;
  final List<KPIEntity> kpis;
  final List<BarChartDataEntity> salesReportChart; // Main sales report 2024-2025
  final List<ChartDataEntity> salesByArticle; // Report Z
  final List<ChartDataEntity> salesByEmployee; // Report X
  final List<ChartDataEntity> marginRateByArticle;
  final PieChartDataEntity salesByPaymentMethod;
  final List<ChartDataEntity> salesPerformanceByEmployee;
  final List<ChartDataEntity> top5Products;

  const SalesReportEntity({
    required this.filter,
    required this.kpis,
    required this.salesReportChart,
    required this.salesByArticle,
    required this.salesByEmployee,
    required this.marginRateByArticle,
    required this.salesByPaymentMethod,
    required this.salesPerformanceByEmployee,
    required this.top5Products,
  });

  @override
  List<Object?> get props => [
        filter,
        kpis,
        salesReportChart,
        salesByArticle,
        salesByEmployee,
        marginRateByArticle,
        salesByPaymentMethod,
        salesPerformanceByEmployee,
        top5Products,
      ];
}


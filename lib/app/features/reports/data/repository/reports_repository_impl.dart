import 'package:dartz/dartz.dart';
import 'package:srp/app/features/reports/domain/entities/chart_data_entity.dart';
import 'package:srp/app/features/reports/domain/entities/kpi_entity.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/domain/entities/sales_report_entity.dart';
import 'package:srp/app/features/reports/domain/repository/reports_repository.dart';
import 'package:srp/config/images/app_images.dart';

class ReportsRepositoryImpl implements ReportsRepository {
  @override
  Future<Either<String, SalesReportEntity>> getSalesReports(
    ReportFilterType filter,
  ) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      final report = _generateMockSalesReport(filter);
      return Right(report);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<SalesReportEntity>>> getKPIData(
    ReportFilterType filter,
  ) async {
    // This method can be used for getting multiple reports
    // For now, return single report wrapped in list
    final result = await getSalesReports(filter);
    return result.fold(
      (error) => Left(error),
      (report) => Right([report]),
    );
  }

  @override
  Future<Either<String, SalesReportEntity>> getChartData(
    String chartType,
    ReportFilterType filter,
  ) async {
    // For now, return full sales report
    return await getSalesReports(filter);
  }

  SalesReportEntity _generateMockSalesReport(ReportFilterType filter) {
    return SalesReportEntity(
      filter: filter,
      kpis: _generateMockKPIs(),
      salesReportChart: _generateMockSalesReportChart(),
      salesByArticle: _generateMockSalesByArticle(),
      salesByEmployee: _generateMockSalesByEmployee(),
      marginRateByArticle: _generateMockMarginRateByArticle(),
      salesByPaymentMethod: _generateMockSalesByPaymentMethod(),
      salesPerformanceByEmployee: _generateMockSalesPerformanceByEmployee(),
      top5Products: _generateMockTop5Products(),
    );
  }

  List<KPIEntity> _generateMockKPIs() {
    return [
      KPIEntity(
        id: 'ca_ht',
        label: 'sales_revenue_excl_tax', // Localization key
        value: 546.0,
        percentageChange: 7.0,
        isPositiveChange: true,
        iconPath: AppImages.caHtIconPath,
      ),
      KPIEntity(
        id: 'tva_collectee',
        label: 'vat_collected', // Localization key
        value: 546.0,
        percentageChange: 7.0,
        isPositiveChange: true,
        iconPath: AppImages.tvaCollectedIconPath,
      ),
      KPIEntity(
        id: 'taux_occupation',
        label: 'occupancy_rate', // Localization key
        value: 50.0,
        percentageChange: 7.0,
        unit: '%',
        isPositiveChange: true,
        iconPath: AppImages.tauxOccupIconPath,
      ),
      KPIEntity(
        id: 'ratio_coulage',
        label: 'wastage_ratio', // Localization key
        value: 2.0,
        percentageChange: 7.0,
        unit: '%',
        isPositiveChange: true,
        iconPath: AppImages.percentReportsIconPath,
      ),
      KPIEntity(
        id: 'marge_brute',
        label: 'gross_margin', // Localization key
        value: 20000.0,
        percentageChange: 7.0,
        unit: 'dt',
        isPositiveChange: true,
        iconPath: AppImages.grossMarginIconPath,
      ),
      KPIEntity(
        id: 'taux_marge_brute',
        label: 'gross_margin_rate', // Localization key
        value: 45.0,
        percentageChange: 7.0,
        unit: '%',
        isPositiveChange: true,
        iconPath: AppImages.percentReportsIconPath,
      ),
      KPIEntity(
        id: 'nombre_tickets',
        label: 'total_number_of_tickets', // Localization key
        value: 54.0,
        percentageChange: 7.0,
        isPositiveChange: true,
        iconPath: AppImages.totalTicketNumberIconPath,
      ),
      KPIEntity(
        id: 'ticket_moyen',
        label: 'average_ticket', // Localization key
        value: 20000.0,
        percentageChange: 7.0,
        unit: 'dt',
        isPositiveChange: true,
        iconPath: AppImages.averageTicketIconPath,
      ),
      KPIEntity(
        id: 'taux_retours',
        label: 'return_cancellation_rate', // Localization key
        value: 54.0,
        percentageChange: 7.0,
        unit: '%',
        isPositiveChange: true,
        iconPath: AppImages.refundCancellationRateIconPath,
      ),
      KPIEntity(
        id: 'taux_remise',
        label: 'overall_discount_rate', // Localization key
        value: 2.0,
        percentageChange: 7.0,
        unit: '%',
        isPositiveChange: true,
        iconPath: AppImages.percentReportsIconPath,
      ),
    ];
  }

  List<BarChartDataEntity> _generateMockSalesReportChart() {
    return [
      BarChartDataEntity(
        period: 'Jan-Feb',
        bars: [
          const ChartDataEntity(label: 'Jan', value: 25000),
          const ChartDataEntity(label: 'Feb', value: 28000),
        ],
      ),
      BarChartDataEntity(
        period: 'Mar-Apr',
        bars: [
          const ChartDataEntity(label: 'Mar', value: 30000),
          const ChartDataEntity(label: 'Apr', value: 32000),
        ],
      ),
      BarChartDataEntity(
        period: 'May-Jun',
        bars: [
          const ChartDataEntity(label: 'May', value: 35000),
          const ChartDataEntity(label: 'Jun', value: 56456.9),
        ],
      ),
      BarChartDataEntity(
        period: 'Jul-Aug',
        bars: [
          const ChartDataEntity(label: 'Jul', value: 40000),
          const ChartDataEntity(label: 'Aug', value: 42000),
        ],
      ),
      BarChartDataEntity(
        period: 'Sep-Oct',
        bars: [
          const ChartDataEntity(label: 'Sep', value: 38000),
          const ChartDataEntity(label: 'Oct', value: 45000),
        ],
      ),
    ];
  }

  List<ChartDataEntity> _generateMockSalesByArticle() {
    return [
      const ChartDataEntity(label: 'Pizza Thon', value: 350),
      const ChartDataEntity(label: 'Sandwich', value: 380),
      const ChartDataEntity(label: 'Burger', value: 420),
      const ChartDataEntity(label: 'Entrees', value: 280),
      const ChartDataEntity(label: 'Salade', value: 250),
    ];
  }

  List<ChartDataEntity> _generateMockSalesByEmployee() {
    return [
      const ChartDataEntity(label: 'Ahmed', value: 380),
      const ChartDataEntity(label: 'Mohamed', value: 450),
      const ChartDataEntity(label: 'Sarra', value: 320),
      const ChartDataEntity(label: 'Ali', value: 400),
      const ChartDataEntity(label: 'Myriam', value: 350),
      const ChartDataEntity(label: 'Majdi', value: 290),
    ];
  }

  List<ChartDataEntity> _generateMockMarginRateByArticle() {
    return [
      const ChartDataEntity(label: 'Pizza Thon', value: 35),
      const ChartDataEntity(label: 'Sandwich', value: 38),
      const ChartDataEntity(label: 'Burger', value: 42),
      const ChartDataEntity(label: 'Entrees', value: 28),
      const ChartDataEntity(label: 'Salade', value: 25),
    ];
  }

  PieChartDataEntity _generateMockSalesByPaymentMethod() {
    return PieChartDataEntity(
      segments: [
        const ChartDataEntity(
          label: 'Espèces',
          value: 30,
          color: '#7AD3C5', // Cash
        ),
        const ChartDataEntity(
          label: 'Carte bancaire',
          value: 25,
          color: '#F9A825', // Credit card
        ),
        const ChartDataEntity(
          label: 'Ticket restaurant',
          value: 35,
          color: '#E14D5A', // Ticket restaurant
        ),
        const ChartDataEntity(
          label: 'Virement',
          value: 15,
          color: '#64CFF6', // Virement
        ),
      ],
    );
  }

  List<ChartDataEntity> _generateMockSalesPerformanceByEmployee() {
    return [
      const ChartDataEntity(label: 'Myriam', value: 1800),
      const ChartDataEntity(label: 'Ali', value: 1500),
      const ChartDataEntity(label: 'Sarra', value: 1400),
      const ChartDataEntity(label: 'Ahmed', value: 1300),
      const ChartDataEntity(label: 'Mohamed', value: 1200),
    ];
  }

  List<ChartDataEntity> _generateMockTop5Products() {
    return [
      const ChartDataEntity(label: 'Pizza Thon', value: 450),
      const ChartDataEntity(label: 'Sandwich', value: 380),
      const ChartDataEntity(label: 'Burger', value: 350),
      const ChartDataEntity(label: 'Entrees', value: 280),
      const ChartDataEntity(label: 'Salade', value: 250),
    ];
  }
}


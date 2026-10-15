import 'package:equatable/equatable.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/domain/entities/sales_report_entity.dart';

abstract class ReportsState extends Equatable {
  const ReportsState();

  @override
  List<Object?> get props => [];
}

class ReportsInitial extends ReportsState {
  const ReportsInitial();
}

class ReportsLoading extends ReportsState {
  const ReportsLoading();
}

class ReportsLoaded extends ReportsState {
  final SalesReportEntity salesReport;
  final ReportFilterType selectedFilter;
  final String selectedTab;

  const ReportsLoaded({
    required this.salesReport,
    required this.selectedFilter,
    required this.selectedTab,
  });

  @override
  List<Object?> get props => [salesReport, selectedFilter, selectedTab];

  ReportsLoaded copyWith({
    SalesReportEntity? salesReport,
    ReportFilterType? selectedFilter,
    String? selectedTab,
  }) {
    return ReportsLoaded(
      salesReport: salesReport ?? this.salesReport,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      selectedTab: selectedTab ?? this.selectedTab,
    );
  }
}

class ReportsError extends ReportsState {
  final String message;

  const ReportsError(this.message);

  @override
  List<Object?> get props => [message];
}


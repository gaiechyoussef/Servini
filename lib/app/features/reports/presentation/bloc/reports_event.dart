import 'package:equatable/equatable.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';

abstract class ReportsEvent extends Equatable {
  const ReportsEvent();

  @override
  List<Object?> get props => [];
}

class LoadReports extends ReportsEvent {
  final ReportFilterType filter;

  const LoadReports(this.filter);

  @override
  List<Object?> get props => [filter];
}

class ChangeFilter extends ReportsEvent {
  final ReportFilterType filter;

  const ChangeFilter(this.filter);

  @override
  List<Object?> get props => [filter];
}

class ChangeReportTab extends ReportsEvent {
  final String tab;

  const ChangeReportTab(this.tab);

  @override
  List<Object?> get props => [tab];
}

class RefreshReports extends ReportsEvent {
  const RefreshReports();
}


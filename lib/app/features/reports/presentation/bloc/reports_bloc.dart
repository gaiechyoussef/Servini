import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/domain/use_cases/get_sales_reports_usecase.dart';
import 'package:srp/app/features/reports/presentation/bloc/reports_event.dart';
import 'package:srp/app/features/reports/presentation/bloc/reports_state.dart';

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  final GetSalesReportsUseCase getSalesReportsUseCase;

  ReportsBloc({
    required this.getSalesReportsUseCase,
  }) : super(const ReportsInitial()) {
    on<LoadReports>(_onLoadReports);
    on<ChangeFilter>(_onChangeFilter);
    on<ChangeReportTab>(_onChangeReportTab);
    on<RefreshReports>(_onRefreshReports);

    // Load initial data with default filter
    add(const LoadReports(ReportFilterType.yearly));
  }

  Future<void> _onLoadReports(
    LoadReports event,
    Emitter<ReportsState> emit,
  ) async {
    emit(const ReportsLoading());

    final result = await getSalesReportsUseCase(event.filter);

    result.fold(
      (error) => emit(ReportsError(error)),
      (salesReport) => emit(
        ReportsLoaded(
          salesReport: salesReport,
          selectedFilter: event.filter,
          selectedTab: 'Sales',
        ),
      ),
    );
  }

  Future<void> _onChangeFilter(
    ChangeFilter event,
    Emitter<ReportsState> emit,
  ) async {
    if (state is ReportsLoaded) {
      final currentState = state as ReportsLoaded;
      emit(const ReportsLoading());

      final result = await getSalesReportsUseCase(event.filter);

      result.fold(
        (error) => emit(ReportsError(error)),
        (salesReport) => emit(
          currentState.copyWith(
            salesReport: salesReport,
            selectedFilter: event.filter,
          ),
        ),
      );
    }
  }

  void _onChangeReportTab(
    ChangeReportTab event,
    Emitter<ReportsState> emit,
  ) {
    if (state is ReportsLoaded) {
      final currentState = state as ReportsLoaded;
      emit(
        currentState.copyWith(selectedTab: event.tab),
      );
    }
  }

  Future<void> _onRefreshReports(
    RefreshReports event,
    Emitter<ReportsState> emit,
  ) async {
    if (state is ReportsLoaded) {
      final currentState = state as ReportsLoaded;
      add(LoadReports(currentState.selectedFilter));
    }
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/app/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:srp/app/features/reports/presentation/bloc/reports_event.dart';
import 'package:srp/app/features/reports/presentation/bloc/reports_state.dart';
import 'package:srp/app/features/reports/presentation/widgets/common/filter_chip_widget.dart';
import 'package:srp/app/features/reports/presentation/widgets/common/kpi_card_widget.dart';
import 'package:srp/app/features/reports/presentation/widgets/common/sales_bar_chart_widget.dart';
import 'package:srp/app/features/reports/presentation/widgets/common/simple_bar_chart_widget.dart';
import 'package:srp/app/features/reports/presentation/widgets/common/pie_chart_widget.dart';
import 'package:srp/app/features/reports/presentation/widgets/mobile/mobile_chart_card.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/tab_item_widget.dart';
import 'package:srp/generated/l10n.dart';

class MobileReportsView extends StatefulWidget {
  const MobileReportsView({super.key});

  @override
  State<MobileReportsView> createState() => _MobileReportsViewState();
}

class _MobileReportsViewState extends State<MobileReportsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isSyncingTab = false;
  final List<String> _tabs = [
    'Sales',
    'Purchases',
    'Stock',
    'Financial',
    'HR',
    'Customers and Loyalty',
    'Settings',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_handleTabChange);
  }

  void _handleTabChange() {
    if (!mounted || _tabController.indexIsChanging || _isSyncingTab) return;
    final selectedTab = _tabs[_tabController.index];
    final bloc = context.read<ReportsBloc>();
    if (bloc.state is ReportsLoaded) {
      final currentState = bloc.state as ReportsLoaded;
      if (currentState.selectedTab != selectedTab) {
        bloc.add(ChangeReportTab(selectedTab));
      }
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    super.dispose();
  }

  int _getTabIndex(String tab) {
    return _tabs.indexOf(tab);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final localized = Localized.of(context);
    final bgColor = isDark ? AppColors.black080D1C : AppColors.greyF9FAFB;

    return BlocBuilder<ReportsBloc, ReportsState>(
      builder: (context, state) {
        if (state is ReportsLoading) {
          return Scaffold(
            backgroundColor: bgColor,
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (state is ReportsError) {
          return Scaffold(
            backgroundColor: bgColor,
            body: Center(
              child: Text(
                state.message,
                style: TextStyle(
                  color: isDark ? AppColors.whiteColor : AppColors.blackColor,
                ),
              ),
            ),
          );
        }

        if (state is ReportsLoaded) {
          final salesReport = state.salesReport;
          final selectedFilter = state.selectedFilter;
          final selectedTab = state.selectedTab;

          // Sync TabController with BLoC state - avoid during build
          final currentIndex = _getTabIndex(selectedTab);
          if (currentIndex >= 0 &&
              _tabController.index != currentIndex &&
              !_tabController.indexIsChanging &&
              !_isSyncingTab) {
            // Use SchedulerBinding to avoid layout issues
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted &&
                  _tabController.index != currentIndex &&
                  !_tabController.indexIsChanging &&
                  !_isSyncingTab) {
                _isSyncingTab = true;
                _tabController.animateTo(currentIndex);
                // Reset flag after animation completes
                Future.delayed(const Duration(milliseconds: 300), () {
                  if (mounted) {
                    _isSyncingTab = false;
                  }
                });
              }
            });
          }

          return Scaffold(
            backgroundColor: bgColor,
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.arrow_back,
                            color: isDark
                                ? AppColors.whiteColor
                                : AppColors.blackColor,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        Text(
                          localized.reports,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? AppColors.whiteColor
                                : AppColors.blackColor,
                          ),
                        ),
                      ],
                    ),
                    16.h.verticalSpace,

                    // Report Tabs - First element
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: AppBorderRadius.normalBorderRadius,
                        border: Border.all(
                          color: isDark
                              ? AppColors.grey4A4A4A
                              : AppColors.blackE3E3E3,
                          width: 1,
                        ),
                      ),
                      height: 60.h,
                      child: TabBar(
                        controller: _tabController,
                        isScrollable: true,
                        tabs: [
                          Tab(
                            child: TabItemWidget(
                              text: localized.sales,
                              index: 0,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.purchases,
                              index: 1,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.stock,
                              index: 2,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.financial,
                              index: 3,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.hr,
                              index: 4,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.customers_and_loyalty,
                              index: 5,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.settings,
                              index: 6,
                              tabController: _tabController,
                            ),
                          ),
                        ],
                      ),
                    ),
                    24.h.verticalSpace,

                    // Filter Section - Text and chips in same row, wrapped in container
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.black080D1C
                            : AppColors.greyF9FAFB,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Text(
                            localized.filter_data_by,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: isDark
                                  ? AppColors.grey8C8C8C
                                  : AppColors.blue64748B,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          16.w.horizontalSpace,
                          Expanded(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  FilterChipWidget(
                                    filter: ReportFilterType.daily,
                                    isSelected: selectedFilter ==
                                        ReportFilterType.daily,
                                    onTap: () {
                                      context.read<ReportsBloc>().add(
                                            ChangeFilter(
                                                ReportFilterType.daily),
                                          );
                                    },
                                  ),
                                  8.w.horizontalSpace,
                                  FilterChipWidget(
                                    filter: ReportFilterType.weekly,
                                    isSelected: selectedFilter ==
                                        ReportFilterType.weekly,
                                    onTap: () {
                                      context.read<ReportsBloc>().add(
                                            ChangeFilter(
                                                ReportFilterType.weekly),
                                          );
                                    },
                                  ),
                                  8.w.horizontalSpace,
                                  FilterChipWidget(
                                    filter: ReportFilterType.monthly,
                                    isSelected: selectedFilter ==
                                        ReportFilterType.monthly,
                                    onTap: () {
                                      context.read<ReportsBloc>().add(
                                            ChangeFilter(
                                                ReportFilterType.monthly),
                                          );
                                    },
                                  ),
                                  8.w.horizontalSpace,
                                  FilterChipWidget(
                                    filter: ReportFilterType.yearly,
                                    isSelected: selectedFilter ==
                                        ReportFilterType.yearly,
                                    onTap: () {
                                      context.read<ReportsBloc>().add(
                                            ChangeFilter(
                                                ReportFilterType.yearly),
                                          );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    24.h.verticalSpace,

                    // KPI Cards
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        childAspectRatio: 1.5,
                      ),
                      itemCount: salesReport.kpis.length,
                      itemBuilder: (context, index) {
                        return KPICardWidget(kpi: salesReport.kpis[index]);
                      },
                    ),
                    24.h.verticalSpace,

                    // Sales Report Chart
                    MobileChartCard(
                      title: localized.sales_report_2024_2025,
                      chart: SalesBarChartWidget(
                        data: salesReport.salesReportChart,
                        isMainChart: true,
                      ),
                    ),

                    // Report Z
                    MobileChartCard(
                      title:
                          '${localized.report_z} (${localized.total_sales_by_article})',
                      chart: SimpleBarChartWidget(
                        data: salesReport.salesByArticle,
                        barColor: AppColors.chartRedE14D5A,
                      ),
                    ),

                    // Report X
                    MobileChartCard(
                      title:
                          '${localized.report_x} (${localized.total_sales_by_employee})',
                      chart: SimpleBarChartWidget(
                        data: salesReport.salesByEmployee,
                        barColor: AppColors.chartYellowF9A825,
                      ),
                    ),

                    // Margin Rate by Article
                    MobileChartCard(
                      title: localized.margin_rate_by_article,
                      chart: SimpleBarChartWidget(
                        data: salesReport.marginRateByArticle,
                        yAxisLabel: '%',
                        barColor: AppColors.chartBlue64CFF6,
                      ),
                    ),

                    // Sales by Payment Method
                    MobileChartCard(
                      title: localized.sales_by_payment_method,
                      chart: PieChartWidget(
                        data: salesReport.salesByPaymentMethod,
                      ),
                      showReportButton: false,
                    ),

                    // Sales Performance by Employee
                    MobileChartCard(
                      title: localized.sales_performance_by_employee,
                      chart: SimpleBarChartWidget(
                        data: salesReport.salesPerformanceByEmployee,
                        barColor: AppColors.chartRedE14D5A,
                      ),
                    ),

                    // Top 5 Products
                    MobileChartCard(
                      title:
                          '${localized.top_5_products} (${localized.sales_period(localized.sales)})',
                      chart: SimpleBarChartWidget(
                        data: salesReport.top5Products,
                        barColor: AppColors.chartGreen7AD3C5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: bgColor,
          body: const Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}

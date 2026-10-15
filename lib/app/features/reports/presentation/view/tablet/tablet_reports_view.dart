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
import 'package:srp/app/features/reports/presentation/widgets/tablet/tablet_chart_card.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/tab_item_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletReportsView extends StatefulWidget {
  const TabletReportsView({super.key});

  @override
  State<TabletReportsView> createState() => _TabletReportsViewState();
}

class _TabletReportsViewState extends State<TabletReportsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isSyncingTab = false;
  final List<String> _tabs = [
    'Sales',
    'Reservations',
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

    return BlocBuilder<ReportsBloc, ReportsState>(
      builder: (context, state) {
        if (state is ReportsLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is ReportsError) {
          return Center(
            child: Text(
              state.message,
              style: TextStyle(
                color: isDark ? AppColors.whiteColor : AppColors.blackColor,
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

          final bgColor = isDark ? AppColors.black080D1C : AppColors.greyF9FAFB;

          return Container(
            color: bgColor,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? AppColors.black252836 : AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: isDark ? AppColors.grey4A4A4A : AppColors.greyD0D0D0,
                    width: 1,
                  ),
                ),
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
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
                        labelPadding: EdgeInsets.symmetric(horizontal: 4.w),
                        dividerColor: Colors.transparent,
                        indicatorColor: Colors.transparent,
                        overlayColor:
                            WidgetStateProperty.all(Colors.transparent),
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
                              text: localized.reservations,
                              index: 1,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.purchases,
                              index: 2,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.stock,
                              index: 3,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.financial,
                              index: 4,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.hr,
                              index: 5,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.customers_and_loyalty,
                              index: 6,
                              tabController: _tabController,
                            ),
                          ),
                          Tab(
                            child: TabItemWidget(
                              text: localized.settings,
                              index: 7,
                              tabController: _tabController,
                            ),
                          ),
                        ],
                      ),
                    ),
                    24.h.verticalSpace,

                    // Show image content for Reservations, otherwise show Sales content
                    if (selectedTab == 'Reservations')
                      Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxHeight: 600.h),
                          child: Image.asset(
                            'assets/images/im_reservation_stats.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                Padding(
                              padding: EdgeInsets.all(16.w),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.image_not_supported,
                                      size: 48.r,
                                      color: isDark
                                          ? AppColors.grey8C8C8C
                                          : AppColors.grey4A4A4A),
                                  12.h.verticalSpace,
                                  Text(
                                    'Image introuvable. Ajoutez assets/images/reservations_report.png et mettez à jour pubspec.yaml',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: isDark
                                          ? AppColors.grey8C8C8C
                                          : AppColors.grey4A4A4A,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    else ...[
                      // KPI Grid - 5 columns, 2 rows
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 16.h,
                          childAspectRatio: 1.8,
                        ),
                        itemCount: salesReport.kpis.length,
                        itemBuilder: (context, index) {
                          return KPICardWidget(kpi: salesReport.kpis[index]);
                        },
                      ),
                      24.h.verticalSpace,

                      // Main Sales Report Chart
                      TabletChartCard(
                        title: 'Report Y (total_sales_by_week)',
                        chart: SalesBarChartWidget(
                          data: salesReport.salesReportChart,
                          isMainChart: true,
                        ),
                        height: 400.h,
                      ),
                      24.h.verticalSpace,

                      // Report Z and Report X in same row
                      Row(
                        children: [
                          Expanded(
                            child: TabletChartCard(
                              title:
                                  '${localized.report_z} (${localized.total_sales_by_article})',
                              chart: SimpleBarChartWidget(
                                data: salesReport.salesByArticle,
                                barColor: AppColors.chartRedE14D5A,
                              ),
                              height: 250.h,
                            ),
                          ),
                          16.w.horizontalSpace,
                          Expanded(
                            child: TabletChartCard(
                              title:
                                  '${localized.report_x} (${localized.total_sales_by_employee})',
                              chart: SimpleBarChartWidget(
                                data: salesReport.salesByEmployee,
                                barColor: AppColors.chartYellowF9A825,
                              ),
                              height: 250.h,
                            ),
                          ),
                        ],
                      ),
                      24.h.verticalSpace,

                      // Margin Rate by Article and Sales by Payment Method in same row
                      Row(
                        children: [
                          Expanded(
                            child: TabletChartCard(
                              title: localized.margin_rate_by_article,
                              chart: SimpleBarChartWidget(
                                data: salesReport.marginRateByArticle,
                                yAxisLabel: '%',
                                barColor: AppColors.chartBlue64CFF6,
                              ),
                              height: 250.h,
                            ),
                          ),
                          16.w.horizontalSpace,
                          Expanded(
                            child: TabletChartCard(
                              title: localized.sales_by_payment_method,
                              chart: PieChartWidget(
                                data: salesReport.salesByPaymentMethod,
                              ),
                              showReportButton: false,
                              height: 250.h,
                            ),
                          ),
                        ],
                      ),
                      24.h.verticalSpace,

                      // Sales Performance by Employee and Top 5 Products in same row
                      Row(
                        children: [
                          Expanded(
                            child: TabletChartCard(
                              title: localized.sales_performance_by_employee,
                              chart: SimpleBarChartWidget(
                                data: salesReport.salesPerformanceByEmployee,
                                barColor: AppColors.chartRedE14D5A,
                              ),
                              height: 250.h,
                            ),
                          ),
                          16.w.horizontalSpace,
                          Expanded(
                            child: TabletChartCard(
                              title:
                                  '${localized.top_5_products} (${localized.sales_period(localized.sales)})',
                              chart: SimpleBarChartWidget(
                                data: salesReport.top5Products,
                                barColor: AppColors.chartGreen7AD3C5,
                              ),
                              height: 250.h,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }

        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}

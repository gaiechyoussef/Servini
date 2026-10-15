import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/bottom_nav_bar.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/floating_assist_button.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/table_orders_page.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/ticket_page.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/discount_page.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/tips_page.dart';
import 'package:srp/config/colors/app_colors.dart';

class PosMobileSelectedTableScreen extends StatefulWidget {
  const PosMobileSelectedTableScreen({super.key});

  @override
  State<PosMobileSelectedTableScreen> createState() =>
      _PosMobileSelectedTableScreenState();
}

class _PosMobileSelectedTableScreenState
    extends State<PosMobileSelectedTableScreen> {
  late PageController _pageController;
  final GlobalKey<TableOrdersPageState> _tableOrdersPageKey = GlobalKey();
  bool _isAnimatingPage = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        if (tableState is! TableActive || tableState.selectedTable == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final table = tableState.tables[tableState.selectedTable!];
        if (table == null) {
          return const Center(child: Text('Table not found'));
        }

        return BlocListener<POSManagerBloc, POSManagerState>(
          listener: (context, managerState) async {
            if (managerState is POSManagerActive &&
                _pageController.hasClients) {
              final targetPage = managerState.selectedTableScreenPageIndex;
              final currentPage = _pageController.page?.round();
              if (currentPage == targetPage) {
                return;
              }
              _isAnimatingPage = true;
              await _pageController.animateToPage(
                targetPage,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
              _isAnimatingPage = false;
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.black0E0E0E,
            body: Column(
              children: [
                _buildHeader(context, table),
                Expanded(
                  child: BlocBuilder<POSManagerBloc, POSManagerState>(
                    builder: (context, managerState) {
                      return PageView(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        onPageChanged: (index) {
                          if (!_isAnimatingPage) {
                            context.read<POSManagerBloc>().add(
                                  ChangeSelectedTableScreenPage(index),
                                );
                          }
                        },
                        children: [
                          TableOrdersPage(key: _tableOrdersPageKey),
                          const TicketPage(),
                          const DiscountPage(),
                          const TipsPage(),
                        ],
                      );
                    },
                  ),
                ),
                BottomNavBar(tableNumber: table.number),
              ],
            ),
            floatingActionButton: FloatingAssistButton(
              tableNumber: table.number,
              onExpandAssist: () {
                final managerState = context.read<POSManagerBloc>().state;
                if (managerState is POSManagerActive &&
                    managerState.selectedTableScreenPageIndex != 0) {
                  context
                      .read<POSManagerBloc>()
                      .add(const ChangeSelectedTableScreenPage(0));
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _tableOrdersPageKey.currentState?.expandAssistTile();
                  });
                } else {
                  _tableOrdersPageKey.currentState?.expandAssistTile();
                }
              },
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, table) {
    final duration = table.duration != null
        ? '${(table.duration! ~/ 60).toString().padLeft(2, '0')}:${(table.duration! % 60).toInt().toString().padLeft(2, '0')}'
        : '00:00';

    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8.h,
        left: 16.w,
        right: 16.w,
        bottom: 12.h,
      ),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  context
                      .read<POSManagerBloc>()
                      .add(const NavigateToTableOverview());
                },
                child: Icon(
                  Icons.arrow_back,
                  color: AppColors.whiteColor,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                table.number,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const Spacer(),
              Row(
                children: List.generate(
                  3,
                  (index) => CircleAvatar(
                    radius: 15.r,
                    backgroundImage: const NetworkImage(
                      'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildInfoItem(
                context,
                Icons.people,
                'Clients',
                '${table.guestCount ?? 0}',
              ),
              _buildInfoItem(
                context,
                Icons.point_of_sale,
                'Total',
                '${table.total?.toStringAsFixed(0) ?? 0} DT',
              ),
              _buildInfoItem(
                context,
                Icons.payment,
                'Paid',
                '00 DT',
              ),
              _buildInfoItem(
                context,
                Icons.access_time,
                'Opened',
                duration,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.whiteColor,
          size: 20.sp,
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.whiteColor.withOpacity(0.7),
                fontSize: 10.sp,
              ),
        ),
        SizedBox(height: 2.h),
        Text(
          value,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.whiteColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

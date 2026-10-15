import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/domain/entities/export_button_widget.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationTabletWidget extends StatelessWidget {
  const ReservationTabletWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ReservationListBloc()..add(const LoadReservations()),
        ),
        BlocProvider(
          create: (_) => ReservationEditBloc(),
        ),
      ],
      child: const _ReservationTabletContent(),
    );
  }
}

class _ReservationTabletContent extends StatelessWidget {
  const _ReservationTabletContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationListBloc, ReservationListState>(
      builder: (context, state) {
        if (state is ReservationListInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is! ReservationListLoaded) {
          return const SizedBox();
        }

        return _ReservationTabletBody(state: state);
      },
    );
  }
}

class _ReservationTabletBody extends StatefulWidget {
  final ReservationListLoaded state;

  const _ReservationTabletBody({required this.state});

  @override
  State<_ReservationTabletBody> createState() => _ReservationTabletBodyState();
}

class _ReservationTabletBodyState extends State<_ReservationTabletBody> {
  final DateFilterHelper _dateFilterHelper = DateFilterHelper();

  void _onToggleQuickStats(bool showQuickStats) {
    context.read<ReservationListBloc>().add(
          ToggleQuickStats(showQuickStats: showQuickStats),
        );
  }

  @override
  void dispose() {
    _dateFilterHelper.dispose();
    super.dispose();
  }

  void _onDateFilterChanged() {
    context.read<ReservationListBloc>().add(
          FilterByDate(
            filterType: _dateFilterHelper.selectedFilter,
            customDateRange: _dateFilterHelper.selectedDateRange,
          ),
        );
  }

  void _onResetAllFilters() {
    setState(() {
      _dateFilterHelper.reset();
    });
    context.read<ReservationListBloc>().add(const ResetAllFilters());
  }

  @override
  Widget build(BuildContext context) {
    final filteredBookings = widget.state.filteredBookings;
    final allBookings = widget.state.allBookings;
    final selectedStatuses = widget.state.selectedStatuses;
    final showQuickStats = widget.state.showQuickStats;

    return Padding(
      padding: AppPaddings.allOffsetRegularPadding,
      child: Column(
        children: [
          Row(
            children: [
              CommonDateFilterSection(
                dateFilterHelper: _dateFilterHelper,
                onDateFilterChanged: _onDateFilterChanged,
                layout: DateFilterLayout.row,
              ),
              24.w.horizontalSpace,
              InkWell(
                onTap: () {
                  _onToggleQuickStats(!showQuickStats);
                },
                borderRadius: AppBorderRadius.mediumBorderRadius,
                child: ThemedSvg(
                  showQuickStats
                      ? AppImages.showIconPath
                      : AppImages.noShowIconPath,
                  width: 24.w,
                  height: 24.h,
                ),
              ),
              8.w.horizontalSpace,
              Flexible(
                child: Text(
                  Localized.of(context).quick_stats,
                  style: Theme.of(context).textTheme.displayLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Spacer(),
              const Spacer(),
              ElevatedButton.icon(
                label: Text(
                  Localized.of(context).add_reservation,
                ),
                icon: const ThemedSvg(AppImages.addIconPath),
                onPressed: () => {
                  showAddBookDialog(context),
                },
                style: ElevatedButton.styleFrom(fixedSize: Size(200.w, 63.h)),
              ),
            ],
          ),
          if (showQuickStats) ...[
            QuickStatsWidget(bookings: allBookings),
            8.w.horizontalSpace,
           
          ],
          20.h.verticalSpace,
          Container(
            alignment: isAr ? Alignment.topRight : Alignment.topLeft,
            child: StatusFilterSection(
              totalCount: filteredBookings.length,
              selectedStatuses: selectedStatuses,
              onResetFilters: _onResetAllFilters,
            ),
          ),
          Expanded(
            child: Container(
              alignment: isAr ? Alignment.topRight : Alignment.topLeft,
              child: ReservationsGridWidget(
                bookings: filteredBookings,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationSportTabletContent extends StatelessWidget {
  const ReservationSportTabletContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SportReservationListBloc, SportReservationState>(
      builder: (context, state) {
        if (state is SportReservationInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is! SportReservationLoaded) {
          return const SizedBox();
        }

        return ReservationSportTabletBody(state: state);
      },
    );
  }
}

class ReservationSportTabletBody extends StatefulWidget {
  const ReservationSportTabletBody({super.key, required this.state});

  final SportReservationLoaded state;

  @override
  State<ReservationSportTabletBody> createState() =>
      _ReservationSportTabletBodyState();
}

class _ReservationSportTabletBodyState
    extends State<ReservationSportTabletBody> {
  final DateFilterHelper _dateFilterHelper = DateFilterHelper();

  @override
  void dispose() {
    _dateFilterHelper.dispose();
    super.dispose();
  }

  void _onDateFilterChanged() {
    context.read<SportReservationListBloc>().add(
          FilterSportByDate(
            filterType: _dateFilterHelper.selectedFilter,
            customDateRange: _dateFilterHelper.selectedDateRange,
          ),
        );
  }

  void _onResetAllFilters() {
    setState(() {
      _dateFilterHelper.reset();
    });
    context.read<SportReservationListBloc>().add(const ResetSportFilters());
  }

  void _onToggleQuickStats(bool showQuickStats) {
    context
        .read<SportReservationListBloc>()
        .add(ToggleSportQuickStats(showQuickStats: showQuickStats));
  }

  void _onAddReservation() {
    showAddSportBookDialog(context);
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
                onTap: () => _onToggleQuickStats(!showQuickStats),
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
              Text(
                Localized.of(context).quick_stats,
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const Spacer(),
              ElevatedButton.icon(
                label: Text(
                  Localized.of(context).add_reservation,
                ),
                icon: const ThemedSvg(AppImages.addIconPath),
                onPressed: _onAddReservation,
                style: ElevatedButton.styleFrom(fixedSize: Size(200.w, 63.h)),
              ),
            ],
          ),
          if (showQuickStats) ...[
            16.h.verticalSpace,
            Align(
              alignment: Alignment.topLeft,
              child: QuickStatsSportWidget(bookings: allBookings),
            ),
          ],
          20.h.verticalSpace,
          Container(
            alignment: isAr ? Alignment.topRight : Alignment.topLeft,
            child: StatusFilterSectionSport(
              totalCount: filteredBookings.length,
              selectedStatuses: selectedStatuses,
              onResetFilters: _onResetAllFilters,
            ),
          ),
          Expanded(
            child: Container(
              alignment: isAr ? Alignment.topRight : Alignment.topLeft,
              child: ReservationsGridSportWidget(
                bookings: filteredBookings,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationTabletWidgetEsthetique extends StatelessWidget {
  const ReservationTabletWidgetEsthetique({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBookBloc()..add(const LoadHomeReservations()),
      child: const _ReservationTabletEstContent(),
    );
  }
}

class _ReservationTabletEstContent extends StatelessWidget {
  const _ReservationTabletEstContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBookBloc, HomeBookState>(
      builder: (context, state) {
        if (state is HomeBookInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is! HomeBookLoaded) {
          return const SizedBox();
        }

        return _ReservationTabletEstBody(state: state);
      },
    );
  }
}

class _ReservationTabletEstBody extends StatefulWidget {
  final HomeBookLoaded state;

  const _ReservationTabletEstBody({required this.state});

  @override
  State<_ReservationTabletEstBody> createState() =>
      _ReservationTabletEstBodyState();
}

class _ReservationTabletEstBodyState extends State<_ReservationTabletEstBody> {
  final DateFilterHelper _dateFilterHelper = DateFilterHelper();

  @override
  void dispose() {
    _dateFilterHelper.dispose();
    super.dispose();
  }

  void _onDateFilterChanged() {
    context.read<HomeBookBloc>().add(
          FilterHomeReservationsByDate(
            filterType: _dateFilterHelper.selectedFilter as dynamic,
            customDateRange: _dateFilterHelper.selectedDateRange,
          ),
        );
  }

  void _onResetFilters() {
    _dateFilterHelper.reset();
    context.read<HomeBookBloc>().add(const ResetHomeReservationFilters());
  }

  void _onToggleQuickStats(bool value) {
    context.read<HomeBookBloc>().add(
          ToggleHomeQuickStats(showQuickStats: value),
        );
  }

  void _onAddReservation() {
    context.read<HomeBookBloc>().add(const OpenHomeServiceTypeDialog());
  }

  @override
  Widget build(BuildContext context) {
    final filteredBookings = widget.state.filteredBookings;
    final allBookings = widget.state.allBookings;
    final selectedStatuses = widget.state.selectedStatuses;
    final showQuickStats = widget.state.showQuickStats;

    return BlocListener<HomeBookBloc, HomeBookState>(
      listenWhen: (previous, current) {
        if (current is HomeBookLoaded) {
          return current.shouldShowServiceTypePopup ||
              current.shouldOpenAddService ||
              current.shouldOpenAddPack ||
              current.shouldShowDetailsDialog;
        }
        return false;
      },
      listener: (context, state) {
        if (state is HomeBookLoaded) {
          if (state.shouldShowServiceTypePopup) {
            showServiceTypePopupDialog(context);
          } else if (state.shouldOpenAddService) {
            showAddServiceEstDialog(context);
          } else if (state.shouldOpenAddPack) {
            showAddBookEstDialog(context);
          } else if (state.shouldShowDetailsDialog &&
              state.selectedBooking != null) {
            showDetailsBookEstDialog(context, state.selectedBooking!);
          }
        }
      },
      child: Padding(
        padding: AppPaddings.allOffsetRegularPadding,
        child: Column(
          children: [
            Row(
              children: [
                CommonDateFilterSection(
                  dateFilterHelper: _dateFilterHelper,
                  onDateFilterChanged: _onDateFilterChanged,
                  layout: DateFilterLayout.row,
                  showCustomText: false,
                ),
                20.w.horizontalSpace,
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
                8.w.horizontalSpace,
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
                child: QuickStatsEstWidget(
                  bookings: allBookings,
                ),
              ),
            ],
            20.h.verticalSpace,
            Container(
              alignment: isAr ? Alignment.topRight : Alignment.topLeft,
              child: Wrap(
                spacing: 4.w,
                runSpacing: 8.h,
                children: [
                  InkWell(
                    onTap: _onResetFilters,
                    borderRadius: AppBorderRadius.smallBorderRadius,
                    child: Container(
                      padding: AppPaddings.allOffsetSmallPadding,
                      decoration: const BoxDecoration(
                        color: AppColors.redC71026,
                        borderRadius: AppBorderRadius.mediumBorderRadius,
                      ),
                      child: Text(
                        '(${filteredBookings.length}) ${Localized.of(context).all}',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.whiteColor,
                            ),
                      ),
                    ),
                  ),
                  ...ReservationStatus.values.map((status) {
                    return StatusChipEstWidget(
                      status: status,
                      isSelected: selectedStatuses.contains(status),
                      onTap: () {
                        context.read<HomeBookBloc>().add(
                              ToggleHomeStatusFilter(status: status),
                            );
                      },
                    );
                  }).toList(),
                ],
              ),
            ),
            Expanded(
              child: Container(
                alignment: isAr ? Alignment.topRight : Alignment.topLeft,
                child: ReservationsGridEsthetiqueWidget(
                  bookings: filteredBookings,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

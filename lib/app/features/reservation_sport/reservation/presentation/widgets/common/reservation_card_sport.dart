import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationCardSportWidget extends StatelessWidget {
  final BookingSport booking;
  final bool? isExpanded;
  final Function(bool)? onExpansionChanged;

  const ReservationCardSportWidget({
    Key? key,
    required this.booking,
    this.isExpanded,
    this.onExpansionChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      hoverColor: AppColors.transparentColor,
      onTap: () => showDetailsBookSportDialog(context, booking),
      borderRadius: AppBorderRadius.mediumBorderRadius,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.r),
        padding: AppPaddings.allOffsetRegularPadding,
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.mediumBorderRadius,
          border: Border.all(color: booking.statusColor, width: 2.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  booking.name,
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 16.sp),
                ),
                6.h.verticalSpace,
                Row(
                  children: [
                    const ThemedSvg(AppImages.phoneCallIconPath),
                    6.w.horizontalSpace,
                    Text(
                      '${booking.phone}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            12.h.verticalSpace,
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Localized.of(context).start_end_time,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    6.h.verticalSpace,
                    Text(
                      '${booking.formattedStartEnd}  (${booking.formattedDuration})',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            12.h.verticalSpace,
            Container(
              padding: AppPaddings.allOffsetSmallPadding,
              decoration: const BoxDecoration(
                borderRadius: AppBorderRadius.mediumBorderRadius,
              ),
              child: Row(
                children: [
                  _InfoColumn(
                    title: Localized.of(context).participants,
                    value: '${booking.participants}',
                  ),
                  12.w.horizontalSpace,
                  _InfoColumn(
                    title: Localized.of(context).paid,
                    value: '${booking.paid}',
                  ),
                  const Spacer(),
                  Text(booking.terrain,
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            Row(
              children: [
                _InfoColumn(
                  title: Localized.of(context).total,
                  value: '${booking.total} DT',
                ),
                12.w.horizontalSpace,
                _InfoColumn(
                  title: Localized.of(context).avance,
                  value: '${booking.advance} DT',
                ),
                12.w.horizontalSpace,
                _InfoColumn(
                  title: Localized.of(context).rest,
                  value: '${booking.rest} DT',
                ),
                const Spacer(),
                booking.statusIconCard,
              ],
            ),
            12.h.verticalSpace,
          ],
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String title;
  final String value;
  const _InfoColumn({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        6.h.verticalSpace,
        Text(
          value,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

class ReservationsGridSportWidget extends StatelessWidget {
  final List<BookingSport> bookings;
  final bool singleColumn;

  const ReservationsGridSportWidget({
    super.key,
    required this.bookings,
    this.singleColumn = false,
  });

  String _formatDateHeader(BuildContext context, DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDate = DateTime(date.year, date.month, date.day);

    if (targetDate == today) {
      return Localized.of(context).today;
    } else if (targetDate == today.add(const Duration(days: 1))) {
      return Localized.of(context).tomorrow;
    } else if (targetDate == today.subtract(const Duration(days: 1))) {
      return Localized.of(context).yesterday;
    } else {
      return DateFormat('MMMM d, yyyy', 'en_US').format(date);
    }
  }

  Map<DateTime, List<BookingSport>> _groupBookingsByDate(
      List<BookingSport> bookings) {
    final Map<DateTime, List<BookingSport>> grouped = {};

    for (final booking in bookings) {
      final date = DateTime(
        booking.date.year,
        booking.date.month,
        booking.date.day,
      );

      if (grouped.containsKey(date)) {
        grouped[date]!.add(booking);
      } else {
        grouped[date] = [booking];
      }
    }

    final sortedDates = grouped.keys.toList()..sort();

    final Map<DateTime, List<BookingSport>> sortedGrouped = {};
    for (final date in sortedDates) {
      sortedGrouped[date] = grouped[date]!;
    }

    return sortedGrouped;
  }

  @override
  Widget build(BuildContext context) {
    final groupedBookings = _groupBookingsByDate(bookings);
    final blocState = context.watch<SportReservationListBloc>().state;
    final dateExpansionStates = blocState is SportReservationLoaded
        ? blocState.dateExpansionStates
        : const <DateTime, bool>{};

    if (groupedBookings.isEmpty) {
      return Center(
        child: Padding(
          padding: AppPaddings.allOffsetSmallPadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 64.r,
                color: AppColors.greyD0D0D0,
              ),
              16.h.verticalSpace,
              Text(
                Localized.of(context).no_reservations_found,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.grey676767,
                    ),
              ),
            ],
          ),
        ),
      );
    }

    Widget buildBookingsList(List<BookingSport> bookingsForDate) {
      if (singleColumn) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: bookingsForDate.map((booking) {
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 260,
                    maxWidth: 360,
                  ),
                  child: ReservationCardSportWidget(booking: booking),
                ),
              ),
            );
          }).toList(),
        );
      }

      return Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: bookingsForDate.map((booking) {
          return ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: 260,
              maxWidth: 260,
            ),
            child: ReservationCardSportWidget(booking: booking),
          );
        }).toList(),
      );
    }

    return SingleChildScrollView(
      padding: AppPaddings.allOffsetSmallPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: groupedBookings.entries.map((entry) {
          final date = entry.key;
          final bookingsForDate = entry.value;
          final isExpanded = dateExpansionStates[date] ?? true;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: AppPaddings.allOffsetSmallPadding,
                child: Row(
                  children: [
                    Text(
                      _formatDateHeader(context, date),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.grey4A4A4A,
                          ),
                    ),
                    const Expanded(
                      child: Padding(
                        padding: AppPaddings.allOffsetSmallPadding,
                        child: Divider(
                          thickness: 1,
                          color: AppColors.greyD0D0D0,
                          height: 1,
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: 0.8,
                      child: AppSwitchWidget(
                        isActive: isExpanded,
                        switchValueUpdated: (value) {
                          context.read<SportReservationListBloc>().add(
                                ToggleSportDateExpansion(
                                  date: date,
                                  isExpanded: value,
                                ),
                              );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              buildBookingsList(bookingsForDate),
              16.h.verticalSpace,
            ],
          );
        }).toList(),
      ),
    );
  }
}

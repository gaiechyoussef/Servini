import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationCardWidget extends StatelessWidget {
  final Booking booking;

  const ReservationCardWidget({Key? key, required this.booking})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      hoverColor: AppColors.transparentColor,
      onTap: () {
        if (Responsive.isMobile(context)) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (newContext) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(
                    value: context.read<ReservationListBloc>(),
                  ),
                  BlocProvider.value(
                    value: context.read<ReservationEditBloc>(),
                  ),
                  BlocProvider(
                    create: (_) => DetailsBookBloc(),
                  ),
                ],
                child: DetailsBookMobile(booking: booking),
              ),
            ),
          );
        } else {
          showDetailsBookTabletDialog(context, booking);
        }
      },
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
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  booking.name,
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 18),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ThemedSvg(
                      AppImages.groupIconPath,
                      width: 22.w,
                      height: 22.h,
                    ),
                    6.w.horizontalSpace,
                    Text(
                      '${booking.current} / ${booking.total}',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(height: 1),
                    ),
                  ],
                ),
              ],
            ),
            12.h.verticalSpace,
            Row(
              children: [
                ThemedSvg(
                  AppImages.phoneCallIconPath,
                  width: 18.w,
                  height: 18.h,
                ),
                Text(
                  "${booking.phone}",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                booking.statusIconCard,
                const Spacer(),
                Text(
                  booking.time,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(height: 1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ReservationsGridWidget extends StatefulWidget {
  final List<Booking> bookings;
  final bool groupByDate;

  const ReservationsGridWidget({
    Key? key,
    required this.bookings,
    this.groupByDate = true,
  }) : super(key: key);

  @override
  State<ReservationsGridWidget> createState() => _ReservationsGridWidgetState();
}

class _ReservationsGridWidgetState extends State<ReservationsGridWidget> {
  String _formatDateHeader(DateTime date) {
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

  Map<DateTime, List<Booking>> _groupBookingsByDate(List<Booking> bookings) {
    final Map<DateTime, List<Booking>> grouped = {};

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

    final Map<DateTime, List<Booking>> sortedGrouped = {};
    for (final date in sortedDates) {
      sortedGrouped[date] = grouped[date]!;
    }

    return sortedGrouped;
  }

  @override
  Widget build(BuildContext context) {
    final groupedBookings = _groupBookingsByDate(widget.bookings);
    final blocState = context.watch<ReservationListBloc>().state;
    final dateExpansionStates = blocState is ReservationListLoaded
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: AppPaddings.allOffsetSmallPadding,
                child: Row(
                  children: [
                    Text(
                      _formatDateHeader(date),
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
                          context.read<ReservationListBloc>().add(
                                ToggleDateExpansion(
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
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: bookingsForDate.map((booking) {
                  return ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: 260,
                      maxWidth: 260,
                    ),
                    child: ReservationCardWidget(booking: booking),
                  );
                }).toList(),
              ),
              16.h.verticalSpace,
            ],
          );
        }).toList(),
      ),
    );
  }
}

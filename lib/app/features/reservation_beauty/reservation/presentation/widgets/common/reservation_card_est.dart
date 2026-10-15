import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/config/utils/device_helper.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationCardEsthetiqueWidget extends StatefulWidget {
  final BookingEst booking;
  final bool showDateHeader;
  final DateTime? currentDate;
  final bool? isExpanded;
  final Function(bool)? onExpansionChanged;

  const ReservationCardEsthetiqueWidget({
    Key? key,
    required this.booking,
    this.showDateHeader = false,
    this.currentDate,
    this.isExpanded,
    this.onExpansionChanged,
  }) : super(key: key);

  @override
  State<ReservationCardEsthetiqueWidget> createState() =>
      _ReservationCardEsthetiqueWidgetState();
}

class _ReservationCardEsthetiqueWidgetState
    extends State<ReservationCardEsthetiqueWidget> {
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();

    if (widget.isExpanded != null) {
      _isExpanded = widget.isExpanded!;
    }
  }

  @override
  void didUpdateWidget(ReservationCardEsthetiqueWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isExpanded != null && widget.isExpanded != _isExpanded) {
      setState(() {
        _isExpanded = widget.isExpanded!;
      });
    }
  }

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
      return DateFormat('EEEE, MMMM d, yyyy', 'en_US').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final int totalServices = widget.booking.servicesStaff.length;
    final int displayedServices = totalServices > 3 ? 3 : totalServices;
    final int remainingServices = totalServices - displayedServices;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showDateHeader && widget.currentDate != null)
          Padding(
            padding: AppPaddings.allOffsetSmallPadding,
            child: Row(
              children: [
                Text(
                  _formatDateHeader(widget.currentDate!),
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
                8.w.horizontalSpace,
                Transform.scale(
                  scale: 0.8,
                  child: AppSwitchWidget(
                    isActive: _isExpanded,
                    switchValueUpdated: (value) {
                      setState(() {
                        _isExpanded = value;
                      });
                      widget.onExpansionChanged?.call(value);
                    },
                  ),
                ),
              ],
            ),
          ),
        InkWell(
          hoverColor: AppColors.transparentColor,
          onTap: () {
            final bloc = context.read<HomeBookBloc>();
            if (DeviceHelper.isPhone(context)) {
              Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(
                  builder: (_) => MultiBlocProvider(
                    providers: [
                      BlocProvider.value(value: bloc),
                      BlocProvider(create: (_) => DetailsBookBloc()),
                    ],
                    child: DetailsBookMobileEst(booking: widget.booking),
                  ),
                ),
              );
            } else {
              bloc.add(OpenHomeReservationDetails(booking: widget.booking));
            }
          },
          borderRadius: AppBorderRadius.mediumBorderRadius,
          child: Container(
            margin: EdgeInsets.only(bottom: 12.r),
            padding: AppPaddings.allOffsetRegularPadding,
            decoration: BoxDecoration(
              borderRadius: AppBorderRadius.mediumBorderRadius,
              border: Border.all(color: widget.booking.statusColor, width: 2.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.booking.name,
                      style: Theme.of(context).textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                    12.h.horizontalSpace,
                    Row(
                      children: [
                        ThemedSvg(
                          AppImages.phoneCallIconPath,
                          width: 18.w,
                          height: 18.h,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          "${widget.booking.phone}",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    )
                  ],
                ),
                12.h.verticalSpace,
                Row(
                  children: [
                    Column(
                      children: [
                        Text(
                          Localized.of(context).start_end_time,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        8.h.verticalSpace,
                        Text(
                          "${DateFormat('HH:mm').format(widget.booking.startTime)} - ${DateFormat('HH:mm').format(widget.booking.endTime)}  (${widget.booking.formattedDuration})",
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      ],
                    ),
                  ],
                ),
                8.h.verticalSpace,
                Container(
                  padding: AppPaddings.allOffsetSmallPadding,
                  decoration: const BoxDecoration(
                    borderRadius: AppBorderRadius.mediumBorderRadius,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (int i = 0; i < displayedServices; i++) ...[
                            Column(
                              children: [
                                Text(
                                  widget.booking.servicesStaff[i].service,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                12.h.verticalSpace,
                                Row(
                                  children: [
                                    ThemedSvg(
                                      AppImages.staffIconPath,
                                      width: 12.w,
                                      height: 12.h,
                                    ),
                                    4.w.horizontalSpace,
                                    Text(widget.booking.servicesStaff[i].staff,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                  ],
                                ),
                              ],
                            ),
                            if (i < displayedServices - 1)
                              VerticalDivider(
                                color: AppColors.grey676767,
                                thickness: 1.r,
                                width: 20.w,
                                indent: 4.h,
                                endIndent: 4.h,
                              ),
                          ],
                          12.h.horizontalSpace,
                          if (remainingServices > 0) ...[
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: AppPaddings.allOffsetSmallPadding,
                                  child: Text('+$remainingServices',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                12.h.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Column(
                          children: [
                            Text(Localized.of(context).total,
                                style: Theme.of(context).textTheme.bodySmall),
                            8.h.verticalSpace,
                            Text(
                              "${widget.booking.totalPrice}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            )
                          ],
                        ),
                        8.w.horizontalSpace,
                        Column(
                          children: [
                            Text(Localized.of(context).avance,
                                style: Theme.of(context).textTheme.bodySmall),
                            8.h.verticalSpace,
                            Text(
                              "${widget.booking.avance}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            )
                          ],
                        ),
                        8.w.horizontalSpace,
                        Column(
                          children: [
                            Text(Localized.of(context).rest,
                                style: Theme.of(context).textTheme.bodySmall),
                            8.h.verticalSpace,
                            Text(
                              "${widget.booking.rest}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            )
                          ],
                        )
                      ],
                    ),
                    widget.booking.statusIconCard,
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ReservationsGridEsthetiqueWidget extends StatefulWidget {
  final List<BookingEst> bookings;
  final bool singleColumn;

  const ReservationsGridEsthetiqueWidget({
    Key? key,
    required this.bookings,
    this.singleColumn = false,
  }) : super(key: key);

  @override
  State<ReservationsGridEsthetiqueWidget> createState() =>
      _ReservationsGridEsthetiqueWidgetState();
}

class _ReservationsGridEsthetiqueWidgetState
    extends State<ReservationsGridEsthetiqueWidget> {
  final Map<DateTime, bool> _dateExpansionStates = {};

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

  Map<DateTime, List<BookingEst>> _groupBookingsByDate(
      List<BookingEst> bookings) {
    final Map<DateTime, List<BookingEst>> grouped = {};

    for (final booking in bookings) {
      final date =
          DateTime(booking.date.year, booking.date.month, booking.date.day);

      if (grouped.containsKey(date)) {
        grouped[date]!.add(booking);
      } else {
        grouped[date] = [booking];
        _dateExpansionStates.putIfAbsent(date, () => true);
      }
    }

    final sortedDates = grouped.keys.toList()..sort();

    final Map<DateTime, List<BookingEst>> sortedGrouped = {};
    for (final date in sortedDates) {
      sortedGrouped[date] = grouped[date]!;
    }

    return sortedGrouped;
  }

  @override
  Widget build(BuildContext context) {
    final groupedBookings = _groupBookingsByDate(widget.bookings);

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

    Widget buildBookingsList(
      List<BookingEst> bookingsForDate,
      DateTime date,
      bool isExpanded,
    ) {
      if (widget.singleColumn) {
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
                  child: ReservationCardEsthetiqueWidget(
                    booking: booking,
                    showDateHeader: false,
                    currentDate: date,
                    isExpanded: isExpanded,
                  ),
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
            child: ReservationCardEsthetiqueWidget(
              booking: booking,
              showDateHeader: false,
              currentDate: date,
              isExpanded: isExpanded,
            ),
          );
        }).toList(),
      );
    }

    return SingleChildScrollView(
      padding: AppPaddings.allOffsetMediumPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: groupedBookings.entries.map((entry) {
          final date = entry.key;
          final bookingsForDate = entry.value;
          final isExpanded = _dateExpansionStates[date] ?? true;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    8.w.horizontalSpace,
                    Transform.scale(
                      scale: 0.8,
                      child: AppSwitchWidget(
                        isActive: isExpanded,
                        switchValueUpdated: (value) {
                          setState(() {
                            _dateExpansionStates[date] = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              buildBookingsList(bookingsForDate, date, isExpanded),
            ],
          );
        }).toList(),
      ),
    );
  }
}

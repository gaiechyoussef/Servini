import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/date_picker_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

enum DateFilterLayout {
  row,
  wrap,
}

enum DateFilterType {
  allDates('All Dates'),
  day('Day'),
  week('Week'),
  twoWeeks('2 Weeks'),
  month('Month'),
  custom('Custom');

  final String label;
  const DateFilterType(this.label);
}

class DateFilterHelper {
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  DateFilterType _selectedFilter = DateFilterType.allDates;
  DateTimeRange? _selectedDateRange;
  bool _showCustomDateInputs = false;

  DateFilterType get selectedFilter => _selectedFilter;
  DateTimeRange? get selectedDateRange => _selectedDateRange;
  bool get showCustomDateInputs => _showCustomDateInputs;

  void selectFilter(DateFilterType filter) {
    _selectedFilter = filter;
    _showCustomDateInputs = false;

    if (filter != DateFilterType.custom) {
      _selectedDateRange = null;
      startDateController.clear();
      endDateController.clear();
    }
  }

  void toggleCustomDateInputs() {
    _showCustomDateInputs = !_showCustomDateInputs;

    if (_showCustomDateInputs) {
      _selectedFilter = DateFilterType.custom;
    } else {
      _selectedFilter = DateFilterType.allDates;
      _selectedDateRange = null;
      startDateController.clear();
      endDateController.clear();
    }
  }

  void updateDate(DateTime date, bool isStartDate) {
    final formattedDate = DateFormat('dd/MM/yyyy').format(date);

    if (isStartDate) {
      startDateController.text = formattedDate;
    } else {
      endDateController.text = formattedDate;
    }

    _updateDateRange();
  }

  void _updateDateRange() {
    if (startDateController.text.isNotEmpty ||
        endDateController.text.isNotEmpty) {
      try {
        DateTime? startDate;
        DateTime? endDate;

        if (startDateController.text.isNotEmpty) {
          startDate = DateFormat('dd/MM/yyyy').parse(startDateController.text);
        }

        if (endDateController.text.isNotEmpty) {
          endDate = DateFormat('dd/MM/yyyy').parse(endDateController.text);
        }

        if (startDate != null && endDate != null) {
          if (endDate.isBefore(startDate)) {
            final temp = startDate;
            startDate = endDate;
            endDate = temp;
            startDateController.text =
                DateFormat('dd/MM/yyyy').format(startDate);
            endDateController.text = DateFormat('dd/MM/yyyy').format(endDate);
          }
        }

        if (startDate != null || endDate != null) {
          _selectedDateRange = DateTimeRange(
            start: startDate ?? (endDate ?? DateTime.now()),
            end: endDate ?? (startDate ?? DateTime.now()),
          );
          _selectedFilter = DateFilterType.custom;
        }
      } catch (e) {
        debugPrint('Date parsing error: $e');
      }
    } else {
      _selectedDateRange = null;
    }
  }

  List<dynamic> filterBookings(List<dynamic> bookings) {
    if (_selectedFilter == DateFilterType.allDates &&
        _selectedDateRange == null) {
      return bookings;
    }

    final dateRange = _getDateRange();
    if (dateRange == null) return bookings;

    return bookings.where((booking) {
      final bookingDate = booking.date;
      return bookingDate
              .isAfter(dateRange.start.subtract(const Duration(days: 1))) &&
          bookingDate.isBefore(dateRange.end.add(const Duration(days: 1)));
    }).toList();
  }

  DateTimeRange? _getDateRange() {
    if (_selectedDateRange != null) {
      return _selectedDateRange;
    }

    final now = DateTime.now();

    switch (_selectedFilter) {
      case DateFilterType.day:
        return DateTimeRange(
          start: DateTime(now.year, now.month, now.day),
          end: DateTime(now.year, now.month, now.day, 23, 59, 59),
        );
      case DateFilterType.week:
        final startDate = now.subtract(Duration(days: now.weekday - 1));
        return DateTimeRange(
          start: startDate,
          end: startDate.add(
              const Duration(days: 6, hours: 23, minutes: 59, seconds: 59)),
        );
      case DateFilterType.twoWeeks:
        final startDate = now.subtract(Duration(days: now.weekday - 1));
        return DateTimeRange(
          start: startDate,
          end: startDate.add(
              const Duration(days: 13, hours: 23, minutes: 59, seconds: 59)),
        );
      case DateFilterType.month:
        return DateTimeRange(
          start: DateTime(now.year, now.month, 1),
          end: DateTime(now.year, now.month + 1, 0, 23, 59, 59),
        );
      default:
        return null;
    }
  }

  void reset() {
    _selectedFilter = DateFilterType.allDates;
    _selectedDateRange = null;
    _showCustomDateInputs = false;
    startDateController.clear();
    endDateController.clear();
  }

  void dispose() {
    startDateController.dispose();
    endDateController.dispose();
  }
}

class CommonDateFilterSection extends StatelessWidget {
  final DateFilterHelper dateFilterHelper;
  final VoidCallback onDateFilterChanged;
  final DateFilterLayout layout;
  final bool showCustomText;
  const CommonDateFilterSection({
    super.key,
    required this.dateFilterHelper,
    required this.onDateFilterChanged,
    required this.layout,
    this.showCustomText = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttons = [
      _DateFilterButton(
        label: 'D',
        filterType: DateFilterType.day,
        isSelected: dateFilterHelper.selectedFilter == DateFilterType.day,
        onTap: () => _onFilterSelected(DateFilterType.day),
      ),
      _DateFilterButton(
        label: 'W',
        filterType: DateFilterType.week,
        isSelected: dateFilterHelper.selectedFilter == DateFilterType.week,
        onTap: () => _onFilterSelected(DateFilterType.week),
      ),
      _DateFilterButton(
        label: '2W',
        filterType: DateFilterType.twoWeeks,
        isSelected: dateFilterHelper.selectedFilter == DateFilterType.twoWeeks,
        onTap: () => _onFilterSelected(DateFilterType.twoWeeks),
      ),
      _DateFilterButton(
        label: 'M',
        filterType: DateFilterType.month,
        isSelected: dateFilterHelper.selectedFilter == DateFilterType.month,
        onTap: () => _onFilterSelected(DateFilterType.month),
      ),
    ];

    final mainButtons = layout == DateFilterLayout.row
        ? Row(
            children: [
              ...buttons.expand((b) => [b, 4.w.horizontalSpace]).toList()
                ..removeLast(),
            ],
          )
        : Wrap(
            spacing: 4.w,
            runSpacing: 8.h,
            children: buttons,
          );

    return layout == DateFilterLayout.row
        ? Row(
            children: [
              mainButtons,
              8.w.horizontalSpace,
              _CustomDateToggle(
                dateFilterHelper: dateFilterHelper,
                onToggle: onDateFilterChanged,
                showText: showCustomText,
              ),
              if (dateFilterHelper.showCustomDateInputs) ...[
                12.w.horizontalSpace,
                _CustomDateInputs(
                  dateFilterHelper: dateFilterHelper,
                  onDateChanged: onDateFilterChanged,
                ),
              ],
            ],
          )
        : Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: [
              mainButtons,
              _CustomDateToggle(
                dateFilterHelper: dateFilterHelper,
                onToggle: onDateFilterChanged,
                showText: showCustomText,
              ),
              if (dateFilterHelper.showCustomDateInputs)
                _CustomDateInputs(
                  dateFilterHelper: dateFilterHelper,
                  onDateChanged: onDateFilterChanged,
                ),
            ],
          );
  }

  void _onFilterSelected(DateFilterType filter) {
    dateFilterHelper.selectFilter(filter);
    onDateFilterChanged();
  }
}

class _DateFilterButton extends StatelessWidget {
  final String label;
  final DateFilterType filterType;
  final bool isSelected;
  final VoidCallback onTap;

  const _DateFilterButton({
    required this.label,
    required this.filterType,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppBorderRadius.mediumBorderRadius,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppColors.redC71026 : AppColors.greyD0D0D0,
            width: 2,
          ),
          borderRadius: AppBorderRadius.mediumBorderRadius,
          color: AppColors.transparentColor,
        ),
        child: Center(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ),
    );
  }
}

class _CustomDateToggle extends StatelessWidget {
  final DateFilterHelper dateFilterHelper;
  final VoidCallback onToggle;
  final bool showText;

  const _CustomDateToggle({
    required this.dateFilterHelper,
    required this.onToggle,
    required this.showText,
  });

  @override
  Widget build(BuildContext context) {
    final child = showText
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ThemedSvg(AppImages.calendarIcon),
              8.w.horizontalSpace,
              Text(
                Localized.of(context).custom,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          )
        : const ThemedSvg(AppImages.calendarIcon);

    return InkWell(
      onTap: () {
        dateFilterHelper.toggleCustomDateInputs();
        onToggle();
      },
      borderRadius: AppBorderRadius.mediumBorderRadius,
      child: Container(
        padding: AppPaddings.allOffsetSmallPadding,
        width: showText ? null : 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          border: Border.all(
            color: dateFilterHelper.showCustomDateInputs
                ? AppColors.redC71026
                : AppColors.greyD0D0D0,
            width: 2,
          ),
          borderRadius: AppBorderRadius.mediumBorderRadius,
          color: dateFilterHelper.showCustomDateInputs
              ? AppColors.redC71026
              : AppColors.transparentColor,
        ),
        child: child,
      ),
    );
  }
}

class _CustomDateInputs extends StatelessWidget {
  final DateFilterHelper dateFilterHelper;
  final VoidCallback onDateChanged;

  const _CustomDateInputs({
    required this.dateFilterHelper,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _DateInputField(
          controller: dateFilterHelper.startDateController,
          hint: Localized.of(context).start_date,
          isStartDate: true,
          onDateSelected: (date) {
            dateFilterHelper.updateDate(date, true);
            onDateChanged();
          },
        ),
        8.w.horizontalSpace,
        _DateInputField(
          controller: dateFilterHelper.endDateController,
          hint: Localized.of(context).end_date,
          isStartDate: false,
          onDateSelected: (date) {
            dateFilterHelper.updateDate(date, false);
            onDateChanged();
          },
        ),
      ],
    );
  }
}

class _DateInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool isStartDate;
  final Function(DateTime) onDateSelected;

  const _DateInputField({
    required this.controller,
    required this.hint,
    required this.isStartDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showDatePicker(context),
      child: Container(
        width: 140.w,
        height: 40.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.greyD0D0D0,
            width: 1.5,
          ),
          borderRadius: AppBorderRadius.mediumBorderRadius,
          color: AppColors.whiteColor,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                controller.text.isEmpty ? hint : controller.text,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: controller.text.isEmpty
                          ? AppColors.black080D1C
                          : AppColors.blackColor,
                    ),
              ),
            ),
            Icon(
              Icons.calendar_today,
              size: 16.w,
              color: AppColors.black080D1C,
            ),
          ],
        ),
      ),
    );
  }

  Future _showDatePicker(BuildContext context) async {
    final DateTime? picked = await showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.all(20.w),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.3,
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: BirthDateCalendar(
              onDateSelected: (DateTime selectedDate) {
                Navigator.of(context).pop(selectedDate);
              },
              firstDate: DateTime(DateTime.now().year - 1),
              lastDate: DateTime(DateTime.now().year + 1),
              initialDate: _getInitialDate(),
            ),
          ),
        );
      },
    );

    if (picked != null) {
      onDateSelected(picked);
      controller.text = DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  DateTime _getInitialDate() {
    if (controller.text.isNotEmpty) {
      try {
        return DateFormat('dd/MM/yyyy').parse(controller.text);
      } catch (_) {
        return DateTime.now();
      }
    }
    return DateTime.now();
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/date_picker_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class DateContainerWidget extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color borderColor;
  final double borderRadius;
  final double borderWidth;

  const DateContainerWidget({
    super.key,
    required this.child,
    this.padding,
    this.borderColor = AppColors.greyD0D0D0,
    this.borderRadius = 12,
    this.borderWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? AppPaddings.allOffsetRegularPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(
          color: borderColor,
          width: borderWidth.r,
        ),
      ),
      child: child,
    );
  }
}

class DateOptionWidget extends StatelessWidget {
  final String option;
  final bool isSelected;
  final VoidCallback onTap;

  const DateOptionWidget({
    super.key,
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: DateContainerWidget(
          borderColor:
              isSelected ? AppColors.orangeFF4B26 : AppColors.greyD0D0D0,
          child: Text(
            option,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected ? AppColors.orangeFF4B26 : null,
                ),
          ),
        ),
      ),
    );
  }
}

class CustomDateOptionWidget extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const CustomDateOptionWidget({
    super.key,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: DateContainerWidget(
          borderColor:
              isSelected ? AppColors.orangeFF4B26 : AppColors.greyD0D0D0,
          child: SizedBox(
            width: 13.sp,
            height: 13.sp,
            child: const ThemedSvg(
              AppImages.calendarIcon,
            ),
          ),
        ),
      ),
    );
  }
}

class DateRange extends StatefulWidget {
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final void Function(DateTime?, DateTime?)? onDateRangeSelected;
  final DateTime? firstDate;
  final DateTime? lastDate;

  const DateRange({
    super.key,
    this.initialStartDate,
    this.initialEndDate,
    this.onDateRangeSelected,
    this.firstDate,
    this.lastDate,
  });

  @override
  State<DateRange> createState() => _DateRangeState();
}

class _DateRangeState extends State<DateRange> {
  DateTime? startDate;
  DateTime? endDate;

  @override
  void initState() {
    super.initState();
    startDate = widget.initialStartDate;
    endDate = widget.initialEndDate;
  }

  DateTime _getInitialDate(bool isStartDate) {
    if (isStartDate && startDate != null) return startDate!;
    if (!isStartDate && endDate != null) return endDate!;
    return DateTime.now();
  }

  Future<void> _showDatePicker(BuildContext context, bool isStartDate) async {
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
              firstDate: widget.firstDate ?? DateTime(DateTime.now().year - 1),
              lastDate: widget.lastDate ?? DateTime(DateTime.now().year + 1),
              initialDate: _getInitialDate(isStartDate),
            ),
          ),
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          startDate = picked;

          if (endDate != null && endDate!.isBefore(picked)) {
            endDate = null;
          }
        } else {
          endDate = picked;

          if (startDate != null && startDate!.isAfter(picked)) {
            startDate = null;
          }
        }
      });

      widget.onDateRangeSelected?.call(startDate, endDate);
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select Date';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: widget.onDateRangeSelected != null
                ? () => _showDatePicker(context, true)
                : null,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyD0D0D0),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDate(startDate),
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  Icon(Icons.calendar_today, size: 16.sp),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Text('-', style: Theme.of(context).textTheme.displayMedium),
        ),
        Expanded(
          child: GestureDetector(
            onTap: widget.onDateRangeSelected != null
                ? () => _showDatePicker(context, false)
                : null,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyD0D0D0),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDate(endDate),
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  Icon(Icons.calendar_today, size: 16.sp),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

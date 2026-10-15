import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/date_picker_widget.dart';

class CustomDatePickerDialog extends StatelessWidget {
  final Function(DateTime) onDateSelected;
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final double? dialogWidth;
  final double? dialogHeight;

  const CustomDatePickerDialog({
    super.key,
    required this.onDateSelected,
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.dialogWidth,
    this.dialogHeight,
  });

  static Future<DateTime?> show({
    required BuildContext context,
    required Function(DateTime) onDateSelected,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    double? dialogWidth,
    double? dialogHeight,
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return CustomDatePickerDialog(
          onDateSelected: onDateSelected,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
          dialogWidth: dialogWidth,
          dialogHeight: dialogHeight,
        );
      },
    ).then((picked) {
      if (picked != null) {
        onDateSelected(picked);
      }
      return picked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: AppPaddings.allOffsetSmallPadding,
      child: Container(
        width: dialogWidth ?? MediaQuery.of(context).size.width * 0.3,
        height: dialogHeight ?? MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: BirthDateCalendar(
          onDateSelected: (DateTime selectedDate) {
            Navigator.of(context).pop(selectedDate);
          },
          firstDate: firstDate ?? DateTime(DateTime.now().year - 1),
          lastDate: lastDate ?? DateTime(DateTime.now().year + 1),
          initialDate: initialDate ?? DateTime.now(),
        ),
      ),
    );
  }
}

extension DatePickerExtension on TextEditingController {
  void pickDate({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    String format = 'dd/MM/yyyy',
  }) {
    CustomDatePickerDialog.show(
      context: context,
      onDateSelected: (date) {
        text = DateFormat(format).format(date);
      },
      initialDate: text.isNotEmpty
          ? DateFormat(format).parse(text)
          : initialDate ?? DateTime.now(),
      firstDate: firstDate,
      lastDate: lastDate,
    );
  }
}

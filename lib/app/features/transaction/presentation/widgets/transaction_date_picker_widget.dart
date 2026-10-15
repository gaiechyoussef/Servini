import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';

class TransactionDatePickerWidget extends StatelessWidget {
  final String label;
  final DateTime? date;
  final Function(DateTime) onDateSelected;

  const TransactionDatePickerWidget({
    super.key,
    required this.label,
    required this.date,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return GestureDetector(
      onTap: () async {
        final selectedDate = await showDatePicker(
          context: context,
          initialDate: date ?? DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
        );
        if (selectedDate != null) {
          onDateSelected(selectedDate);
        }
      },
      child: Container(
        height: 40.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
          ),
        ),
        child: Row(
          children: [
            Text(
              date != null ? DateFormat('dd MMM yy').format(date!) : label,
              style: TextStyle(
                fontSize: 14.sp,
                color: date != null
                    ? (isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C)
                    : (isDarkMode ? AppColors.grey848584 : AppColors.blue64748B),
              ),
            ),
            const Spacer(),
            Icon(
              Icons.calendar_today,
              size: 18.w,
              color: isDarkMode ? AppColors.grey848584 : AppColors.blue64748B,
            ),
          ],
        ),
      ),
        );
      },
    );
  }
}


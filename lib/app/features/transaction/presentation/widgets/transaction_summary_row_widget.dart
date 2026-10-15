import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';

class TransactionSummaryRowWidget extends StatelessWidget {
  final String label;
  final String value;
  final bool isDiscount;
  final bool isBold;

  const TransactionSummaryRowWidget({
    super.key,
    required this.label,
    required this.value,
    this.isDiscount = false,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: isDarkMode ? AppColors.grey848584 : AppColors.blue64748B,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            color: isDiscount
                ? AppColors.redE14D5A
                : (isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C),
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
        );
      },
    );
  }
}


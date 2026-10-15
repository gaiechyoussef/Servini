import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';

class TransactionInfoRowWidget extends StatelessWidget {
  final String label;
  final String value;

  const TransactionInfoRowWidget({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              color: isDarkMode ? AppColors.grey848584 : AppColors.blue64748B,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
            ),
          ),
        ),
      ],
        );
      },
    );
  }
}


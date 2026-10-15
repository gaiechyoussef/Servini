import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/colors/app_colors.dart';

void showDetailsBookEstDialog(
  BuildContext parentContext,
  BookingEst booking,
) {
  final screenWidth = MediaQuery.of(parentContext).size.width;
  showDialog(
    context: parentContext,
    builder: (dialogContext) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: parentContext.read<HomeBookBloc>()),
        BlocProvider(create: (_) => DetailsBookBloc()),
      ],
      child: Dialog(
        alignment: Alignment.centerRight,
        insetPadding: EdgeInsets.zero,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey676767, width: 2.r),
          ),
          width: screenWidth * 0.75,
          child: DetailsBookTabletEst(
            booking: booking,
            parentContext: parentContext,
          ),
        ),
      ),
    ),
  );
}

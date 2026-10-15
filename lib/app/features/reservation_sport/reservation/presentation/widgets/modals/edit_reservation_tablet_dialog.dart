import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/colors/app_colors.dart';

void showEditReservationTabletSportDialog(
  BuildContext context,
  BookingSport booking,
) {
  final screenWidth = MediaQuery.of(context).size.width;
  showDialog(
    context: context,
    builder: (dialogContext) => MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: context.read<SportReservationListBloc>(),
        ),
        BlocProvider.value(
          value: context.read<SportReservationEditBloc>(),
        ),
      ],
      child: Dialog(
        alignment: Alignment.centerRight,
        insetPadding: EdgeInsets.zero,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey676767, width: 2.r),
          ),
          width: screenWidth * 0.60,
          height: MediaQuery.of(context).size.height,
          child: EditReservationDialogSport(booking: booking),
        ),
      ),
    ),
  );
}


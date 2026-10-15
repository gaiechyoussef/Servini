import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/utils/device_helper.dart';

void showDetailsBookSportDialog(
  BuildContext parentContext,
  BookingSport booking,
) {
  final screenWidth = MediaQuery.of(parentContext).size.width;

  if (DeviceHelper.isPhone(parentContext)) {
    Navigator.of(parentContext).push(
      MaterialPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider.value(
              value: parentContext.read<SportReservationListBloc>(),
            ),
            BlocProvider.value(
              value: parentContext.read<SportReservationEditBloc>(),
            ),
            BlocProvider(
              create: (_) => DetailsBookBloc(),
            ),
          ],
          child: DetailsBookMobileSport(booking: booking),
        ),
      ),
    );
    return;
  }

  showDialog(
    context: parentContext,
    builder: (dialogContext) => MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: parentContext.read<SportReservationListBloc>(),
        ),
        BlocProvider.value(
          value: parentContext.read<SportReservationEditBloc>(),
        ),
        BlocProvider(
          create: (_) => DetailsBookBloc(),
        ),
      ],
      child: Dialog(
          alignment: Alignment.centerRight,
          insetPadding: EdgeInsets.zero,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.grey676767, width: 2.r),
            ),
            width: screenWidth * 0.75,
            child: DetailsBookTabletSport(
              booking: booking,
              parentContext: parentContext,
            ),
          )),
    ),
  );
}

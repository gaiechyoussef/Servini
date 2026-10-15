import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/colors/app_colors.dart';

void showDetailsBookTabletDialog(BuildContext context, Booking booking) {
  final screenWidth = MediaQuery.of(context).size.width;
  showDialog(
    context: context,
    builder: (dialogContext) => MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: context.read<ReservationListBloc>(),
        ),
        BlocProvider.value(
          value: context.read<ReservationEditBloc>(),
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
            child: DetailsBookTablet(
              booking: booking,
              parentContext: context,
            ),
          )),
    ),
  );
}

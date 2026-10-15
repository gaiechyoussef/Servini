import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';


void showSportFilterMobileBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (bottomSheetContext) {
      return BlocProvider.value(
        value: context.read<SportReservationListBloc>(),
        child: const ReservationSportFilterMobileSheet(),
      );
    },
  );
}


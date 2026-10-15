import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';


void showEditReservationMobileSportDialog(
  BuildContext context,
  BookingSport booking,
) {
  final reservationListBloc = context.read<SportReservationListBloc>();
  final reservationEditBloc = context.read<SportReservationEditBloc>();

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: reservationListBloc),
          BlocProvider.value(value: reservationEditBloc),
        ],
        child: EditReservationMobileSport(booking: booking),
      ),
    ),
  );
}


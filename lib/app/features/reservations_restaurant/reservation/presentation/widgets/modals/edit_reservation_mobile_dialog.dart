import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

void showEditReservationMobileDialog(BuildContext context, Booking booking) {
  final reservationListBloc = context.read<ReservationListBloc>();
  final reservationEditBloc = context.read<ReservationEditBloc>();
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: reservationListBloc),
          BlocProvider.value(value: reservationEditBloc),
        ],
        child: EditReservationMobile(booking: booking),
      ),
    ),
  );
}

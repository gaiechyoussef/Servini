import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';


void showEditReservationEstMobile(BuildContext context, BookingEst booking) {
  final homeBookBloc = context.read<HomeBookBloc>();
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: homeBookBloc),
          BlocProvider(create: (_) => EditReservationBloc()),
        ],
        child: EditReservationEstMobile(booking: booking),
      ),
    ),
  );
}


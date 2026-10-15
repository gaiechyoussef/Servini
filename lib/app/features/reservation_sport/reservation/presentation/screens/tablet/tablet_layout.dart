import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

class ReservationSportTabletWidget extends StatelessWidget {
  const ReservationSportTabletWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              SportReservationListBloc()..add(const LoadSportReservations()),
        ),
        BlocProvider(
          create: (_) => SportReservationEditBloc(),
        ),
      ],
      child: const ReservationSportTabletContent(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

void showFiltreMobileBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext bottomSheetContext) {
      return BlocProvider.value(
        value: context.read<ReservationListBloc>(),
        child: const FiltreMobileWidget(),
      );
    },
  );
}

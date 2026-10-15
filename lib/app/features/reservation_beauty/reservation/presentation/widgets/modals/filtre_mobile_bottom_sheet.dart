import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';


void showEstFilterMobileBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (bottomSheetContext) {
      return BlocProvider.value(
        value: context.read<HomeBookBloc>(),
        child: const ReservationEstFilterMobileSheet(),
      );
    },
  );
}


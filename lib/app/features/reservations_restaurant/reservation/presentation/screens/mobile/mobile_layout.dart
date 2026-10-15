import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

class ReservationMobileWidget extends StatefulWidget {
  const ReservationMobileWidget({super.key});

  @override
  State<ReservationMobileWidget> createState() =>
      _ReservationMobileWidgetState();
}

class _ReservationMobileWidgetState extends State<ReservationMobileWidget> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReservationListBloc()..add(const LoadReservations()),
          ),
          BlocProvider(
            create: (_) => ReservationEditBloc(),
          ),
        ],
        child: BlocBuilder<ReservationListBloc, ReservationListState>(
          builder: (context, state) {
            final bookingList = state is ReservationListLoaded
                ? state.filteredBookings
                : context.read<ReservationListBloc>().bookingsList;

            return Column(
              children: [
                ReservationHeaderMobile(
                  bookingCount: bookingList.length,
                  onReload: () {
                    context
                        .read<ReservationListBloc>()
                        .add(const LoadReservations());
                  },
                  onOpenConfigure: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ConfigureMobileWidget(),
                      ),
                    );
                  },
                  onOpenFilter: () {
                    showFiltreMobileBottomSheet(context);
                  },
                ),
                ReservationsGridSectionMobile(bookings: bookingList),
                AddReservationButtonMobile(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                          create: (_) => AddBookBloc(),
                          child: const AddBookMobile(),
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ));
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class MobileLayoutBodySportWidget extends StatefulWidget {
  const MobileLayoutBodySportWidget({super.key});

  @override
  State<MobileLayoutBodySportWidget> createState() =>
      _MobileLayoutBodySportWidgetState();
}

class _MobileLayoutBodySportWidgetState
    extends State<MobileLayoutBodySportWidget> {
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
      child: BlocBuilder<SportReservationListBloc, SportReservationState>(
        builder: (context, state) {
          if (state is SportReservationInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          final bookings = state is SportReservationLoaded
              ? state.filteredBookings
              : context.read<SportReservationListBloc>().bookingsList;

          return Column(
            children: [
              ReservationHeaderMobileSport(
                bookingCount: bookings.length,
                onReload: () {
                  context
                      .read<SportReservationListBloc>()
                      .add(const LoadSportReservations());
                },
                onOpenConfigure: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ConfigureSportMobileWidget(),
                    ),
                  );
                },
                onOpenFilter: () => showSportFilterMobileBottomSheet(context),
              ),
              ReservationsGridSectionMobileSport(bookings: bookings),
              Padding(
                padding: AppPaddings.allOffsetRegularPadding,
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    label: Text(
                      Localized.of(context).add_reservation,
                    ),
                    icon: const ThemedSvg(AppImages.addIconPath),
                    onPressed: () => showAddSportBookDialog(context),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

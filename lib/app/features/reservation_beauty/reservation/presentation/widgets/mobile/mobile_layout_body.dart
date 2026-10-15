import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/images/app_images.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class MobileLayoutBodyEstWidget extends StatefulWidget {
  const MobileLayoutBodyEstWidget({super.key});

  @override
  State<MobileLayoutBodyEstWidget> createState() =>
      _MobileLayoutBodyEstWidgetState();
}

class _MobileLayoutBodyEstWidgetState extends State<MobileLayoutBodyEstWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBookBloc()..add(const LoadHomeReservations()),
      child: BlocListener<HomeBookBloc, HomeBookState>(
        listenWhen: (previous, current) {
          if (current is HomeBookLoaded) {
            return current.shouldShowServiceTypePopup ||
                current.shouldOpenAddService ||
                current.shouldOpenAddPack;
          }
          return false;
        },
        listener: (context, state) {
          if (state is HomeBookLoaded) {
            if (state.shouldShowServiceTypePopup) {
              showServiceTypePopupDialogMobile(context);
            } else if (state.shouldOpenAddService) {
              showAddServiceEstDialog(context);
            } else if (state.shouldOpenAddPack) {
              showAddBookEstDialog(context);
            }
          }
        },
        child: BlocBuilder<HomeBookBloc, HomeBookState>(
          builder: (context, state) {
            final bookingList = state is HomeBookLoaded
                ? state.filteredBookings
                : context.read<HomeBookBloc>().bookingsList;

            return Column(
              children: [
                ReservationHeaderMobileEst(
                  bookingCount: bookingList.length,
                  onReload: () {
                    context
                        .read<HomeBookBloc>()
                        .add(const LoadHomeReservations());
                  },
                  onOpenConfigure: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            const ConfigureBeautyMobileWidget(),
                      ),
                    );
                  },
                  onOpenFilter: () => showEstFilterMobileBottomSheet(context),
                ),
                ReservationsGridSectionMobileEst(bookings: bookingList),
                Padding(
                  padding: AppPaddings.allOffsetRegularPadding,
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      label: Text(
                        Localized.of(context).add_reservation,
                      ),
                      icon: const ThemedSvg(AppImages.addIconPath),
                      onPressed: () {
                        context.read<HomeBookBloc>().add(
                              const OpenHomeServiceTypeDialog(),
                            );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

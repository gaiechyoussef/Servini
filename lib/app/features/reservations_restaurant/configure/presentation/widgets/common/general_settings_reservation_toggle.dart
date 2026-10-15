import 'package:flutter/material.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsReservationToggle extends StatelessWidget {
  const GeneralSettingsReservationToggle({
    super.key,
    required this.isEnabled,
    required this.onChanged,
  });

  final bool isEnabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return ReservationToggleWidget(
      value: Localized.of(context).enable_disable_reservations,
      isEnabled: isEnabled,
      onChanged: onChanged,
    );
  }
}

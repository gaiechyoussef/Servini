import 'package:flutter/material.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationHeaderSport extends StatelessWidget {
  final VoidCallback onClose;

  const EditReservationHeaderSport({
    super.key,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          Localized.of(context).edit_reservation,
          style: Theme.of(context).textTheme.displayLarge,
        ),
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: onClose,
        ),
      ],
    );
  }
}


import 'package:flutter/material.dart';
import 'package:srp/generated/l10n.dart';

class ReservationsPage extends StatelessWidget {
  const ReservationsPage({super.key});

  @override 
  Widget build(BuildContext context) {
    final localized = Localized.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localized.reservations),
      ),
      body: const Center(
        child: Text(''),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:srp/app/features/welcome/view/mboile/mobile_welcome_view.dart';
import 'package:srp/app/features/welcome/view/tablet/tablet_welcome_view.dart';
import 'package:srp/config/utils/responsive.dart';

class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key});

  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Responsive(
        mobile: MobileWelcomeView(),
        tablet: TabletWelcomeView(),
        desktop: TabletWelcomeView(),
      ),
    );
  }
}

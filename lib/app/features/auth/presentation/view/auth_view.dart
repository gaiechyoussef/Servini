import 'package:flutter/material.dart';
import 'package:srp/app/features/auth/presentation/widgets/mobile/auth_mobile_layout.dart';
import 'package:srp/app/features/auth/presentation/widgets/tablet/auth_tablet_layout.dart';
import 'package:srp/config/utils/responsive.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      resizeToAvoidBottomInset: true,
      body: Responsive(
        mobile: AuthMobileLayout(),
        tablet: AuthTabletLayout(),
        desktop: AuthTabletLayout(),
      ),
    );
  }
}

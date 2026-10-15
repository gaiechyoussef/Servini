import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/routes/routes.dart';
import 'widgets/mobile_splash_layout.dart';
import 'widgets/tablette_layout.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      context.push(AppRouter.onBoardingViewScreenPath);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Responsive(
        mobile: SplashMobileLayout(),
        tablet: SplashTabletteLayout(),
        desktop: SplashTabletteLayout(),
      ),
    );
  }
}

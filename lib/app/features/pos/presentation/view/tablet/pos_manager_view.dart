import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/core/controllers/menu_app_bloc.dart';
import 'package:srp/app/features/pos/presentation/view/tablet/pos_splash_view.dart';
import 'package:srp/app/features/pos/presentation/view/tablet/pos_main_view.dart';
import 'package:srp/app/features/pos/presentation/view/tablet/balance_view.dart';
import 'package:srp/config/utils/responsive.dart';

class POSManager extends StatefulWidget {
  const POSManager({super.key});
  @override
  State<POSManager> createState() => _POSManagerState();
}

class _POSManagerState extends State<POSManager> {
  bool _isAuthenticated = false;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Auto-authenticate on mobile devices (skip splash and PIN)
    if (Responsive.isMobile(context) && !_isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _isAuthenticated = true;
          });
          // Hide POS splash for mobile
          context.read<MenuAppBloc>().add(const HidePOSSplash());
        }
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPinSuccess() {
    setState(() {
      _isAuthenticated = true;
    });

    context.read<MenuAppBloc>().add(const HidePOSSplash());
  }

  void _navigateToBalance() {
    _pageController.animateToPage(
      1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _navigateBackToPOS() {
    _pageController.animateToPage(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Skip splash screen on mobile - go directly to POS view
    final isMobile = Responsive.isMobile(context);

    if (!isMobile && !_isAuthenticated) {
      return POSSplashScreen(
        onPinSuccess: _onPinSuccess,
      );
    }

    // For mobile or authenticated tablet/desktop, show POS view
    if (isMobile || _isAuthenticated) {
      return PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          PointOfSaleView(onNavigateToBalance: _navigateToBalance),
          BalanceView(onBack: _navigateBackToPOS),
        ],
      );
    }

    // Fallback - should not reach here
    return POSSplashScreen(
      onPinSuccess: _onPinSuccess,
    );
  }
}

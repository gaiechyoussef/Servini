import 'package:flutter/material.dart';

enum AuthDrawerType {
  login,
  signup,
  resetPassword,
  tabletForgotPasswordOtp,
  newPassword,
}

class AuthDrawer extends StatelessWidget {
  final AuthDrawerType type;
  final Widget child;
  final VoidCallback? onClose;
  final bool isVisible;

  const AuthDrawer({
    super.key,
    required this.type,
    required this.child,
    this.onClose,
    this.isVisible = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();
    final screenWidth = MediaQuery.of(context).size.width;
    final drawerWidth =
        type == AuthDrawerType.signup ? screenWidth : screenWidth * 0.5;

    return Drawer(
      width: drawerWidth,
      child: child,
    );
  }
}

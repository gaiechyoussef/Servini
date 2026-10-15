import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

enum SnackBarType { success, error, warning }

extension ExtensionsOnSnackbarType on SnackBarType {
  Color getColor() {
    switch (this) {
      case SnackBarType.success:
        return const Color(0xFF27B15F);
      case SnackBarType.error:
        return AppColors.redC71026;
      case SnackBarType.warning:
        return Colors.grey.shade300;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/enums/snack_bar_type.dart';
import 'package:srp/core/widgets/custom_snack_bar_widget.dart';

OverlayEntry? showSnackBar({
  BuildContext? context, // Now optional
  required String? message,
  required SnackBarType type,
  bool isCloseDisabled = false,
  bool isSnackBarAutoDisappear = true,
  int durationToRemoveSnackBar = 4,
}) {
  // Get context from navigator key if not provided
  final BuildContext? targetContext = context ?? navigatorKey.currentContext;

  if (targetContext == null) return null;

  OverlayEntry? overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (BuildContext overlayContext) {
      return Positioned(
        top: 64,
        left: MediaQuery.of(targetContext).size.width * 0.064,
        right: MediaQuery.of(targetContext).size.width * 0.064,
        child: Material(
          color: Colors.transparent,
          child: CustomSnackbarWidget(
            type: type,
            message: message,
            onClose: () {
              overlayEntry?.remove();
              overlayEntry = null;
            },
            isCloseDisabled: isCloseDisabled,
          ),
        ),
      );
    },
  );

  Overlay.of(targetContext).insert(overlayEntry!);

  if (isSnackBarAutoDisappear) {
    Future<void>.delayed(
      Duration(seconds: durationToRemoveSnackBar),
      () {
        overlayEntry?.remove();
        overlayEntry = null;
      },
    );
  }

  return overlayEntry;
}

// 3. Optional: Create a convenience class for managing snackbars
class SnackBarService {
  static OverlayEntry? _currentOverlay;

  static void show({
    required String message,
    required SnackBarType type,
    bool isCloseDisabled = false,
    bool isSnackBarAutoDisappear = true,
    int durationToRemoveSnackBar = 4,
  }) {
    // Dismiss any existing snackbar
    dismiss();

    _currentOverlay = showSnackBar(
      message: message,
      type: type,
      isCloseDisabled: isCloseDisabled,
      isSnackBarAutoDisappear: isSnackBarAutoDisappear,
      durationToRemoveSnackBar: durationToRemoveSnackBar,
    );
  }

  static void dismiss() {
    _currentOverlay?.remove();
    _currentOverlay = null;
  }
}

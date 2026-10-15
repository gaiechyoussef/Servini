import 'package:flutter/material.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AddReservationButtonMobile extends StatelessWidget {
  final VoidCallback onPressed;

  const AddReservationButtonMobile({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.allOffsetRegularPadding,
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          label: Text(
            Localized.of(context).add_reservation,
          ),
          icon: const ThemedSvg(AppImages.addIconPath),
          onPressed: onPressed,
        ),
      ),
    );
  }
}

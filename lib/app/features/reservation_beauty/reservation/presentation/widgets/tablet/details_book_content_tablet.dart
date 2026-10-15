import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookContentTabletEst extends StatelessWidget {
  const DetailsBookContentTabletEst({
    super.key,
    required this.booking,
    required this.onEdit,
  });

  final BookingEst booking;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.allOffsetLargePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DetailsBookHeaderTabletEst(booking: booking),
          32.h.verticalSpace,
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DetailsBookDetailsGridTabletEst(booking: booking),
                  32.h.verticalSpace,
                  const DetailsBookPhotosTabletEst(),
                  32.h.verticalSpace,
                  DetailsBookNotesTabletEst(
                    specialRequest: booking.specialRequest,
                    internalNote: booking.specialRequest,
                  ),
                  32.h.verticalSpace,
                  DetailsBookServicesTableTabletEst(booking: booking),
                  32.h.verticalSpace,
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: 150.w,
                      height: 40.h,
                      child: OutlinedButton.icon(
                        onPressed: onEdit,
                        label: Text(Localized.of(context).edit),
                        icon: const SizedBox(
                          width: 16,
                          height: 16,
                          child: ThemedSvg(AppImages.editIconPath),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

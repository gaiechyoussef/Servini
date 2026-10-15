import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookContentMobileEst extends StatelessWidget {
  const DetailsBookContentMobileEst({
    super.key,
    required this.booking,
    required this.onEdit,
  });

  final BookingEst booking;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppPaddings.allOffsetRegularPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DetailsBookHeaderMobileEst(booking: booking),
          20.h.verticalSpace,
          DetailsBookDetailsListMobileEst(booking: booking),
          20.h.verticalSpace,
          DetailsBookNoteCardMobileEst(
            title: Localized.of(context).special_request,
            value: booking.specialRequest,
          ),
          16.h.verticalSpace,
          DetailsBookNoteCardMobileEst(
            title: Localized.of(context).add_internal_note,
            value: booking.specialRequest,
          ),
          20.h.verticalSpace,
          const DetailsBookPhotosSectionMobileEst(),
          20.h.verticalSpace,
          DetailsBookServicesSectionMobileEst(booking: booking),
          32.h.verticalSpace,
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onEdit,
              label: Text(Localized.of(context).edit),
              icon: const SizedBox(
                width: 16,
                height: 16,
                child: ThemedSvg(AppImages.editIconPath),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50.h),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookParticipantsTablet extends StatelessWidget {
  final Booking booking;
  final VoidCallback onEdit;

  const DetailsBookParticipantsTablet({
    super.key,
    required this.booking,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final participants = booking.participants;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).participants,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        22.h.verticalSpace,
        participants.isNotEmpty
            ? Wrap(
                spacing: 16,
                runSpacing: 12,
                children: participants.map((participant) {
                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 28.r,
                        backgroundColor: AppColors.greyF9F9FA,
                        child: Text(
                          participant.isNotEmpty
                              ? participant[0].toUpperCase()
                              : '?',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      6.h.verticalSpace,
                      Text(
                        participant,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ],
                  );
                }).toList(),
              )
            : Text(Localized.of(context).no_participants,
                style: Theme.of(context).textTheme.displayMedium),
        34.h.verticalSpace,
        Container(
          alignment: Alignment.centerRight,
          padding: AppPaddings.allOffsetMediumPadding,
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
                )),
          ),
        ),
      ],
    );
  }
}

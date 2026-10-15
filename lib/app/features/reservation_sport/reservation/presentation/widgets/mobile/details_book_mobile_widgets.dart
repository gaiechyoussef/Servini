import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookHeaderMobileSport extends StatelessWidget {
  const DetailsBookHeaderMobileSport({super.key, required this.booking});

  final BookingSport booking;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        color: AppColors.transparentColor,
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(
          color: AppColors.greyD0D0D0,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundColor: AppColors.greyD0D0D0,
            child: const Icon(Icons.person, color: AppColors.whiteColor),
          ),
          12.w.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.name,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                8.h.verticalSpace,
                Text(
                  '${booking.phone}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Container(
            padding: AppPaddings.allOffsetSmallPadding,
            decoration: BoxDecoration(
              color: booking.statusColor,
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Text(
              booking.status,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailsGroupContainer extends StatelessWidget {
  const DetailsGroupContainer({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        color: AppColors.transparentColor,
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(
          color: AppColors.greyD0D0D0,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1) 12.h.verticalSpace,
          ],
        ],
      ),
    );
  }
}

class DetailTile extends StatelessWidget {
  const DetailTile({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        6.h.verticalSpace,
        Container(
          width: double.infinity,
          padding: AppPaddings.allOffsetSmallPadding,
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.mediumBorderRadius,
            border: Border.all(color: AppColors.greyD0D0D0, width: 1),
          ),
          child: Text(
            value.isEmpty ? '-' : value,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
      ],
    );
  }
}

class DetailsBookParticipantsMobileSport extends StatelessWidget {
  const DetailsBookParticipantsMobileSport({super.key, required this.booking});

  final BookingSport booking;

  @override
  Widget build(BuildContext context) {
    final participants = booking.participantsList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).participants,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        16.h.verticalSpace,
        participants.isNotEmpty
            ? Wrap(
                spacing: 12.w,
                runSpacing: 12.h,
                children: participants.map((participant) {
                  final initial = participant.isNotEmpty
                      ? participant[0].toUpperCase()
                      : '?';
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 24.r,
                        backgroundColor: AppColors.greyF9F9FA,
                        child: Text(
                          initial,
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
            : Text(
                Localized.of(context).no_participants,
                style: Theme.of(context).textTheme.displayMedium,
              ),
      ],
    );
  }
}

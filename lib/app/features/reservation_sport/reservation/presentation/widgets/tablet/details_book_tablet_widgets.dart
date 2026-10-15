import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookHeaderTabletSport extends StatelessWidget {
  const DetailsBookHeaderTabletSport({super.key, required this.booking});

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
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                12.h.verticalSpace,
                Text(
                  '${booking.phone}',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
          ),
          16.w.horizontalSpace,
          Container(
            padding: AppPaddings.allOffsetMediumPadding,
            decoration: BoxDecoration(
              color: booking.statusColor,
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Text(
              booking.status,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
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

class DetailsBookDetailsGridTabletSport extends StatelessWidget {
  const DetailsBookDetailsGridTabletSport({super.key, required this.booking});

  final BookingSport booking;

  @override
  Widget build(BuildContext context) {
    final dateText = DateFormat('dd/MM/yyyy').format(booking.date);

    return Column(
      children: [
        _buildDetailRow([
          _buildDetailItem(
              context, Localized.of(context).client_name, booking.name),
          _buildDetailItem(
              context, Localized.of(context).phone_number, booking.phone),
          _buildDetailItem(context, Localized.of(context).pick_date, dateText),
        ]),
        24.h.verticalSpace,
        _buildDetailRow([
          _buildDetailItem(
            context,
            Localized.of(context).start_end_time,
            '${booking.formattedStartEnd} (${booking.formattedDuration})',
          ),
          _buildDetailItem(
              context, Localized.of(context).selected_terrain, booking.terrain),
          _buildDetailItem(
              context, Localized.of(context).participants, booking.participants),
        ]),
        24.h.verticalSpace,
        _buildDetailRow([
          _buildDetailItem(
              context, Localized.of(context).paid, '${booking.paid}'),
          _buildDetailItem(
              context, Localized.of(context).total, '${booking.total} DT'),
          _buildDetailItem(
              context, Localized.of(context).avance, '${booking.advance} DT'),
        ]),
        24.h.verticalSpace,
        _buildDetailRow([
          _buildDetailItem(
              context, Localized.of(context).rest, '${booking.rest} DT'),
          const SizedBox(),
          const SizedBox(),
        ]),
      ],
    );
  }

  Widget _buildDetailRow(List<Widget> children) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < children.length; i++) ...[
          Expanded(child: children[i]),
          if (i < children.length - 1) 24.w.horizontalSpace,
        ],
      ],
    );
  }

  Widget _buildDetailItem(BuildContext context, String label, dynamic value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.displayMedium),
        8.h.verticalSpace,
        Container(
          constraints: BoxConstraints(minHeight: 40.h),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              value == null
                  ? '-'
                  : value is String
                      ? (value.isNotEmpty ? value : '-')
                      : value.toString(),
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
        ),
      ],
    );
  }
}

class DetailsBookParticipantsTabletSport extends StatelessWidget {
  const DetailsBookParticipantsTabletSport({
    super.key,
    required this.booking,
    required this.onEdit,
  });

  final BookingSport booking;
  final VoidCallback onEdit;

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
            : Text(
                Localized.of(context).no_participants,
                style: Theme.of(context).textTheme.displayMedium,
              ),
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
              ),
            ),
          ),
        ),
      ],
    );
  }
}


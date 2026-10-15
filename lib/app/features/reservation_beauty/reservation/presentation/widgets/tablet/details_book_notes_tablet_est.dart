import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookNotesTabletEst extends StatelessWidget {
  final String specialRequest;
  final String internalNote;

  const DetailsBookNotesTabletEst({
    super.key,
    required this.specialRequest,
    required this.internalNote,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _NoteCard(
            title: Localized.of(context).special_request,
            value: specialRequest,
          ),
        ),
        24.w.horizontalSpace,
        Expanded(
          child: _NoteCard(
            title: Localized.of(context).add_internal_note,
            value: internalNote,
          ),
        ),
      ],
    );
  }
}

class _NoteCard extends StatelessWidget {
  final String title;
  final String value;

  const _NoteCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(color: AppColors.greyD0D0D0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodySmall),
          8.h.verticalSpace,
          Text(
            value.isNotEmpty ? value : '-',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
          ),
        ],
      ),
    );
  }
}


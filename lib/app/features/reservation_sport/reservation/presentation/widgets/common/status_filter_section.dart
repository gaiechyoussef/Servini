import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class StatusFilterSectionSport extends StatelessWidget {
  final int totalCount;
  final List<String> selectedStatuses;
  final VoidCallback onResetFilters;

  const StatusFilterSectionSport({
    super.key,
    required this.totalCount,
    required this.selectedStatuses,
    required this.onResetFilters,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 4.w,
      children: [
        _AllStatusChip(
          count: totalCount,
          onTap: onResetFilters,
        ),
        ...ReservationStatus.values.map((status) {
          return _StatusChip(
            status: status,
            isSelected: selectedStatuses.contains(status.getStatusText()),
          );
        }),
      ],
    );
  }
}

class _AllStatusChip extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const _AllStatusChip({
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppBorderRadius.smallBorderRadius,
      child: Container(
        padding: AppPaddings.allOffsetSmallPadding,
        decoration: const BoxDecoration(
          color: AppColors.redC71026,
          borderRadius: AppBorderRadius.mediumBorderRadius,
        ),
        child: Text(
          '($count) ${Localized.of(context).all}',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.whiteColor,
              ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final ReservationStatus status;
  final bool isSelected;

  const _StatusChip({
    required this.status,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return StatusChipSportWidget(
      status: status,
      isSelected: isSelected,
      onTap: () => _handleStatusTap(context),
    );
  }

  void _handleStatusTap(BuildContext context) {
    final bloc = context.read<SportReservationListBloc>();
    final state = bloc.state;

    if (state is! SportReservationLoaded) return;

    final statusText = status.getStatusText();
    final newSelectedStatuses = List<String>.from(state.selectedStatuses);

    if (isSelected) {
      newSelectedStatuses.remove(statusText);
    } else {
      newSelectedStatuses.add(statusText);
    }

    bloc.add(FilterSportReservation(status: newSelectedStatuses));
  }
}


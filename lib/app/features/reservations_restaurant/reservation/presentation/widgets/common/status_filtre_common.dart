import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class StatusFilterSection extends StatelessWidget {
  final int totalCount;
  final List<String> selectedStatuses;
  final VoidCallback onResetFilters;

  const StatusFilterSection({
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
    return StatusChipWidget(
      status: status,
      isSelected: isSelected,
      onTap: () => _handleStatusTap(context),
    );
  }

  void _handleStatusTap(BuildContext context) {
    final bloc = context.read<ReservationListBloc>();
    final state = bloc.state;

    if (state is! ReservationListLoaded) return;

    final statusText = status.getStatusText();
    final newSelectedStatuses = List<String>.from(state.selectedStatuses);

    if (isSelected) {
      newSelectedStatuses.remove(statusText);
    } else {
      newSelectedStatuses.add(statusText);
    }

    bloc.add(FilterReservation(status: newSelectedStatuses));
  }
}

class StatusMenuFiltreWidget extends StatefulWidget {
  final void Function(List<ReservationStatus>) onSelectionChanged;
  final List<ReservationStatus> selectedStatuses;

  const StatusMenuFiltreWidget({
    Key? key,
    required this.onSelectionChanged,
    this.selectedStatuses = const [],
  }) : super(key: key);

  @override
  State<StatusMenuFiltreWidget> createState() => _StatusMenuFiltreWidgetState();
}

class _StatusMenuFiltreWidgetState extends State<StatusMenuFiltreWidget> {
  late Set<ReservationStatus> selectedStatuses;

  @override
  void initState() {
    super.initState();
    selectedStatuses = Set.from(widget.selectedStatuses);
  }

  @override
  void didUpdateWidget(StatusMenuFiltreWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedStatuses != widget.selectedStatuses) {
      setState(() {
        selectedStatuses = Set.from(widget.selectedStatuses);
      });
    }
  }

  void _toggleStatus(ReservationStatus status) {
    setState(() {
      if (selectedStatuses.contains(status)) {
        selectedStatuses.remove(status);
      } else {
        selectedStatuses.add(status);
      }
      widget.onSelectionChanged(selectedStatuses.toList());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 7.h,
      runSpacing: 7.h,
      children: ReservationStatus.values.map((status) {
        final isSelected = selectedStatuses.contains(status);
        return StatusChip(
          status: status,
          isSelected: isSelected,
          onTap: () => _toggleStatus(status),
        );
      }).toList(),
    );
  }
}

class StatusChip extends StatelessWidget {
  final ReservationStatus status;
  final bool isSelected;
  final VoidCallback onTap;

  const StatusChip({
    Key? key,
    required this.status,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final statusColor = status.getStatusColor();
    final statusText = status.getStatusText();

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.allOffsetSmallPadding,
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.regularBorderRadius,
          border: Border.all(
              color: isSelected ? statusColor : AppColors.greyD0D0D0,
              width: 2.r),
          color: isSelected ? statusColor : AppColors.whiteF1F1F1,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
                width: 20.w, height: 20.h, child: status.getStatusIconBlack()),
            6.h.horizontalSpace,
            Text(statusText,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.black080D1C,
                    fontSize: 13.sp)),
          ],
        ),
      ),
    );
  }
}

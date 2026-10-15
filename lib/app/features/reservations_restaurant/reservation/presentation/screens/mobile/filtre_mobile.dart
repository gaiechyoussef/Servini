import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class FiltreMobileWidget extends StatefulWidget {
  final Function(bool)? onCustomSelectionChanged;

  const FiltreMobileWidget({super.key, this.onCustomSelectionChanged});

  @override
  State<FiltreMobileWidget> createState() => _FiltreMobileWidgetState();
}

class _FiltreMobileWidgetState extends State<FiltreMobileWidget> {
  List<ReservationStatus> selectedStatuses = [];
  bool showStatusFilter = false;
  bool showDateFilter = false;
  late DateFilterHelper dateFilterHelper;

  Function(bool)? get onCustomSelectionChanged =>
      widget.onCustomSelectionChanged;

  void selectAllStatuses() {
    setState(() {
      if (selectedStatuses.length == ReservationStatus.values.length) {
        selectedStatuses = [];
      } else {
        selectedStatuses = List.from(ReservationStatus.values);
        showStatusFilter = true;
      }
    });
  }

  void resetFilters() {
    setState(() {
      selectedStatuses = [];
      showStatusFilter = false;
      showDateFilter = false;
      dateFilterHelper.reset();
    });
  }

  void updateSelectedStatuses(List<ReservationStatus> statuses) {
    setState(() {
      selectedStatuses = statuses;
    });
  }

  @override
  void initState() {
    super.initState();
    dateFilterHelper = DateFilterHelper();
    showDateFilter = false;
  }

  @override
  void dispose() {
    dateFilterHelper.dispose();
    super.dispose();
  }

  void toggleStatusFilter() {
    setState(() {
      showStatusFilter = !showStatusFilter;
      if (showStatusFilter) showDateFilter = true;
    });
  }

  void toggleDateFilter() {
    setState(() {
      showDateFilter = !showDateFilter;
      if (showDateFilter) showStatusFilter = false;
    });
  }

  void _applyAllFilters() {
    context.read<ReservationListBloc>().add(
          ApplyCombinedFilters(
            status: selectedStatuses.map((s) => s.getStatusText()).toList(),
            dateFilterType: dateFilterHelper.selectedFilter,
            customDateRange: dateFilterHelper.selectedDateRange,
          ),
        );
  }

  void _onDateFilterChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationListBloc, ReservationListState>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: AppBorderRadius.mediumBorderRadius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FiltreDragHandleMobile(),
              Padding(
                padding: AppPaddings.allOffsetRegularPadding,
                child: Column(
                  children: [
                    12.h.verticalSpace,
                    FiltreHeaderMobile(onReset: resetFilters),
                    12.h.verticalSpace,
                    const Divider(color: AppColors.grey616161),
                    StatusFilterSectionMobile(
                      showStatusFilter: showStatusFilter,
                      selectedStatuses: selectedStatuses,
                      onToggle: toggleStatusFilter,
                      onSelectAll: selectAllStatuses,
                      onSelectionChanged: updateSelectedStatuses,
                    ),
                    12.h.verticalSpace,
                    const Divider(color: AppColors.grey616161),
                    DateFilterSectionMobile(
                      showDateFilter: showDateFilter,
                      onToggle: toggleDateFilter,
                      onResetAll: () {
                        setState(() {
                          dateFilterHelper.reset();
                        });
                      },
                      dateFilterHelper: dateFilterHelper,
                      onDateFilterChanged: _onDateFilterChanged,
                    ),
                    24.h.verticalSpace,
                    ShowResultsButtonMobile(
                      onPressed: () {
                        _applyAllFilters();
                        Navigator.pop(context);
                      },
                    ),
                    20.h.verticalSpace,
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

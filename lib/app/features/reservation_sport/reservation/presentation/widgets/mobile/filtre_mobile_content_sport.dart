import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/paddings/app_paddings.dart';

class ReservationSportFilterMobileContent extends StatefulWidget {
  const ReservationSportFilterMobileContent({super.key});

  @override
  State<ReservationSportFilterMobileContent> createState() =>
      _ReservationSportFilterMobileContentState();
}

class _ReservationSportFilterMobileContentState
    extends State<ReservationSportFilterMobileContent> {
  List<String> selectedStatuses = [];
  bool showStatusFilter = false;
  bool showDateFilter = false;
  late DateFilterHelper dateFilterHelper;

  @override
  void initState() {
    super.initState();
    dateFilterHelper = DateFilterHelper();
    final blocState = context.read<SportReservationListBloc>().state;
    if (blocState is SportReservationLoaded) {
      selectedStatuses = List<String>.from(blocState.selectedStatuses);
      dateFilterHelper.selectFilter(blocState.dateFilterType);
      if (blocState.dateFilterType == DateFilterType.custom &&
          blocState.customDateRange != null) {
        _prefillCustomDates(blocState.customDateRange!);
      }
    }
  }

  @override
  void dispose() {
    dateFilterHelper.dispose();
    super.dispose();
  }

  void _prefillCustomDates(DateTimeRange range) {
    if (!dateFilterHelper.showCustomDateInputs) {
      dateFilterHelper.toggleCustomDateInputs();
    }
    dateFilterHelper.updateDate(range.start, true);
    dateFilterHelper.updateDate(range.end, false);
  }

  void selectAllStatuses() {
    final allStatusTexts = ReservationStatus.values
        .map((status) => status.getStatusText())
        .toList();

    setState(() {
      if (selectedStatuses.length == allStatusTexts.length) {
        selectedStatuses = [];
      } else {
        selectedStatuses = allStatusTexts;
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

    context.read<SportReservationListBloc>().add(const ResetSportFilters());
  }

  void _toggleStatusFilter() {
    setState(() {
      showStatusFilter = !showStatusFilter;
      if (showStatusFilter) showDateFilter = false;
    });
  }

  void _toggleDateFilter() {
    setState(() {
      showDateFilter = !showDateFilter;
      if (showDateFilter) showStatusFilter = false;
    });
  }

  void _toggleStatusSelection(String statusText) {
    setState(() {
      if (selectedStatuses.contains(statusText)) {
        selectedStatuses.remove(statusText);
      } else {
        selectedStatuses.add(statusText);
      }
    });
  }

  void _applyAllFilters() {
    context.read<SportReservationListBloc>().add(
          ApplySportCombinedFilters(
            status: selectedStatuses,
            dateFilterType: dateFilterHelper.selectedFilter,
            customDateRange: dateFilterHelper.selectedDateRange,
          ),
        );
  }

  void _onDateFilterChanged() {
    setState(() {});
  }

  void _applyAndClose() {
    _applyAllFilters();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SportReservationListBloc, SportReservationState>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FiltreDragHandleMobileSport(),
              Padding(
                padding: AppPaddings.allOffsetRegularPadding,
                child: Column(
                  children: [
                    12.h.verticalSpace,
                    FiltreHeaderMobileSport(onReset: resetFilters),
                    12.h.verticalSpace,
                    const Divider(),
                    StatusFilterSectionMobileSport(
                      showStatusFilter: showStatusFilter,
                      selectedStatuses: selectedStatuses,
                      onToggle: _toggleStatusFilter,
                      onSelectAll: selectAllStatuses,
                      onStatusToggled: _toggleStatusSelection,
                    ),
                    12.h.verticalSpace,
                    const Divider(),
                    DateFilterSectionMobileSport(
                      showDateFilter: showDateFilter,
                      onToggle: _toggleDateFilter,
                      onResetAll: () {
                        setState(() {
                          dateFilterHelper.reset();
                        });
                      },
                      dateFilterHelper: dateFilterHelper,
                      onDateFilterChanged: _onDateFilterChanged,
                    ),
                    30.h.verticalSpace,
                    ShowResultsButtonMobileSport(
                      onPressed: _applyAndClose,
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

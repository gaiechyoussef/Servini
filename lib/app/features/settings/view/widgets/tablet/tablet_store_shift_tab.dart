import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_state.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/time_field.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class TabletStoreShiftTab extends StatelessWidget {
  const TabletStoreShiftTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<StoreManagementBloc>(),
      child: BlocConsumer<StoreManagementBloc, StoreManagementState>(
        listener: (context, state) {},
        builder: (context, state) {
          final storeManagementBloc = context.read<StoreManagementBloc>();
          if (state is! BusinessHoursState) {
            return const Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 343.w,
                  child: InputTextField(
                    controller: storeManagementBloc
                        .numberOfShiftsPerDayTextEditingController,
                    focusNode:
                        storeManagementBloc.numberOfShiftsPerDayFocusNode,
                    hintText: Localized.of(context).number_of_shifts_per_day,
                    keyboardType: TextInputType.number,
                    label: Localized.of(context).number_of_shifts_per_day,
                    onChanged: (value) {
                      final shifts = int.tryParse(value);
                      if (shifts != null && shifts > 0 && shifts <= 10) {
                        context
                            .read<StoreManagementBloc>()
                            .add(UpdateNumberOfShiftsEvent(shifts));
                      }
                    },
                  ),
                ),
                if (state.hoursPerDay) ...[
                  SizedBox(height: 12.h),
                  _buildDailyHoursTable(context, state),
                  SizedBox(height: 12.h),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDailyHoursTable(BuildContext context, BusinessHoursState state) {
    // Build dynamic column headers - one column per shift
    final List<String> headers = [Localized.of(context).day];

    for (int i = 0; i < state.numberOfShifts; i++) {
      headers.add('${Localized.of(context).shift} ${i + 1}');
    }

    // Build dynamic column widths - one column per shift (not two)
    final Map<int, TableColumnWidth> columnWidths = {
      0: FixedColumnWidth(180.w),
    };

    for (int i = 1; i <= state.numberOfShifts; i++) {
      columnWidths[i] = FixedColumnWidth(394.w); // Full width for both times
    }

    return DataTableWidget(
      tableActions: headers,
      columnWidths: columnWidths,
      items: state.dayToggles.entries.map((entry) {
        final day = entry.key;
        final isEnabled = entry.value;

        final List<Widget> rowChildren = [
          _buildDayToggleCell(context, day, isEnabled),
        ];

        // Add one column per shift containing both From and To times
        for (int shiftIndex = 0;
            shiftIndex < state.numberOfShifts;
            shiftIndex++) {
          final fromTime = state.shiftFromTimes[day]?[shiftIndex] ??
              TimeOfDay(hour: 8 + (shiftIndex * 4).clamp(0, 20), minute: 0);
          final toTime = state.shiftToTimes[day]?[shiftIndex] ??
              TimeOfDay(hour: (12 + (shiftIndex * 4)).clamp(0, 23), minute: 0);

          rowChildren.add(
            _buildShiftCell(
              context,
              state,
              day,
              shiftIndex,
              fromTime,
              toTime,
              isEnabled,
            ),
          );
        }
        return TableRow(children: rowChildren);
      }).toList(),
    );
  }

  Widget _buildShiftCell(
    BuildContext context,
    BusinessHoursState state,
    String day,
    int shiftIndex,
    TimeOfDay fromTime,
    TimeOfDay toTime,
    bool isEnabled,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: Row(
        children: [
          Expanded(
            child: _buildShiftTimeFieldCell(
              context,
              fromTime,
              isFrom: true,
              day: day,
              shiftIndex: shiftIndex,
              isActive: state.activeTimeField == '${day}_${shiftIndex}_from',
              isEnabled: isEnabled,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: _buildShiftTimeFieldCell(
              context,
              toTime,
              isFrom: false,
              day: day,
              shiftIndex: shiftIndex,
              isActive: state.activeTimeField == '${day}_${shiftIndex}_to',
              isEnabled: isEnabled,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShiftTimeFieldCell(
    BuildContext context,
    TimeOfDay time, {
    required bool isFrom,
    required String day,
    required int shiftIndex,
    required bool isActive,
    required bool isEnabled,
  }) {
    final bloc = context.read<StoreManagementBloc>();
    final fieldKey = '${day}_${shiftIndex}_${isFrom ? 'from' : 'to'}';

    // Ensure the GlobalKey exists for this field and is unique
    if (!bloc.timeFieldKeys.containsKey(fieldKey)) {
      bloc.timeFieldKeys[fieldKey] = GlobalKey(debugLabel: fieldKey);
    }

    // Get the GlobalKey for this specific field
    final globalKey = bloc.timeFieldKeys[fieldKey]!;

    return Opacity(
      opacity: isEnabled ? 1.0 : 0.5,
      child: TimeField(
        key: ValueKey(fieldKey),
        globalKey: globalKey,
        time: time,
        isFrom: isFrom,
        day: day,
        shiftIndex: shiftIndex,
        onTap: isEnabled
            ? (key, passedGlobalKey) {
                if (isActive) {
                  bloc.add(const SetActiveTimeFieldEvent(null));
                  return;
                }
                bloc.add(SetActiveTimeFieldEvent(fieldKey));
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  bloc.add(ShowTimePickerEvent(
                    context: context,
                    time: time,
                    isFrom: isFrom,
                    day: day,
                    fieldKey: fieldKey,
                    fieldGlobalKey: globalKey,
                    shiftIndex: shiftIndex,
                  ));
                });
              }
            : null,
        timeFieldKeys: bloc.timeFieldKeys,
      ),
    );
  }

  Widget _buildDayToggleCell(BuildContext context, String day, bool isEnabled) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: Row(
        children: [
          AppSwitchWidget(
            isActive: isEnabled,
            switchValueUpdated: (value) => context
                .read<StoreManagementBloc>()
                .add(ToggleDayEvent(day, value)),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Text(
              day,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        ],
      ),
    );
  }
}

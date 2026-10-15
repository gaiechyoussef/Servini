import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';

class DataTableWidget extends StatelessWidget {
  const DataTableWidget({
    this.tableActions,
    required this.items,
    this.columnWidths,
    this.footer,
    this.actionsRowBgColor,
    super.key,
  });

  final List<String>? tableActions;
  final List<TableRow> items;
  final Map<int, TableColumnWidth>? columnWidths;
  final Widget? footer;
  final Color? actionsRowBgColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Table(
          border: TableBorder.all(
              color: context.read<MainAppBloc>().state.isDarkMode
                  ? AppColors.grey676767
                  : AppColors.greyDCDCDC,
              width: 2),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          columnWidths: columnWidths,
          defaultColumnWidth: const FlexColumnWidth(1.0),
          children: [
            if (tableActions?.isNotEmpty ?? false)
              TableRow(
                decoration: BoxDecoration(
                  color: actionsRowBgColor,
                ),
                children: (tableActions ?? [])
                    .map(
                      (e) => TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 14.5.h),
                          child: Text(
                            e,
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge
                                ?.copyWith(fontSize: 14.sp),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ...items,
          ],
        ),
        if (footer != null) footer!,
      ],
    );
  }
}

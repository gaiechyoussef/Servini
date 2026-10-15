import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_state.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_event.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/generated/l10n.dart';

class TaxesSection extends StatelessWidget {
  const TaxesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GeneralConfigBloc, GeneralConfigState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Localized.of(context).taxes,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.black1C1C1C,
                  ),
            ),
            SizedBox(height: 20.h),
            DataTableWidget(
              tableActions: [
                Localized.of(context).tax_name,
                Localized.of(context).rate,
                Localized.of(context).active,
                Localized.of(context).action
              ],
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(1),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
              },
              items: state.taxes
                  .asMap()
                  .entries
                  .map((entry) => TableRow(
                        children: [
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(12.r),
                              child: Text(
                                entry.value.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        color: AppColors.blue64748B,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(12.r),
                              child: Text(
                                entry.value.rate,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        color: AppColors.blue64748B,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(12.r),
                              child: Center(
                                child: AppSwitchWidget(
                                  isActive: entry.value.isActive,
                                  switchValueUpdated: (value) {
                                    context.read<GeneralConfigBloc>().add(
                                          ToggleTax(
                                              index: entry.key,
                                              isActive: value),
                                        );
                                  },
                                ),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(12.r),
                              child: Center(
                                child: OutlinedButton.icon(
                                  onPressed: () {},
                                  label: Text(Localized.of(context).edit,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: AppColors.black0A0A0A,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14.sp,
                                          )),
                                  icon: Icon(
                                    Icons.edit_outlined,
                                    size: 14.sp,
                                    color: AppColors.black0A0A0A,
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                        color: AppColors.black0A0A0A),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.r),
                                    ),
                                    backgroundColor: AppColors.whiteColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ))
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

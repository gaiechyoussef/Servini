import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/bloc/pos_management/pos_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/pos_management/pos_management_state.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class TabletPosManagementView extends StatelessWidget {
  const TabletPosManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PosManagementBloc>(),
      child: BlocConsumer<PosManagementBloc, PosManagementState>(
        listener: (context, state) {},
        builder: (context, state) {
          final posManagementBloc = context.read<PosManagementBloc>();
          return Scaffold(
            body: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      Localized.of(context).pos_registers_table,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    SizedBox(
                      width: 250.w,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text(
                          Localized.of(context).save,
                        ),
                      ),
                    ),
                  ],
                ),
                14.h.verticalSpace,
                InputTextField(
                  controller:
                      posManagementBloc.posRegisterNumberTextEditingController,
                  focusNode: posManagementBloc.posRegisterNumberFocusNode,
                  hintText: Localized.of(context).number_of_register,
                  keyboardType: TextInputType.text,
                  label: emptyString,
                ),
                26.h.verticalSpace,
                DataTableWidget(
                  tableActions: [
                    Localized.of(context).active,
                    Localized.of(context).register_name,
                    Localized.of(context).ssid,
                    Localized.of(context).location,
                    Localized.of(context).allowed_payments,
                    Localized.of(context).cash_drawer,
                    Localized.of(context).action
                  ],
                  columnWidths: const {
                    0: FlexColumnWidth(2),
                    1: FlexColumnWidth(1),
                    2: FlexColumnWidth(1),
                    3: FlexColumnWidth(1),
                  },
                  items: const [],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

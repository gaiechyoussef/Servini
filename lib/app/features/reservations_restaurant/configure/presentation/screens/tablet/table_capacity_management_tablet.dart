import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class TableCapacityManagement extends StatefulWidget {
  const TableCapacityManagement({
    super.key,
  });

  @override
  State<TableCapacityManagement> createState() =>
      _TableCapacityManagementState();
}

class _TableCapacityManagementState extends State<TableCapacityManagement> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TableCapacityBloc(),
      child: BlocBuilder<TableCapacityBloc, TableCapacityState>(
        builder: (context, state) {
          final bloc = context.read<TableCapacityBloc>();

          return Container(
            padding: AppPaddings.allOffsetRegularPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TableCapacityAddZones(
                  onAddZone: () => bloc.add(AddZoneEvent()),
                ),
                16.h.verticalSpace,
                if (state.zones.isNotEmpty) ...[
                  TableCapacityZoneFields(
                    state: state,
                    bloc: bloc,
                  ),
                  16.h.verticalSpace,
                ],
                TableCapacitySelectZoneSection(
                  state: state,
                  bloc: bloc,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

}

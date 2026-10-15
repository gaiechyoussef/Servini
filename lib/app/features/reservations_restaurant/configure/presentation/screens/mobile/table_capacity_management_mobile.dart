// table_capacity_management_mobile.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class TableCapacityManagementMobilePage extends StatefulWidget {
  const TableCapacityManagementMobilePage({
    Key? key,
    required this.onBackToSidebar,
  }) : super(key: key);

  final VoidCallback onBackToSidebar;

  @override
  State<TableCapacityManagementMobilePage> createState() =>
      _TableCapacityManagementMobilePageState();
}

class _TableCapacityManagementMobilePageState
    extends State<TableCapacityManagementMobilePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TableCapacityBloc(),
      child: BlocBuilder<TableCapacityBloc, TableCapacityState>(
        builder: (context, state) {
          final bloc = context.read<TableCapacityBloc>();

          return Scaffold(
            body: Container(
              padding: AppPaddings.allOffsetMediumPadding,
              decoration: const BoxDecoration(
                color: AppColors.transparentColor,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TableCapacityAddZones(
                      onAddZone: () => bloc.add(AddZoneEvent()),
                    ),
                    20.h.verticalSpace,
                    if (state.zones.isNotEmpty) ...[
                      TableCapacityZoneFields(
                        state: state,
                        bloc: bloc,
                      ),
                      20.h.verticalSpace,
                    ],
                    const Divider(
                      color: AppColors.greyD0D0D0,
                      thickness: 1,
                    ),
                    20.h.verticalSpace,
                    TableCapacitySelectZoneSection(
                      state: state,
                      bloc: bloc,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

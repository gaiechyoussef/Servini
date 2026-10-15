import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_state.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_event.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_new_zone.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/enums/zone_status_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart' as di;

class ZoneManagementView extends StatefulWidget {
  const ZoneManagementView({super.key});

  @override
  State<ZoneManagementView> createState() => _ZoneManagementViewState();
}

class _ZoneManagementViewState extends State<ZoneManagementView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openAddCarreDrawer() {
    _scaffoldKey.currentState?.openEndDrawer();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ZoneManagementBloc(
        graphqlEndpoint: di.sl<String>(instanceName: 'graphqlEndpoint'),
      )..add(LoadZonesEvent()),
      child: BlocConsumer<ZoneManagementBloc, ZoneManagementState>(
        listener: (context, state) {
          if (state is ZonesLoadErrorState) {}
        },
        builder: (context, state) {
          final zoneBloc = context.read<ZoneManagementBloc>();

          return Scaffold(
            key: _scaffoldKey,
            endDrawer: TabletNewZone(
              bloc: zoneBloc,
              onZoneCreated: () {
                zoneBloc.add(LoadZonesEvent());
              },
            ),
            body: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(24.w),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                Localized.of(context).zones_list,
                                style:
                                    Theme.of(context).textTheme.headlineMedium,
                              ),
                            ),
                            SizedBox(
                              width: 213.w,
                              child: ElevatedButton.icon(
                                onPressed: _openAddCarreDrawer,
                                icon: Icon(
                                  Icons.add,
                                  color: AppColors.blackColor,
                                  size: 16.sp,
                                ),
                                label: Text(
                                  Localized.of(context).add_zone,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.h),
                        Expanded(
                          child: _buildZoneTable(context, state),
                        ),
                      ],
                    ),
                  ),
                ),
                24.h.verticalSpace,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildZoneTable(BuildContext context, ZoneManagementState state) {
    if (state is ZonesLoadingState) {
      return const SizedBox.shrink();
    }

    if (state is ZonesLoadErrorState) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: ${state.error}'),
            SizedBox(height: 16.h),
            ElevatedButton(
              onPressed: () {
                context.read<ZoneManagementBloc>().add(LoadZonesEvent());
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final zones = context.read<ZoneManagementBloc>().zones;

    if (zones.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.list_alt_rounded,
              size: 80,
            ),
            Text(
              Localized.of(context).no_zones_available,
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: DataTableWidget(
        columnWidths: {
          0: FixedColumnWidth(63.w),
          1: FixedColumnWidth(153.w),
          2: FixedColumnWidth(92.w),
          3: const FlexColumnWidth(),
          4: const FlexColumnWidth(),
          5: const FlexColumnWidth(),
          6: FixedColumnWidth(276.w),
          7: FixedColumnWidth(84.w),
          8: FixedColumnWidth(72.w)
        },
        tableActions: [
          emptyString,
          Localized.of(context).zone_name,
          Localized.of(context).image,
          Localized.of(context).description,
          Localized.of(context).tags,
          Localized.of(context).associated_roles,
          Localized.of(context).associated_employees,
          Localized.of(context).tables,
          Localized.of(context).action
        ],
        items: zones.map((zone) => _buildZoneRow(context, zone)).toList(),
      ),
    );
  }

  TableRow _buildZoneRow(BuildContext context, zone) {
    return TableRow(
      children: [
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: AppSwitchWidget(
              isActive: zone.status == ZoneStatusEnum.ACTIVE.name,
              switchValueUpdated: (val) {
                // Handle status toggle
              },
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              zone.name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: SizedBox(
              height: 40.h,
              child: zone.image != null
                  ? Image.network(
                      zone.image!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          AppImages.tabletBgImagePlaceHolder,
                          fit: BoxFit.contain,
                        );
                      },
                    )
                  : Image.asset(
                      AppImages.tabletBgImagePlaceHolder,
                      fit: BoxFit.contain,
                    ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              '-',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              '-',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              '-',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              '-',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              zone.tables.length.toString(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: PopupMenuButton<String>(
              icon: const ThemedSvg(AppImages.moreIconPath),
              onSelected: (value) {
                if (value == 'edit') {
                  // Load zone for edit
                  context.read<ZoneManagementBloc>().add(
                        LoadZoneForEditEvent(zone: zone),
                      );
                  // Open drawer
                  _scaffoldKey.currentState?.openEndDrawer();
                }
              },
              itemBuilder: (BuildContext context) => [
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(
                        Icons.edit_outlined,
                        size: 18.sp,
                        color: AppColors.black1C1C1C,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        Localized.of(context).edit,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.black1C1C1C,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

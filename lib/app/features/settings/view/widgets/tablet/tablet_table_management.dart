import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/settings/domain/entities/staff_entity_model.dart';
import 'package:srp/app/features/settings/view/bloc/table_management/table_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/table_management/table_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/table_management/table_management_state.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/dashed_container.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class TabletTableManagement extends StatefulWidget {
  const TabletTableManagement({super.key});

  @override
  State<TabletTableManagement> createState() => _TabletTableManagementState();
}

class _TabletTableManagementState extends State<TabletTableManagement> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TableManagementBloc(),
      child: BlocConsumer<TableManagementBloc, TableManagementState>(
        listener: (context, state) {},
        builder: (context, state) {
          final tableManagementBloc = context.read<TableManagementBloc>();
          return SingleChildScrollView(
            padding: EdgeInsets.all(8.r),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: AppBorderRadius.normalBorderRadius,
                border: Border.all(color: AppColors.blackE3E3E3, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Roof top',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontSize: 20.sp,
                                    color: AppColors.black525252,
                                  ),
                        ),
                        AppSwitchWidget(
                          isActive: true,
                          switchValueUpdated: (val) {},
                        ),
                      ],
                    ),
                    16.h.verticalSpace,
                    Text(
                      Localized.of(context).staff_for('Roof Top'),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.black525252,
                          ),
                    ),
                    14.h.verticalSpace,
                    SizedBox(
                      height: 104.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: state.staffs.length + 1,
                        itemBuilder: (context, index) {
                          if (index < state.staffs.length) {
                            final StaffEntityModel currentStaff =
                                state.staffs[index];
                            return Padding(
                              padding: EdgeInsets.only(right: 12.w),
                              child: Container(
                                width: 104.w,
                                height: 104.h,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.black525252,
                                    width: 2,
                                  ),
                                  borderRadius:
                                      AppBorderRadius.normalBorderRadius,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.network(
                                      currentStaff.staffImageUrl ?? emptyString,
                                      width: 32.w,
                                      height: 32.h,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Icon(
                                          Icons.person,
                                          size: 32.w,
                                          color: AppColors.black525252,
                                        );
                                      },
                                    ),
                                    5.h.verticalSpace,
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4.w),
                                      child: Text(
                                        currentStaff.staffFullName ??
                                            emptyString,
                                        maxLines: 2,
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(
                                              fontSize: 12.sp,
                                              color: AppColors.black525252,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          } else if (index == state.staffs.length) {
                            return Padding(
                              padding: EdgeInsets.only(right: 12.w),
                              child: Container(
                                width: 104.w,
                                height: 104.h,
                                decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  border: Border.all(
                                    color: AppColors.black525252,
                                    width: 2,
                                  ),
                                  borderRadius:
                                      AppBorderRadius.normalBorderRadius,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppImages.addIconPath,
                                    ),
                                    5.h.verticalSpace,
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4.w),
                                      child: Text(
                                        Localized.of(context).add_staff,
                                        maxLines: 2,
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(
                                              fontSize: 12.sp,
                                              color: AppColors.black525252,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                    20.h.verticalSpace,
                    DashedContainer(
                      width: MediaQuery.of(context).size.width,
                      child: Padding(
                        padding: EdgeInsets.all(34.h),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                margin: EdgeInsets.only(right: 20.w),
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    return Wrap(
                                      spacing: 20.w,
                                      runSpacing: 20.h,
                                      children: state.tables.map((tableEntity) {
                                        return SizedBox(
                                          width:
                                              (tableEntity.personsPerTable * 40)
                                                  .w,
                                          height: 68.h + 100.h,
                                          child: Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              Positioned(
                                                left: 25.w,
                                                top: 40.h,
                                                child: Column(
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        if (state
                                                            .selectionMode) {
                                                          tableManagementBloc
                                                              .add(
                                                            ToggleTableSelectionEvent(
                                                              tableName:
                                                                  tableEntity
                                                                      .tableName,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Container(
                                                        width: (tableEntity
                                                                    .personsPerTable *
                                                                30)
                                                            .w,
                                                        height: 68.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: AppColors
                                                              .greyD9D9D9,
                                                          borderRadius:
                                                              AppBorderRadius
                                                                  .normalBorderRadius,
                                                          border: Border.all(
                                                            color: tableEntity
                                                                    .isSelected
                                                                ? AppColors
                                                                    .primaryColor
                                                                : AppColors
                                                                    .transparentColor,
                                                            width: 2,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                horizontal: 4.0,
                                                              ).copyWith(
                                                                      top: 4),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  GestureDetector(
                                                                    onTap: () =>
                                                                        tableManagementBloc
                                                                            .add(
                                                                      IncrementTableChairsEvent(
                                                                        tableName:
                                                                            tableEntity.tableName,
                                                                      ),
                                                                    ),
                                                                    child: SvgPicture
                                                                        .asset(
                                                                      AppImages
                                                                          .addIconPath,
                                                                    ),
                                                                  ),
                                                                  GestureDetector(
                                                                    onTap: () {
                                                                      tableManagementBloc
                                                                          .add(
                                                                        DecrementTableChairsEvent(
                                                                          tableName:
                                                                              tableEntity.tableName,
                                                                        ),
                                                                      );
                                                                    },
                                                                    child: SvgPicture
                                                                        .asset(
                                                                      AppImages
                                                                          .minusIconPath,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            4.h.verticalSpace,
                                                            Center(
                                                              child: Text(
                                                                tableEntity
                                                                    .tableName,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              ...List.generate(
                                                  tableEntity.personsPerTable,
                                                  (index) {
                                                double chairWidth = 40.w;
                                                double chairHeight = 20.h;
                                                double tableWidth = (tableEntity
                                                            .personsPerTable *
                                                        30)
                                                    .w;
                                                double tableHeight = 68.h;
                                                double tableOffsetLeft = 25.w;
                                                double tableOffsetTop = 40.h;

                                                final positions =
                                                    tableManagementBloc
                                                        .calculateChairPositions(
                                                  personsPerTable: tableEntity
                                                      .personsPerTable,
                                                  chairWidth: chairWidth,
                                                  chairHeight: chairHeight,
                                                  tableWidth: tableWidth,
                                                  tableHeight: tableHeight,
                                                  tableOffsetLeft:
                                                      tableOffsetLeft,
                                                  tableOffsetTop:
                                                      tableOffsetTop,
                                                  spacing: 8.w,
                                                );

                                                final chairPosition =
                                                    positions[index];

                                                return Positioned(
                                                  left: chairPosition.left,
                                                  top: chairPosition.top,
                                                  child: Container(
                                                    width: chairPosition.width,
                                                    height:
                                                        chairPosition.height,
                                                    decoration: BoxDecoration(
                                                      color: context
                                                              .read<
                                                                  MainAppBloc>()
                                                              .state
                                                              .isDarkMode
                                                          ? AppColors.whiteColor
                                                          : AppColors
                                                              .blackColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        6.r,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }),
                                            ],
                                          ),
                                        );
                                      }).toList(),
                                    );
                                  },
                                ),
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () =>
                                      tableManagementBloc.add(AddTableEvent()),
                                  child: Container(
                                    width: 111.w,
                                    height: 50.h,
                                    decoration: const BoxDecoration(
                                      borderRadius:
                                          AppBorderRadius.normalBorderRadius,
                                      color: AppColors.greyD9D9D9,
                                    ),
                                    child: Center(
                                      child: SizedBox(
                                        width: 12.w,
                                        height: 12.h,
                                        child: SvgPicture.asset(
                                          AppImages.addIconPath,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                8.h.verticalSpace,
                                GestureDetector(
                                  onTap: () {
                                    final currentState =
                                        tableManagementBloc.state;
                                    if (currentState.selectionMode) {
                                      tableManagementBloc
                                          .add(ClearTableSelectionsEvent());
                                    }
                                    tableManagementBloc
                                        .add(ToggleSelectionModeEvent(
                                      isSelected: !currentState.selectionMode,
                                    ));
                                  },
                                  child: Container(
                                    width: 111.w,
                                    height: 50.h,
                                    decoration: const BoxDecoration(
                                      borderRadius:
                                          AppBorderRadius.normalBorderRadius,
                                      color: AppColors.greyD9D9D9,
                                    ),
                                    child: Center(
                                      child: SizedBox(
                                        width: 12.w,
                                        height: 12.h,
                                        child: SvgPicture.asset(
                                          AppImages.minusIconPath,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                8.h.verticalSpace,
                                if (state.selectionMode)
                                  SizedBox(
                                    width: 111.w,
                                    height: 50.h,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        if (tableManagementBloc
                                            .hasSelectedTables) {
                                          tableManagementBloc
                                              .add(RemoveSelectedTablesEvent());
                                        } else {
                                          tableManagementBloc
                                              .add(ToggleSelectionModeEvent(
                                            isSelected: false,
                                          ));
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.w),
                                      ),
                                      child: BlocBuilder<TableManagementBloc,
                                          TableManagementState>(
                                        builder: (context, state) {
                                          final bloc = context
                                              .read<TableManagementBloc>();
                                          return Text(
                                            bloc.hasSelectedTables
                                                ? Localized.of(context).delete
                                                : Localized.of(context)
                                                    .select_to_delete,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12.sp,
                                            ),
                                            textAlign: TextAlign.center,
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    24.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 400.w,
                          child: InputTextField(
                            controller: tableManagementBloc
                                .numberOfChairsToApplyTextEditingController,
                            focusNode:
                                tableManagementBloc.numberOfChairsFocusNode,
                            hintText: Localized.of(context)
                                .apply_number_of_chairs_to_all_tables,
                            keyboardType: TextInputType.number,
                            label: Localized.of(context)
                                .apply_number_of_chairs_to_all_tables,
                          ),
                        ),
                        SizedBox(
                          width: 296.w,
                          child: ElevatedButton(
                            onPressed: () {
                              final numberOfChairs = int.tryParse(
                                tableManagementBloc
                                    .numberOfChairsToApplyTextEditingController
                                    .text,
                              );
                              if (numberOfChairs != null &&
                                  numberOfChairs > 0) {
                                tableManagementBloc.add(
                                  ApplyChairsToAllTablesEvent(
                                      numberOfChairs: numberOfChairs),
                                );
                              }
                            },
                            child: Text(Localized.of(context).save),
                          ),
                        )
                      ],
                    )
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

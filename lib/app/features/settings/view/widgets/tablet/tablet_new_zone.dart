import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_state.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/available_staff_widget.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/role_selection_widget.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/image_picker_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletNewZone extends StatelessWidget {
  final VoidCallback? onZoneCreated;
  final ZoneManagementBloc bloc;

  const TabletNewZone({
    super.key,
    this.onZoneCreated,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: BlocConsumer<ZoneManagementBloc, ZoneManagementState>(
        listener: (context, state) {
          if (state is ZoneSubmittedSuccessState) {
            onZoneCreated?.call();
            Navigator.of(context).pop();
          } else if (state is ZoneUpdatedSuccessState) {
            onZoneCreated?.call();
            Navigator.of(context).pop();
          } else if (state is ZoneSubmissionErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.error}')),
            );
          } else if (state is ZoneUpdateErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.error}')),
            );
          }
        },
        builder: (context, state) {
          final newZoneBloc = context.read<ZoneManagementBloc>();
          final isSubmitting =
              state is ZoneSubmittingState || state is ZoneUpdatingState;
          final isEditMode = newZoneBloc.isEditMode;

          return Container(
            width: MediaQuery.of(context).size.width * 0.7,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              color: context.read<MainAppBloc>().state.isDarkMode
                  ? AppColors.blackColor
                  : AppColors.whiteColor,
            ),
            child: Column(
              children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.greyEBEEF1,
                        width: 1.w,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          newZoneBloc.add(ResetZoneFormEvent());
                          Navigator.of(context).pop();
                        },
                        child: const ThemedSvg(AppImages.backIconPath),
                      ),
                      SizedBox(width: 16.w),
                      Text(
                        isEditMode
                            ? Localized.of(context).edit_zone
                            : Localized.of(context).add_zone,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontSize: 20.sp),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          newZoneBloc.add(ResetZoneFormEvent());
                          Navigator.of(context).pop();
                        },
                        child: Icon(
                          Icons.close,
                          size: 24.sp,
                          color: AppColors.black1C1C1C,
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(24.w),
                    child: Column(
                      spacing: 16.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InputTextField(
                          controller: newZoneBloc.zoneNameTextEditingController,
                          focusNode: newZoneBloc.zoneNameFocusNode,
                          hintText: Localized.of(context).zone_name,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).zone_name,
                        ),
                        InputTextField(
                          controller:
                              newZoneBloc.zoneDescriptionTextEditingController,
                          focusNode: newZoneBloc.zoneDescriptionFocusNode,
                          hintText:
                              Localized.of(context).example_seating_option,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).zone_description,
                        ),
                        InputTextField(
                          controller: newZoneBloc.zoneTagsTextEditingController,
                          focusNode: newZoneBloc.zoneTagsFocusNode,
                          hintText: Localized.of(context).zone_example_options,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).zone_tags,
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: InputTextField(
                                controller: newZoneBloc
                                    .symbolPrefixTextEditingController,
                                focusNode: newZoneBloc.symbolPrefixFocusNode,
                                hintText:
                                    Localized.of(context).zone_enter_symbol,
                                keyboardType: TextInputType.text,
                                label: Localized.of(context).zone_enter_symbol,
                              ),
                            ),
                            24.w.horizontalSpace,
                            Expanded(
                              child: InputTextField(
                                controller: newZoneBloc
                                    .firstTableNumberTextEditingController,
                                focusNode:
                                    newZoneBloc.firstTableNumberFocusNode,
                                hintText: emptyString,
                                keyboardType: TextInputType.number,
                                prefixIcon: Text(
                                    '${newZoneBloc.symbolPrefixTextEditingController.text.toString()} $placeHolder '),
                                label: emptyString,
                              ),
                            ),
                            12.w.horizontalSpace,
                            const Center(
                                child: Padding(
                              padding: EdgeInsets.only(top: 18.0),
                              child: Text(
                                placeHolder,
                                textAlign: TextAlign.center,
                              ),
                            )),
                            12.w.horizontalSpace,
                            Expanded(
                              child: InputTextField(
                                controller: newZoneBloc
                                    .lastTableNumberTextEditingController,
                                focusNode: newZoneBloc.lastTableNumberFocusNode,
                                hintText: emptyString,
                                keyboardType: TextInputType.number,
                                prefixIcon: Text(
                                    '${newZoneBloc.symbolPrefixTextEditingController.text} - '),
                                label: emptyString,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          Localized.of(context).zone_image_upload,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black1C1C1C,
                          ),
                        ),
                        8.h.verticalSpace,
                        const ImagePickerWidget(),
                        24.h.verticalSpace,
                        Text(
                          Localized.of(context).select_role,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black1C1C1C,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        RoleSelectionWidget(
                          roles: newZoneBloc.roles,
                          onRoleTapped: (index) => newZoneBloc.add(
                            ChangeRoleSelectionEvent(index: index),
                          ),
                        ),
                        16.h.verticalSpace,
                        Text(
                          Localized.of(context).carre_staff_selection,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.blue64748B,
                          ),
                        ),
                        AvailableStaffWidget(
                          staffList: newZoneBloc.staffList,
                        ),
                        AppSwitchWidget(
                          isActive: newZoneBloc.isZoneActive,
                          switchValueUpdated: (val) {
                            newZoneBloc.isZoneActive = val;
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: AppColors.greyEBEEF1,
                        width: 1.w,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isSubmitting
                              ? null
                              : () {
                                  newZoneBloc.add(ResetZoneFormEvent());
                                  Navigator.of(context).pop();
                                },
                          child: Text(
                            Localized.of(context).cancel,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.black1C1C1C,
                            ),
                          ),
                        ),
                      ),
                      16.w.horizontalSpace,
                      Expanded(
                        child: ElevatedButton(
                          onPressed: isSubmitting
                              ? null
                              : () {
                                  if (isEditMode &&
                                      newZoneBloc.editingZoneId != null) {
                                    newZoneBloc.add(
                                      UpdateZoneEvent(
                                          zoneId: newZoneBloc.editingZoneId!),
                                    );
                                  } else {
                                    newZoneBloc.add(SubmitZoneEvent());
                                  }
                                },
                          child: isSubmitting
                              ? SizedBox(
                                  height: 20.h,
                                  width: 20.h,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.whiteColor,
                                    ),
                                  ),
                                )
                              : Text(
                                  isEditMode
                                      ? Localized.of(context).update
                                      : Localized.of(context).save,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

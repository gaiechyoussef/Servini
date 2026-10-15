import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/hr/domain/department_entity.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_settings/hr_settings_bloc.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_settings/hr_settings_event.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletDepartmentWidget extends StatefulWidget {
  const TabletDepartmentWidget({
    required this.department,
    required this.departmentIndex,
    super.key,
  });

  final DepartmentEntity department;
  final int departmentIndex;

  @override
  State<TabletDepartmentWidget> createState() => _TabletDepartmentWidgetState();
}

class _TabletDepartmentWidgetState extends State<TabletDepartmentWidget> {
  bool isEditing = false;
  String? selectedManager;

  @override
  Widget build(BuildContext context) {
    final hrSettingsBloc = context.read<HrSettingsBloc>();

    return Container(
      width: 344.w,
      height: 212.h,
      decoration: BoxDecoration(
        color: context.read<MainAppBloc>().state.isDarkMode
            ? AppColors.blackColor
            : AppColors.whiteColor,
        border: Border.all(
          color: AppColors.grey4A4A4A,
          width: 1,
        ),
        borderRadius: AppBorderRadius.mediumBorderRadius,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.r, 16.r, 16.r, 0.r),
            child: Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () {
                  if (!isEditing) {
                    setState(() {
                      isEditing = true;
                      selectedManager = widget.department.managerFullName;
                    });
                  }
                },
                child: const ThemedSvg(
                  AppImages.editIconPath,
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                widget.department.departmentName ?? placeHolder,
                style: Theme.of(context).textTheme.displayLarge,
              ),
            ),
          ),
          if (isEditing) ...[
            // Custom Dropdown when in edit mode
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SizedBox(
                height: 48.h,
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedManager,
                    isExpanded: true,
                    icon: const SizedBox.shrink(),
                    style: Theme.of(context).textTheme.titleMedium,
                    selectedItemBuilder: (BuildContext context) {
                      return hrSettingsBloc.availableManagers
                          .map((String manager) {
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            borderRadius: AppBorderRadius.smallBorderRadius,
                            border: Border.all(
                              color: AppColors.blue64748B,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  manager,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Icon(
                                Icons.keyboard_arrow_down,
                                color: AppColors.blue64748B,
                                size: 24.sp,
                              ),
                            ],
                          ),
                        );
                      }).toList();
                    },
                    items:
                        hrSettingsBloc.availableManagers.map((String manager) {
                      return DropdownMenuItem<String>(
                        value: manager,
                        child: Text(manager),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedManager = newValue;
                        });
                      }
                    },
                  ),
                ),
              ),
            ),
            12.h.verticalSpace,
            // Action buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                spacing: 8.w,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40.h,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            isEditing = false;
                            selectedManager = null;
                          });
                        },
                        child: Text(
                          Localized.of(context).cancel,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (selectedManager != null) {
                          hrSettingsBloc.add(
                            UpdateDepartmentManagerEvent(
                              widget.departmentIndex,
                              selectedManager!,
                            ),
                          );
                          setState(() {
                            isEditing = false;
                          });
                        }
                      },
                      child: Container(
                        height: 36.h,
                        decoration: const BoxDecoration(
                          color: AppColors.orangeFF6B3F,
                          borderRadius: AppBorderRadius.smallBorderRadius,
                        ),
                        child: Center(
                          child: Text(
                            Localized.of(context).confirm,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.whiteColor,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            Text(
              widget.department.managerFullName ?? placeHolder,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          20.h.verticalSpace,
        ],
      ),
    );
  }
}

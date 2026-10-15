import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_settings/hr_settings_bloc.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_settings/hr_settings_state.dart';
import 'package:srp/app/features/hr/presentation/widgets/tablet/tablet_department_widget.dart';
import 'package:srp/app/features/hr/presentation/view/tablet/tablet_hr_sub_departments_view.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class TabletHrSettingsView extends StatefulWidget {
  const TabletHrSettingsView({super.key});

  @override
  State<TabletHrSettingsView> createState() => _TabletHrSettingsViewState();
}

class _TabletHrSettingsViewState extends State<TabletHrSettingsView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HrSettingsBloc(),
      child: BlocConsumer<HrSettingsBloc, HrSettingsState>(
        listener: (context, state) {},
        builder: (context, state) {
          final hrSettingsBloc = context.read<HrSettingsBloc>();

          return Navigator(
            onGenerateRoute: (settings) {
              return MaterialPageRoute(
                builder: (context) => BlocProvider.value(
                  value: hrSettingsBloc,
                  child: _buildMainView(context, hrSettingsBloc),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMainView(BuildContext context, HrSettingsBloc hrSettingsBloc) {
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.read<MainAppBloc>().state.isDarkMode
              ? AppColors.blackColor
              : AppColors.whiteColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Localized.of(context).add_new_department,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.blackColor,
                    fontSize: 18.sp,
                  ),
            ),
            14.h.verticalSpace,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 16.w,
              children: [
                Expanded(
                  child: InputTextField(
                    controller:
                        hrSettingsBloc.departmentNameTextEditingController,
                    focusNode: hrSettingsBloc.departmentNameFocusNode,
                    hintText: Localized.of(context).department_name,
                    keyboardType: TextInputType.text,
                    label: Localized.of(context).department_name,
                  ),
                ),
                Expanded(
                  child: InputTextField(
                    controller:
                        hrSettingsBloc.parentDepartmentTextEditingController,
                    focusNode: hrSettingsBloc.parentDepartmentFocusNode,
                    hintText: Localized.of(context).parent_department,
                    keyboardType: TextInputType.text,
                    label: Localized.of(context).parent_department,
                  ),
                ),
                Expanded(
                  child: InputTextField(
                    controller: hrSettingsBloc.managerNameTextEditingController,
                    focusNode: hrSettingsBloc.managerNameFocusNode,
                    hintText: Localized.of(context).manager,
                    keyboardType: TextInputType.text,
                    label: Localized.of(context).manager,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 24.h),
                  child: Container(
                    width: 143.w,
                    height: 50.h,
                    decoration: BoxDecoration(
                      borderRadius: AppBorderRadius.smallBorderRadius,
                      color: AppColors.whiteColor,
                      border: Border.all(
                        color: AppColors.blue64748B,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        8.w.horizontalSpace,
                        Container(
                          width: 25.w,
                          height: 25.h,
                          decoration: const BoxDecoration(
                            color: AppColors.orangeFF6B3F,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              AppImages.addIconPath,
                              width: 12.w,
                              height: 12.h,
                              fit: BoxFit.scaleDown,
                              colorFilter: const ColorFilter.mode(
                                AppColors.whiteColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        12.w.horizontalSpace,
                        Text(
                          Localized.of(context).add,
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
            20.h.verticalSpace,
            Text(
              Localized.of(context).organize_services_by_department,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.blackColor,
                    fontSize: 18.sp,
                  ),
            ),
            18.h.verticalSpace,
            Wrap(
              spacing: 16.w,
              runSpacing: 16.h,
              children: [
                ...hrSettingsBloc.departments.asMap().entries.map(
                      (entry) => GestureDetector(
                        onTap: () {
                          // Navigate to sub-departments view
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => TabletHrSubDepartmentsView(
                                subDepartments:
                                    entry.value.subDepartments ?? [],
                              ),
                            ),
                          );
                        },
                        child: TabletDepartmentWidget(
                          department: entry.value,
                          departmentIndex: entry.key,
                        ),
                      ),
                    ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

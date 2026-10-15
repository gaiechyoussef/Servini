import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_staff/hr_staff_bloc.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_staff/hr_staff_state.dart';
import 'package:srp/app/features/hr/presentation/widgets/common/filter_chip_widget.dart';
import 'package:srp/app/features/hr/presentation/widgets/common/staff_profile_widget.dart';
import 'package:srp/app/features/hr/presentation/view/tablet/tablet_hr_staff_profile_details_view.dart';
import 'package:srp/app/features/hr/presentation/widgets/tablet/tablet_new_staff_view.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/generated/l10n.dart';

class TabletHrStaffProfilesView extends StatefulWidget {
  const TabletHrStaffProfilesView({super.key});

  @override
  State<TabletHrStaffProfilesView> createState() =>
      _TabletHrStaffProfilesViewState();
}

class _TabletHrStaffProfilesViewState extends State<TabletHrStaffProfilesView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HrStaffBloc(),
      child: BlocConsumer<HrStaffBloc, HrStaffState>(
        listener: (context, state) {},
        builder: (context, state) {
          final hrStaffBloc = context.read<HrStaffBloc>();

          return Navigator(
            onGenerateRoute: (settings) {
              return MaterialPageRoute(
                builder: (context) => BlocProvider.value(
                  value: hrStaffBloc,
                  child: _buildMainView(context, hrStaffBloc),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMainView(BuildContext context, HrStaffBloc hrStaffBloc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.normalBorderRadius,
            border: Border.all(
              color: AppColors.blackE3E3E3,
              width: 1,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.r).copyWith(top: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Localized.of(context).staff_profiles,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Padding(
                  padding: EdgeInsets.only(right: 28.w),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: 220.w,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => BlocProvider.value(
                              value: hrStaffBloc,
                              child: const TabletNewStaffView(),
                            ),
                          ),
                        ),
                        icon: SvgPicture.asset(AppImages.addIconPath),
                        label: Text(
                          Localized.of(context).add_new_staff,
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 32.w,
                      height: 32.h,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.blackColor.withValues(alpha: .2),
                        ),
                        borderRadius: AppBorderRadius.normalBorderRadius,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppImages.peopleIconPath,
                          width: 20.w,
                          height: 20.h,
                        ),
                      ),
                    ),
                    4.w.horizontalSpace,
                    Text(
                      '${Localized.of(context).staff_number} 35',
                      style: Theme.of(context).textTheme.headlineLarge,
                    )
                  ],
                ),
                28.h.verticalSpace,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: hrStaffBloc.availableRoles
                        .map(
                          (e) => Padding(
                            padding: EdgeInsets.only(right: 8.w),
                            child: FilterChipWidget(
                              availableStaffsByRole: e.availableStaffsByRole,
                              text: e.roleName,
                              color: getRandomChipColor(),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                12.h.verticalSpace,
              ],
            ),
          ),
        ),
        12.h.verticalSpace,
        Wrap(
          spacing: 8.w,
          runSpacing: 12.h,
          children: hrStaffBloc.staffList
              .map(
                (e) => GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => BlocProvider.value(
                          value: hrStaffBloc,
                          child: const TabletHrStaffProfileDetailsView(),
                        ),
                      ),
                    );
                  },
                  child: StaffProfileWidget(
                    staff: e,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

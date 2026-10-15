import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/kds/domain/kds_department_entity.dart';
import 'package:srp/app/features/kds/view/bloc/kds_bloc.dart';
import 'package:srp/app/features/kds/view/bloc/kds_event.dart';
import 'package:srp/app/features/kds/view/bloc/kds_state.dart';
import 'package:srp/app/features/kds/view/tablet/tablet_new_department_view.dart';
import 'package:srp/app/features/kds/view/widgets/tablet_kds_department_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletKdsDepartmentsListView extends StatefulWidget {
  final TabController tabController;

  const TabletKdsDepartmentsListView({
    super.key,
    required this.tabController,
  });

  @override
  State<TabletKdsDepartmentsListView> createState() =>
      _TabletKdsDepartmentsListViewState();
}

class _TabletKdsDepartmentsListViewState
    extends State<TabletKdsDepartmentsListView> {
  bool _showNewDepartmentView = false;
  KdsDepartmentEntity? _departmentToEdit;
  int? _departmentIndexToEdit;

  void _showCreateNewDepartment() {
    setState(() {
      _showNewDepartmentView = true;
      _departmentToEdit = null;
      _departmentIndexToEdit = null;
    });
  }

  void _showEditDepartment(KdsDepartmentEntity department, int index) {
    setState(() {
      _showNewDepartmentView = true;
      _departmentToEdit = department;
      _departmentIndexToEdit = index;
    });
  }

  void _hideNewDepartmentView() {
    setState(() {
      _showNewDepartmentView = false;
      _departmentToEdit = null;
      _departmentIndexToEdit = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => KdsBloc()..add(const LoadKdsDepartments()),
      child: BlocBuilder<KdsBloc, KdsState>(
        builder: (context, state) {
          final kdsBloc = context.read<KdsBloc>();

          // Show new department view if state is true
          if (_showNewDepartmentView) {
            return TabletNewDepartmentView(
              tabController: widget.tabController,
              onBack: _hideNewDepartmentView,
              onSave: _hideNewDepartmentView,
              departmentToEdit: _departmentToEdit,
              departmentIndex: _departmentIndexToEdit,
            );
          }

          return Column(
            children: [
              if (kdsBloc.departmentsList.isEmpty)
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    160.h.verticalSpace,
                    Text(
                      Localized.of(context)
                          .organize_kds_chefs_by_departments_description,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    60.h.verticalSpace,
                    Container(
                      width: 635.w,
                      height: 273.h,
                      padding: EdgeInsets.symmetric(
                        horizontal: 32.w,
                        vertical: 80.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.grey4A4A4A,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            Localized.of(context).departments,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          40.h.verticalSpace,
                          SizedBox(
                            width: 300.w,
                            height: 48.h,
                            child: ElevatedButton(
                              onPressed: _showCreateNewDepartment,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                              ),
                              child: Text(
                                '+ ${Localized.of(context).create_new_department}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                // List State
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.r)
                              .copyWith(top: 12.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    Localized.of(context).table_of_departments,
                                    style:
                                        Theme.of(context).textTheme.titleLarge,
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    width: 300.w,
                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'Search here...',
                                        prefixIcon: const Icon(
                                          Icons.search,
                                          color: AppColors.primaryColor,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                          vertical: 12.h,
                                        ),
                                      ),
                                      onChanged: (value) {
                                        // Add your search logic here
                                      },
                                    ),
                                  ),
                                  16.w.horizontalSpace,
                                  SizedBox(
                                    width: 240.w,
                                    child: ElevatedButton.icon(
                                      onPressed: _showCreateNewDepartment,
                                      icon: const ThemedSvg(
                                          AppImages.addIconPath),
                                      label: Text(
                                        Localized.of(context)
                                            .add_new_department,
                                      ),
                                    ),
                                  ),
                                  28.w.horizontalSpace,
                                ],
                              ),
                            ],
                          )),
                      16.h.verticalSpace,
                      Expanded(
                        child: GridView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount:
                                (MediaQuery.of(context).size.width / 366)
                                    .floor(),
                            crossAxisSpacing: 16.w,
                            mainAxisSpacing: 16.h,
                            childAspectRatio: 440 / 165,
                          ),
                          itemCount: kdsBloc.departmentsList.length,
                          itemBuilder: (context, index) {
                            final currentItem = kdsBloc.departmentsList[index];
                            return TabletKdsDepartmentWidget(
                              department: currentItem,
                              onOpenPressed: (e) {},
                              onEditPressed: (e) =>
                                  _showEditDepartment(e, index),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

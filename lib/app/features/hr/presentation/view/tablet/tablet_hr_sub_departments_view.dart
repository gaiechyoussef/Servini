import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/hr/domain/department_entity.dart';
import 'package:srp/app/features/hr/presentation/widgets/tablet/tablet_department_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class TabletHrSubDepartmentsView extends StatelessWidget {
  const TabletHrSubDepartmentsView({
    required this.subDepartments,
    super.key,
  });

  final List<DepartmentEntity> subDepartments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Container(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.blackE3E3E3,
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: AppColors.blackColor,
                        ),
                      ),
                    ),
                  ),
                  12.w.horizontalSpace,
                  Text(
                    Localized.of(context).hr_sub_department,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.blackColor,
                          fontSize: 18.sp,
                        ),
                  ),
                ],
              ),
              18.h.verticalSpace,
              Wrap(
                spacing: 16.w,
                runSpacing: 16.h,
                children: [
                  ...subDepartments.map(
                    (e) => TabletDepartmentWidget(
                      department: e,
                      departmentIndex: 0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

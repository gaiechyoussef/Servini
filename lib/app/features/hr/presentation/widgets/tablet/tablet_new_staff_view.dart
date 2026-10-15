import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/hr/presentation/bloc/new_staff/new_staff_bloc.dart';
import 'package:srp/app/features/hr/presentation/bloc/new_staff/new_staff_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_dropdown_field.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class TabletNewStaffView extends StatelessWidget {
  const TabletNewStaffView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewStaffBloc(),
      child: BlocConsumer<NewStaffBloc, NewStaffState>(
        listener: (context, state) {},
        builder: (context, state) {
          final newStaffBloc = context.read<NewStaffBloc>();

          return Container(
            color: AppColors.whiteColor,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pop();
                            },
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
                          SizedBox(width: 12.w),
                          Text(
                            Localized.of(context).add_new_staff,
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16.sp,
                                ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 228.w,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text(
                            Localized.of(context).save,
                          ),
                        ),
                      ),
                    ],
                  ),
                  21.h.verticalSpace,
                  Text(
                    Localized.of(context).personal_informations,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                        ),
                  ),
                  20.h.verticalSpace,
                  Row(
                    spacing: 60.w,
                    children: [
                      Expanded(
                        child: InputTextField(
                          controller:
                              newStaffBloc.lastNameTextEditingController,
                          focusNode: newStaffBloc.lastNameFocusNode,
                          hintText: Localized.of(context).last_name,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).last_name,
                        ),
                      ),
                      Expanded(
                        child: InputTextField(
                          controller:
                              newStaffBloc.firstNameTextEditingController,
                          focusNode: newStaffBloc.firstNameFocusNode,
                          hintText: Localized.of(context).name,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).name,
                        ),
                      ),
                    ],
                  ),
                  5.h.verticalSpace,
                  Row(
                    spacing: 60.w,
                    children: [
                      Expanded(
                        child: InputTextField(
                          controller:
                              newStaffBloc.phoneNumberTextEditingController,
                          focusNode: newStaffBloc.phoneNumberFocusNode,
                          hintText: Localized.of(context).phone_number,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).phone_number,
                        ),
                      ),
                      Expanded(
                        child: InputTextField(
                          controller:
                              newStaffBloc.emailAddressTextEditingController,
                          focusNode: newStaffBloc.emailAddressFocusNode,
                          hintText: Localized.of(context).email,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).email,
                        ),
                      ),
                    ],
                  ),
                  5.h.verticalSpace,
                  Row(
                    spacing: 60.w,
                    children: [
                      const Expanded(
                        child: Wrap(
                          children: [
                            Text('Male'),
                            Text('Female'),
                          ],
                        ),
                      ),
                      Expanded(
                        child: InputTextField(
                          controller:
                              newStaffBloc.dateOfBirthTextEditingController,
                          focusNode: newStaffBloc.dateOfBirthFocusNode,
                          hintText: Localized.of(context).date_of_birth,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).date_of_birth,
                        ),
                      ),
                    ],
                  ),
                  5.h.verticalSpace,
                  Row(
                    spacing: 60.w,
                    children: [
                      Expanded(
                        child: InputTextField(
                          controller: newStaffBloc
                              .cnssRegistrationNumberTextEditingController,
                          focusNode:
                              newStaffBloc.cnssRegistrationNumberFocusNode,
                          hintText:
                              Localized.of(context).matricule_cnss_optional,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).matricule_cnss_optional,
                        ),
                      ),
                      Expanded(
                        child: InputTextField(
                          controller: newStaffBloc.addressTextEditingController,
                          focusNode: newStaffBloc.addressFocusNode,
                          hintText: Localized.of(context).address,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).address,
                        ),
                      ),
                    ],
                  ),
                  5.h.verticalSpace,
                  Row(
                    spacing: 60.w,
                    children: [
                      const Expanded(
                        child: Wrap(
                          children: [
                            Text('Permanent'),
                            Text('Saisonnier'),
                          ],
                        ),
                      ),
                      Expanded(
                        child: InputTextField(
                          controller: newStaffBloc
                              .yearsOfExperienceTextEditingController,
                          focusNode: newStaffBloc.yearsOfExperienceFocusNode,
                          hintText: Localized.of(context).experience,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context).experience,
                        ),
                      ),
                    ],
                  ),
                  5.h.verticalSpace,
                  Row(
                    spacing: 60.w,
                    children: [
                      Expanded(
                        child: InputTextField(
                          controller:
                              newStaffBloc.grossSalaryTextEditingController,
                          focusNode: newStaffBloc.grossSalaryFocusNode,
                          hintText: Localized.of(context)
                              .gross_salary_permanent_staff,
                          keyboardType: TextInputType.text,
                          label: Localized.of(context)
                              .gross_salary_permanent_staff,
                        ),
                      ),
                      Expanded(
                        child: InputTextField(
                          controller:
                              newStaffBloc.hourlyRateTextEditingController,
                          focusNode: newStaffBloc.hourlyRateFocusNode,
                          hintText:
                              Localized.of(context).hourly_rate_seasonal_staff,
                          keyboardType: TextInputType.text,
                          label:
                              Localized.of(context).hourly_rate_seasonal_staff,
                        ),
                      ),
                    ],
                  ),
                  5.h.verticalSpace,
                  Text(
                    Localized.of(context).department_subdepartment,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black354665,
                        ),
                  ),
                  SizedBox(
                    width: 500.w,
                    child: const CustomDropdownField(
                      items: [''],
                    ),
                  ),
                  5.h.verticalSpace,
                  Text(
                    Localized.of(context).shift,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black354665,
                        ),
                  ),
                  SizedBox(
                    width: 500.w,
                    child: const CustomDropdownField(
                      items: [''],
                    ),
                  ),
                  5.h.verticalSpace,
                  Text(
                    Localized.of(context).staff_works_for_zone_restaurant,
                  ),
                  Row(
                    children: [
                      Text(
                        Localized.of(context).yes,
                      ),
                      Text(
                        Localized.of(context).no,
                      ),
                    ],
                  ),
                  5.h.verticalSpace,
                  Text(
                    Localized.of(context).select_carre,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black354665,
                        ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_state.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class TabletStoreBasicInformationsTab extends StatelessWidget {
  const TabletStoreBasicInformationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<StoreManagementBloc>()..add(const FetchStoreDetailsEvent()),
      child: BlocConsumer<StoreManagementBloc, StoreManagementState>(
        listener: (context, state) {},
        builder: (context, state) {
          final storeManagementBloc = context.read<StoreManagementBloc>();

          if (state is StoreManagementLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is StoreManagementError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${state.message}',
                    style: const TextStyle(color: Colors.red),
                  ),
                  16.h.verticalSpace,
                  ElevatedButton(
                    onPressed: () => context.read<StoreManagementBloc>().add(
                          const FetchStoreDetailsEvent(),
                        ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final isLoading =
              state is BusinessHoursState ? state.isLoading : false;

          return Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 27.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    24.h.verticalSpace,
                    SizedBox(
                      width: 340.w,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                context.read<StoreManagementBloc>().add(
                                      const UpdateStoreInformationEvent(),
                                    );
                              },
                        child: Text(
                          Localized.of(context).update_informations,
                        ),
                      ),
                    ),
                    16.h.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessNameTextEditingController,
                            focusNode:
                                storeManagementBloc.businessNameFocusNode,
                            hintText: Localized.of(context).business_name,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).business_name,
                            enabled: !isLoading,
                          ),
                        ),
                        16.w.horizontalSpace,
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessCategoryTextEditingController,
                            focusNode:
                                storeManagementBloc.businessCategoryFocusNode,
                            hintText: Localized.of(context).business_category,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).business_category,
                            enabled: false,
                            readOnly: true,
                          ),
                        ),
                      ],
                    ),
                    24.h.verticalSpace,
                    InputTextField(
                      controller: storeManagementBloc
                          .businessDescriptionTextEditingControllre,
                      focusNode:
                          storeManagementBloc.businessDescriptionFocusNode,
                      hintText: Localized.of(context).business_description,
                      keyboardType: TextInputType.multiline,
                      label: Localized.of(context).business_description,
                      minLines: 4,
                      maxLines: 10,
                      enabled: !isLoading,
                    ),
                    24.h.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessEmailAddressTextEditingController,
                            focusNode: storeManagementBloc
                                .businessEmailAddressFocusNode,
                            hintText:
                                Localized.of(context).business_email_address,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).business_email_address,
                            enabled: !isLoading,
                          ),
                        ),
                        16.w.horizontalSpace,
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessPhoneNumberTextEditingController,
                            focusNode: storeManagementBloc
                                .businessPhoneNumberFocusNode,
                            hintText: Localized.of(context).phone_number,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).phone_number,
                            enabled: !isLoading,
                          ),
                        ),
                      ],
                    ),
                    24.h.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessLocationAddressTextEditingController,
                            focusNode: storeManagementBloc
                                .businessLocationAddressFocusNode,
                            hintText: Localized.of(context).business_address,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).business_address,
                            enabled: !isLoading,
                          ),
                        ),
                        16.w.horizontalSpace,
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessLocationCityTextEditingController,
                            focusNode: storeManagementBloc
                                .businessLocationCityFocusNode,
                            hintText: Localized.of(context).business_city,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).business_city,
                            enabled: !isLoading,
                          ),
                        ),
                      ],
                    ),
                    24.h.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessLocationStateTextEditingController,
                            focusNode: storeManagementBloc
                                .businessLocationStateFocusNode,
                            hintText: Localized.of(context).business_state,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).business_state,
                            enabled: !isLoading,
                          ),
                        ),
                        16.w.horizontalSpace,
                        Expanded(
                          child: InputTextField(
                            controller: storeManagementBloc
                                .businessLocationZipCodeTextEditingController,
                            focusNode: storeManagementBloc
                                .businessLocationZipCodeFocusNode,
                            hintText: Localized.of(context).business_zip_code,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).business_zip_code,
                            enabled: !isLoading,
                          ),
                        ),
                      ],
                    ),
                    24.h.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: InputTextField(
                            controller:
                                storeManagementBloc.dailyTextEditingController,
                            focusNode: storeManagementBloc.dailyFocusNode,
                            hintText: Localized.of(context).daily,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).daily,
                            enabled: !isLoading,
                          ),
                        ),
                      ],
                    ),
                    50.h.verticalSpace,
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

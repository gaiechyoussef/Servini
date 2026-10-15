import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class MobileUpdateItemDetailsView extends StatefulWidget {
  const MobileUpdateItemDetailsView({super.key});

  @override
  State<MobileUpdateItemDetailsView> createState() =>
      _MobileUpdateItemDetailsViewState();
}

class _MobileUpdateItemDetailsViewState
    extends State<MobileUpdateItemDetailsView> {
  List<String> choices = ['S', 'M', 'L'];
  List<TextEditingController> choiceControllers = [];

  @override
  void initState() {
    super.initState();
    choiceControllers =
        choices.map((c) => TextEditingController(text: c)).toList();
  }

  void _addNewChoice() {
    setState(() {
      choices.add('');
      choiceControllers.add(TextEditingController());
    });
  }

  @override
  void dispose() {
    for (var controller in choiceControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CatalogBloc>(),
      child: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          final catalogBloc = context.read<CatalogBloc>();
          final isDark = context.read<MainAppBloc>().state.isDarkMode;

          return SafeArea(
            child: Scaffold(
              body: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => context.pop(),
                                child: SvgPicture.asset(
                                  AppImages.arrowBackIconPath,
                                  width: 16.w,
                                  height: 14.h,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.whiteColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              8.w.horizontalSpace,
                              Text(
                                Localized.of(context).item_details,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Stack(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.notifications_outlined,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {},
                                  ),
                                  Positioned(
                                    right: 12,
                                    top: 12,
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.menu,
                                  color: Colors.white,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
                      16.h.verticalSpace,

                      // Item Name
                      InputTextField(
                        controller: catalogBloc.itemNameTextEditingController,
                        focusNode: catalogBloc.itemNameFocusNode,
                        hintText: Localized.of(context).item_name,
                        keyboardType: TextInputType.text,
                        label: Localized.of(context).item_name,
                      ),
                      12.h.verticalSpace,

                      // Description
                      InputTextField(
                        controller:
                            catalogBloc.itemDescriptionTextEditingController,
                        focusNode: catalogBloc.itemDescriptionFocusNode,
                        hintText: Localized.of(context).description,
                        keyboardType: TextInputType.multiline,
                        label: Localized.of(context).description,
                        minLines: 3,
                        maxLines: 8,
                      ),
                      12.h.verticalSpace,

                      // Price
                      InputTextField(
                        controller: catalogBloc.itemPriceTextEditingController,
                        focusNode: catalogBloc.itemPriceFocusNode,
                        hintText: Localized.of(context).price,
                        keyboardType: TextInputType.text,
                        label: Localized.of(context).price,
                      ),
                      12.h.verticalSpace,

                      // Category
                      Text(
                        Localized.of(context).category,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w400,
                              color: isDark
                                  ? AppColors.whiteColor
                                  : AppColors.black354665,
                            ),
                      ),
                      6.h.verticalSpace,
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.black131216,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonFormField<String>(
                          initialValue: 'Cuisine',
                          hint: const Text('Cuisine'),
                          dropdownColor: const Color(0xFF2a2a2a),
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                            height: 1.6,
                            color: isDark
                                ? AppColors.whiteColor
                                : AppColors.blackColor,
                          ),
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.whiteColor,
                              ),
                            ),
                            disabledBorder: const OutlineInputBorder(
                              borderRadius: AppBorderRadius.smallBorderRadius,
                              borderSide: BorderSide(
                                color: AppColors.blue64748B,
                                width: 1,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down,
                              color: Colors.grey),
                          items: ['Cuisine', 'Italian', 'Chinese', 'Mexican']
                              .map((value) => DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  ))
                              .toList(),
                          onChanged: (val) {},
                        ),
                      ),

                      12.h.verticalSpace,

                      // Subcategory
                      Text(
                        Localized.of(context).sub_categroy,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w400,
                              color: isDark
                                  ? AppColors.whiteColor
                                  : AppColors.black354665,
                            ),
                      ),
                      6.h.verticalSpace,
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.black131216,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonFormField<String>(
                          enableFeedback: false,
                          initialValue: 'Pizza',
                          hint: const Text('Pizza'),
                          dropdownColor: const Color(0xFF2a2a2a),
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                            height: 1.6,
                            color: isDark
                                ? AppColors.whiteColor
                                : AppColors.blackColor,
                          ),
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.whiteColor,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.whiteColor,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down,
                              color: Colors.grey),
                          items: ['Pizza', 'Sea Food', 'Chinese', 'Mexican']
                              .map((value) => DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  ))
                              .toList(),
                          onChanged: (val) {},
                        ),
                      ),
                      12.h.verticalSpace,

                      // Active Switch
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.black131216,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 18.h,
                            horizontal: 12.w,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Localized.of(context).active,
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              AppSwitchWidget(
                                isActive: true,
                                switchValueUpdated: (val) {},
                              )
                            ],
                          ),
                        ),
                      ),
                      12.h.verticalSpace,

                      // Image placeholder
                      Image.network(
                        'https://cdn.britannica.com/08/177308-050-94D9D6BE/Food-Pizza-Basil-Tomato.jpg',
                        width: 150.w,
                        height: 110.h,
                      ),
                      12.h.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            Localized.of(context).choices,
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w400,
                                      color: isDark
                                          ? AppColors.whiteColor
                                          : AppColors.black354665,
                                    ),
                          ),
                          8.w.horizontalSpace,
                          InkWell(
                              onTap: _addNewChoice,
                              child: ThemedSvg(
                                AppImages.addIconPath,
                                width: 24.w,
                                height: 24.h,
                              )),
                        ],
                      ),
                      12.h.verticalSpace,

                      DataTableWidget(
                        tableActions: [
                          Localized.of(context).size,
                          Localized.of(context).size,
                          Localized.of(context).size,
                        ],
                        items: choices.asMap().entries.map((entry) {
                          int index = entry.key;
                          String value = entry.value;

                          Widget cellWidget = value.isEmpty
                              ? InputTextField(
                                  controller: choiceControllers[index],
                                  focusNode: FocusNode(),
                                  hintText: Localized.of(context).add_choice,
                                  keyboardType: TextInputType.text,
                                  label: emptyString,
                                  onChanged: (val) {
                                    choices[index] = val;
                                  },
                                )
                              : Text(
                                  value,
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                );

                          return TableRow(
                            children: [
                              TableCell(
                                child: Padding(
                                  padding: EdgeInsets.all(12.r),
                                  child: cellWidget,
                                ),
                              ),
                              TableCell(
                                child: Padding(
                                  padding: EdgeInsets.all(12.r),
                                  child: Text(
                                    value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                  ),
                                ),
                              ),
                              TableCell(
                                child: Padding(
                                  padding: EdgeInsets.all(12.r),
                                  child: Text(
                                    value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                      32.h.verticalSpace
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

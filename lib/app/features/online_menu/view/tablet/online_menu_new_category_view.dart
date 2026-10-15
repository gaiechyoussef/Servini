import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class OnlineMenuNewCategoryView extends StatelessWidget {
  final VoidCallback? onBack;
  final VoidCallback? onSave;

  const OnlineMenuNewCategoryView({
    super.key,
    this.onBack,
    this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: onBack ?? () => Navigator.of(context).pop(),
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
                      Localized.of(context).create_new_menu,
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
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
            12.h.verticalSpace,
            InputTextField(
              controller: TextEditingController(),
              focusNode: FocusNode(),
              hintText: Localized.of(context).category_name,
              keyboardType: TextInputType.text,
              label: Localized.of(context).category_client,
            ),
            20.h.verticalSpace,
            InputTextField(
              controller: TextEditingController(),
              focusNode: FocusNode(),
              hintText: Localized.of(context).parent_category,
              keyboardType: TextInputType.text,
              label: Localized.of(context).parent_category_client,
            ),
            20.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                color: AppColors.black131216,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonFormField<String>(
                initialValue: 'Plats',
                hint: const Text('Plats'),
                dropdownColor: const Color(0xFF2a2a2a),
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  height: 1.6,
                  color: AppColors.whiteColor,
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
                icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                items: ['Plats', 'Italian', 'Chinese', 'Mexican']
                    .map((value) => DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        ))
                    .toList(),
                onChanged: (val) {},
              ),
            ),
            20.h.verticalSpace,
            Text(
              Localized.of(context).items,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(),
            ),
            20.h.verticalSpace,
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 0.85,
                ),
                itemCount: 15,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.blackE3E3E3,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(8),
                              ),
                              child: Image.network(
                                'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400',
                                height: 120.h,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                width: 24.w,
                                height: 24.h,
                                decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Checkbox(
                                  value: false,
                                  onChanged: (val) {},
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.all(8.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pizza',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              4.h.verticalSpace,
                              Text(
                                '25,9',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontSize: 14.sp,
                                      color: AppColors.black354665,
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
            ),
          ],
        ),
      ),
    );
  }
}

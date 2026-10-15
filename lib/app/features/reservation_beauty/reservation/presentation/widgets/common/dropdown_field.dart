import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class InputDropdownField<T> extends StatelessWidget {
  const InputDropdownField({
    required this.value,
    required this.items,
    required this.onChanged,
    required this.hintText,
    required this.label,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.enabled = true,
    this.withLabel = true,
    this.decoration,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
    super.key,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?)? onChanged;
  final String hintText;
  final String? label;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(T?)? validator;
  final bool enabled;
  final bool withLabel;
  final InputDecoration? decoration;
  final AutovalidateMode? autoValidateMode;

  @override
  Widget build(BuildContext context) {
    final isDark = context.read<MainAppBloc>().state.isDarkMode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (withLabel == true) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: isDark ? AppColors.whiteColor : AppColors.black354665,
                ),
          ),
          6.h.verticalSpace,
        ],
        DropdownButtonFormField<T>(
          menuMaxHeight: 200.h,
          initialValue: value,
          items: items,
          onChanged: enabled ? onChanged : null,
          validator: validator,
          autovalidateMode:
              autoValidateMode ?? AutovalidateMode.onUserInteraction,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            height: 1.6,
            color: isDark ? AppColors.whiteColor : AppColors.blackColor,
            fontFamily: "Poppins",
            decoration: TextDecoration.none,
            decorationThickness: 0,
          ),
          dropdownColor: isDark ? AppColors.grey676767 : AppColors.whiteColor,
          decoration: decoration ??
              InputDecoration(
                alignLabelWithHint: true,
                prefix: const SizedBox.shrink(),
                prefixIconConstraints: const BoxConstraints(
                  minHeight: 16,
                  minWidth: 16,
                ),
                prefixIcon: prefixIcon != null
                    ? Padding(
                        padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                        child: prefixIcon,
                      )
                    : null,
                labelText: hintText,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  height: 1,
                  color: AppColors.blue64748B,
                  fontFamily: 'Poppins',
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                suffixIcon: suffixIcon != null
                    ? Padding(
                        padding: const EdgeInsets.only(right: 18),
                        child: suffixIcon,
                      )
                    : null,
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 2,
                  minHeight: 2,
                ),
              ),
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: ThemedSvg(AppImages.smalldropdownIconPath),
          ),
        ),
      ],
    );
  }
}

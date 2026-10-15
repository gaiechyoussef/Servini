import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';

class InputTextField extends StatelessWidget {
  const InputTextField({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.counterText,
    this.counterWidget,
    this.onChanged,
    this.validator,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    required this.keyboardType,
    this.suffixIconOnTap,
    required this.label,
    this.onTap,
    this.enabled,
    this.maxLines,
    this.minLines,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
    this.canWriteEmojis = true,
    this.readOnly = false,
    this.decoration,
    this.withLabel = true,
    super.key,
  });
  final InputDecoration? decoration;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? counterText;
  final bool canWriteEmojis;
  final int? minLines;
  final Widget? counterWidget;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputAction textInputAction;
  final TextInputType keyboardType;
  final String? label;
  final void Function()? suffixIconOnTap;
  final void Function()? onTap;
  final int? maxLines;
  final bool? enabled;
  final bool? readOnly;
  final bool? withLabel;
  final AutovalidateMode? autoValidateMode;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (withLabel == true) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: context.read<MainAppBloc>().state.isDarkMode
                      ? AppColors.whiteColor
                      : AppColors.black354665,
                ),
          ),
          6.h.verticalSpace,
        ],
        TextFormField(
          enabled: enabled,
          autocorrect: false,
          enableSuggestions: false,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            height: 1.6,
            color: keyboardType == TextInputType.visiblePassword
                ? AppColors.blue64748B
                : context.read<MainAppBloc>().state.isDarkMode
                    ? AppColors.whiteColor
                    : AppColors.blackColor,
            fontFamily: "Poppins",
            decoration: TextDecoration.none,
            decorationThickness: 0,
          ),
          maxLines: maxLines ?? 1,
          minLines: minLines ?? 1,
          onTap: onTap,
          controller: controller,
          focusNode: focusNode,
          onChanged: onChanged,
          validator: validator,
          obscureText: obscureText,
          readOnly: readOnly ?? false,
          obscuringCharacter: "●",
          decoration: decoration ??
              InputDecoration(
                alignLabelWithHint: true,
                prefix: const SizedBox.shrink(),
                prefixIconConstraints: const BoxConstraints(
                  minHeight: 16,
                  minWidth: 16,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                  child: prefixIcon,
                ),
                counterText: counterText,
                counter: counterWidget,
                labelText: hintText,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  height: 1,
                  color: AppColors.blue64748B,
                  fontFamily: 'Poppins',
                ),
                suffixIcon: GestureDetector(
                  onTap: suffixIconOnTap,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 18),
                    child: suffixIcon,
                  ),
                ),
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 2,
                  minHeight: 2,
                ),
              ),
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autovalidateMode:
              autoValidateMode ?? AutovalidateMode.onUserInteraction,
        ),
      ],
    );
  }
}

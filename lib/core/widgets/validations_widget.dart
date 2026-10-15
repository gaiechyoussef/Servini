import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/validator.dart';
import 'package:srp/generated/l10n.dart';

class EmailValidationWidget extends StatelessWidget {
  final bool hasAtSymbol;
  final bool hasDot;
  final bool isValidFormat;

  const EmailValidationWidget({
    super.key,
    required this.hasAtSymbol,
    required this.hasDot,
    required this.isValidFormat,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        6.h.verticalSpace,
        Text(
          Localized.of(context).your_email_must_contain,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 12.sp,
                color: AppColors.blackColor,
              ),
        ),
        16.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).email_must_contain_at_rule,
          isValid: hasAtSymbol,
        ),
        8.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).email_must_contain_dot_rule,
          isValid: hasDot,
        ),
        8.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).invalid_email_format,
          isValid: isValidFormat,
        ),
      ],
    );
  }
}

class PasswordValidationWidget extends StatelessWidget {
  final bool hasMinLength;
  final bool hasUpperCase;
  final bool hasNumber;
  final bool hasSpecialChar;
  final bool passwordsMatch;
  final bool showPasswordMatch;

  const PasswordValidationWidget({
    super.key,
    required this.hasMinLength,
    required this.hasUpperCase,
    required this.hasNumber,
    required this.hasSpecialChar,
    required this.passwordsMatch,
    this.showPasswordMatch = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        6.h.verticalSpace,
        Text(
          Localized.of(context).your_password_must_contain,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 12.sp,
                color: AppColors.blackColor,
              ),
        ),
        16.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).password_length_requirement,
          isValid: hasMinLength,
        ),
        8.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).password_uppercase_requirement,
          isValid: hasUpperCase,
        ),
        8.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).password_number_requirement,
          isValid: hasNumber,
        ),
        8.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).password_special_character_requirement,
          isValid: hasSpecialChar,
        ),
        if (showPasswordMatch) ...[
          8.h.verticalSpace,
          _ValidationItem(
            text: Localized.of(context).passwords_match,
            isValid: passwordsMatch,
          ),
        ],
      ],
    );
  }
}

class ConfirmPasswordValidationWidget extends StatelessWidget {
  final bool passwordsMatch;
  final bool showValidation;

  const ConfirmPasswordValidationWidget({
    super.key,
    required this.passwordsMatch,
    this.showValidation = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!showValidation) return const SizedBox.shrink();
    if (passwordsMatch) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        6.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context).passwords_match,
          isValid: passwordsMatch,
        ),
      ],
    );
  }
}

class FirstNameValidationWidget extends StatelessWidget {
  final bool hasMinLength;
  final int minLengthRequired;

  const FirstNameValidationWidget({
    super.key,
    required this.hasMinLength,
    required this.minLengthRequired,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).your_first_name_must_include,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 12.sp,
                color: AppColors.blackColor,
              ),
        ),
        16.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context)
              .at_least_min_length_characters(minLengthRequired),
          isValid: hasMinLength,
        ),
      ],
    );
  }
}

class LastNameValidationWidget extends StatelessWidget {
  final bool hasMinLength;
  final int minLengthRequired;

  const LastNameValidationWidget({
    super.key,
    required this.hasMinLength,
    required this.minLengthRequired,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).your_last_name_must_include,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 12.sp,
                color: AppColors.blackColor,
              ),
        ),
        16.h.verticalSpace,
        _ValidationItem(
          text: Localized.of(context)
              .at_least_min_length_characters(minLengthRequired),
          isValid: hasMinLength,
        ),
      ],
    );
  }
}

class PhoneValidationWidget extends StatelessWidget {
  final String phoneNumber;
  final Country? selectedCountry;

  const PhoneValidationWidget({
    super.key,
    required this.phoneNumber,
    required this.selectedCountry,
  });

  bool get isValidFormat {
    if (selectedCountry == null || phoneNumber.isEmpty) {
      return false;
    }

    String? validationResult =
        validatePhoneNumber(phoneNumber, selectedCountry!.phoneCode);
    return validationResult == null;
  }

  @override
  Widget build(BuildContext context) {
    if (selectedCountry == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).your_phone_number_must_be,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 12.sp,
                color: AppColors.blackColor,
              ),
        ),
        16.h.verticalSpace,
        _ValidationItem(
          text:
              '${Localized.of(context).valid_format_for} ${selectedCountry!.name}',
          isValid: isValidFormat,
        ),
      ],
    );
  }
}

class _ValidationItem extends StatelessWidget {
  final String text;
  final bool isValid;

  const _ValidationItem({
    required this.text,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(4.r),
          width: 20.w,
          height: 20.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isValid ? AppColors.green2ECC71 : AppColors.redE66767,
          ),
          child: Image.asset(
            isValid ? AppImages.validIconPath : AppImages.errorIconPath,
            width: 6.w,
            height: 6.h,
          ),
        ),
        10.w.horizontalSpace,
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.blue64748B,
                ),
          ),
        ),
      ],
    );
  }
}

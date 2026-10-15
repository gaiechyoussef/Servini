import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class CountryPhoneInput extends StatefulWidget {
  final TextEditingController phoneController;
  final FocusNode? phoneFocusNode;
  final String? label;
  final String? hintText;
  final Function(Country)? onCountrySelected;
  final Country? initialCountry;
  final String? Function(String?)? validator;
  final bool enabled;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;

  const CountryPhoneInput({
    super.key,
    required this.phoneController,
    this.phoneFocusNode,
    this.label,
    this.hintText,
    this.onCountrySelected,
    this.initialCountry,
    this.validator,
    this.enabled = true,
    this.suffixIcon, // Added to constructor
    this.onChanged,
  });

  @override
  State<CountryPhoneInput> createState() => _CountryPhoneInputState();
}

class _CountryPhoneInputState extends State<CountryPhoneInput> {
  Country? _selectedCountry;
  late FocusNode _phoneFocusNode;
  bool _isCountryPickerFocused = false;

  @override
  void initState() {
    super.initState();
    _selectedCountry = widget.initialCountry ?? Country.parse('TN');
    _phoneFocusNode = widget.phoneFocusNode ?? FocusNode();

    // Listen to focus changes to update border colors
    _phoneFocusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    if (widget.phoneFocusNode == null) {
      _phoneFocusNode.dispose();
    }
    super.dispose();
  }

  void _showCountryPicker() {
    if (!widget.enabled) return;

    setState(() {
      _isCountryPickerFocused = true;
    });

    final screenHeight = MediaQuery.of(context).size.height;
    final halfScreenHeight = screenHeight * 0.8;

    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country country) {
        setState(() {
          _selectedCountry = country;
          _isCountryPickerFocused = false;
        });
        if (widget.onCountrySelected != null) {
          widget.onCountrySelected!(country);
        }
      },
      onClosed: () {
        setState(() {
          _isCountryPickerFocused = false;
        });
      },
      moveAlongWithKeyboard: false,
      countryListTheme: CountryListThemeData(
        borderRadius: AppBorderRadius.smallBorderRadius,
        bottomSheetHeight: halfScreenHeight,
        inputDecoration: InputDecoration(
          labelText: Localized.of(context).search,
          hintText: Localized.of(context).search,
          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.primaryColor,
          ),
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            letterSpacing: 0.15,
            fontSize: 16,
            height: 1,
            color: AppColors.black354665,
            fontFamily: 'Poppins',
          ),
          hintStyle: const TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16,
            height: 1,
            color: AppColors.blue64748B,
            fontFamily: 'Poppins',
          ),
          enabledBorder: const OutlineInputBorder(
            borderRadius: AppBorderRadius.smallBorderRadius,
            borderSide: BorderSide(
              color: AppColors.blue64748B,
              width: 1,
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: AppBorderRadius.smallBorderRadius,
            borderSide: BorderSide(
              color: Colors.blueAccent,
              width: 1,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        searchTextStyle: const TextStyle(
          color: AppColors.black354665,
          fontSize: 16,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
        ),
        textStyle: const TextStyle(
          color: AppColors.black354665,
          fontSize: 16,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Color _getCountryPickerBorderColor() {
    if (!widget.enabled) {
      return AppColors.blue64748B;
    }
    if (_isCountryPickerFocused) {
      return Colors.blueAccent;
    }
    return AppColors.blue64748B;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.black354665,
              fontFamily: 'Poppins',
            ),
          ),
          6.h.verticalSpace,
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: _showCountryPicker,
              child: Container(
                // Use the same padding as your app's input theme
                padding: EdgeInsets.only(
                  left: 12,
                  right: 12,
                  top: 13.h,
                  bottom: 13.h,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _getCountryPickerBorderColor(),
                    width: 1,
                  ),
                  borderRadius: AppBorderRadius.smallBorderRadius,
                  color: widget.enabled ? Colors.white : Colors.grey[50],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (_selectedCountry != null)
                      Text(
                        _selectedCountry!.flagEmoji,
                        style: const TextStyle(fontSize: 20),
                      ),
                    SizedBox(width: 6.w),
                    Text(
                      '+${_selectedCountry?.phoneCode ?? '216'}',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        height: 1,
                        color: AppColors.blue64748B,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    SizedBox(width: 4.w),
                    SvgPicture.asset(
                      AppImages.dropDownIconPath,
                      width: 14.w,
                      height: 7.h,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: InputTextField(
                controller: widget.phoneController,
                focusNode: _phoneFocusNode,
                keyboardType: TextInputType.phone,
                validator: widget.validator,
                enabled: widget.enabled,
                hintText: Localized.of(context).phone_number,
                label: Localized.of(context).phone_number,
                withLabel: false,
                suffixIcon: widget.suffixIcon,
                onChanged: widget.onChanged,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

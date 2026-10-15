import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/utils/device_extensions.dart';

class OtpInputWidget extends StatefulWidget {
  final int length;
  final void Function(String) onCompleted;

  const OtpInputWidget({
    super.key,
    this.length = 5,
    required this.onCompleted,
  });

  @override
  State<OtpInputWidget> createState() => OtpInputWidgetState();
}

class OtpInputWidgetState extends State<OtpInputWidget> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers =
        List.generate(widget.length, (index) => TextEditingController());
    _focusNodes = List.generate(widget.length, (index) => FocusNode());
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void clear() {
    for (final controller in _controllers) {
      controller.clear();
    }
    if (_focusNodes.isNotEmpty) {
      _focusNodes.first.requestFocus();
    }
    setState(() {}); // Add this to update the UI after clearing
  }

  void _distributeOtp(String otp) {
    final digits = otp.replaceAll(RegExp(r'\D'), '');
    int digitIndex = 0;

    for (int i = 0; i < widget.length && digitIndex < digits.length; i++) {
      // Only fill empty controllers
      if (_controllers[i].text.isEmpty) {
        _controllers[i].text = digits[digitIndex];
        digitIndex++;
      }
    }

    // Move focus
    if (digitIndex > 0) {
      final nextIndex =
          digitIndex < widget.length ? digitIndex : widget.length - 1;
      _focusNodes[nextIndex].requestFocus();
    }

    _checkCompletion();
    setState(() {}); // Add this to update the UI after distributing OTP
  }

  void _checkCompletion() {
    final otp = _controllers.map((c) => c.text).join();
    if (otp.length == widget.length &&
        otp.replaceAll(RegExp(r'\D'), '').length == widget.length) {
      widget.onCompleted(otp);
    }
  }

  void _onChanged(String value, int index) {
    if (value.length > 1) {
      _distributeOtp(value);
      return;
    }

    if (value.isNotEmpty) {
      if (!RegExp(r'^\d$').hasMatch(value)) {
        _controllers[index].clear();
        setState(() {}); // Add setState here
        return;
      }
      if (index < widget.length - 1) {
        _focusNodes[index + 1].requestFocus();
      }
    } else {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }

    _checkCompletion();
    setState(() {}); // Add this to trigger rebuild and update border colors
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];
    for (int index = 0; index < widget.length; index++) {
      children.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: SizedBox(
            width: context.isTablet ? 85.w : 70.w,
            child: TextFormField(
              maxLength: 1,
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                color: context.read<MainAppBloc>().state.isDarkMode
                    ? AppColors.whiteColor
                    : AppColors.blackColor,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: context.read<MainAppBloc>().state.isDarkMode
                    ? AppColors.black131216
                    : AppColors.whiteColor,
                counterText: emptyString,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 27.h),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20.r)),
                  borderSide: BorderSide(
                    color: _controllers[index].text.isNotEmpty
                        ? AppColors.primaryColor
                        : AppColors.greyD0D0D0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20.r)),
                  borderSide: const BorderSide(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              onChanged: (value) => _onChanged(value, index),
            ),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }
}

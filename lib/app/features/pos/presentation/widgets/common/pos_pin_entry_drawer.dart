import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class POSPinEntryDrawer extends StatefulWidget {
  final VoidCallback? onSuccess;
  final VoidCallback? onCancel;

  const POSPinEntryDrawer({
    super.key,
    this.onSuccess,
    this.onCancel,
  });

  @override
  State<POSPinEntryDrawer> createState() => _POSPinEntryDrawerState();
}

class _POSPinEntryDrawerState extends State<POSPinEntryDrawer> {
  String _pin = '';
  final int _maxPinLength = 4;

  void _addDigit(String digit) {
    if (_pin.length < _maxPinLength) {
      setState(() {
        _pin += digit;
      });

      if (_pin.length == _maxPinLength) {
        _verifyPin();
      }
    }
  }

  void _removeDigit() {
    if (_pin.isNotEmpty) {
      setState(() {
        _pin = _pin.substring(0, _pin.length - 1);
      });
    }
  }

  void _verifyPin() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        if (_pin.length == 4) {
          widget.onSuccess?.call();
        } else {
          _showError();
        }
      }
    });
  }

  void _showError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Invalid PIN. Please try again.'),
        backgroundColor: AppColors.redE14D5A,
      ),
    );
    setState(() {
      _pin = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black080D1C.withOpacity(0.8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/bg_placeholder_image.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.black080D1C.withOpacity(0.7),
                      AppColors.black080D1C.withOpacity(0.9),
                    ],
                  ),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    color: AppColors.black080D1C.withOpacity(0.3),
                  ),
                ),
              ),
            ),
          ),

          Container(
            width: 400.w,
            decoration: BoxDecoration(
              color: AppColors.black252836,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                bottomLeft: Radius.circular(16.r),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(32.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Enter your PIN',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  SizedBox(height: 32.h),

                  _buildPinDots(),

                  SizedBox(height: 48.h),

                  _buildKeypad(),

                  SizedBox(height: 24.h),

                  TextButton(
                    onPressed: widget.onCancel,
                    child: Text(
                      'Cancel',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.whiteColor,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_maxPinLength, (index) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 8.w),
          width: 16.w,
          height: 16.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index < _pin.length
                ? AppColors.whiteColor
                : AppColors.whiteColor.withOpacity(0.3),
            border: Border.all(
              color: AppColors.whiteColor,
              width: 2,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildKeypad() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildKeypadButton('1'),
            _buildKeypadButton('2'),
            _buildKeypadButton('3'),
          ],
        ),
        SizedBox(height: 16.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildKeypadButton('4'),
            _buildKeypadButton('5'),
            _buildKeypadButton('6'),
          ],
        ),
        SizedBox(height: 16.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildKeypadButton('7'),
            _buildKeypadButton('8'),
            _buildKeypadButton('9'),
          ],
        ),
        SizedBox(height: 16.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildKeypadButton('0'),
            _buildKeypadButton('', isBackspace: true),
          ],
        ),
      ],
    );
  }

  Widget _buildKeypadButton(String digit, {bool isBackspace = false}) {
    return GestureDetector(
      onTap: () {
        if (isBackspace) {
          _removeDigit();
        } else {
          _addDigit(digit);
        }
      },
      child: Container(
        width: 60.w,
        height: 60.w,
        decoration: BoxDecoration(
          color: AppColors.black354665,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: AppColors.whiteColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Center(
          child: isBackspace
              ? Icon(
                  Icons.backspace,
                  color: AppColors.whiteColor,
                  size: 24.sp,
                )
              : Text(
                  digit,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
        ),
      ),
    );
  }
}

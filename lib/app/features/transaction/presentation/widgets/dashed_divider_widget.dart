import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';

class DashedDividerWidget extends StatelessWidget {
  final Color? color;
  final double? strokeWidth;
  final double? dashWidth;
  final double? dashSpace;

  const DashedDividerWidget({
    super.key,
    this.color,
    this.strokeWidth,
    this.dashWidth,
    this.dashSpace,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return CustomPaint(
      painter: DashedLinePainter(
        color: color ?? (isDarkMode ? AppColors.grey595959 : AppColors.blackColor),
        strokeWidth: strokeWidth ?? 1.0,
        dashWidth: dashWidth ?? 4.0,
        dashSpace: dashSpace ?? 4.0,
      ),
      child: Container(
        height: 1.h,
        width: double.infinity,
      ),
        );
      },
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;

  DashedLinePainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashSpace,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    double startX = 0;
    while (startX < size.width) {
      final endX = (startX + dashWidth).clamp(0.0, size.width);
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(endX, size.height / 2),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


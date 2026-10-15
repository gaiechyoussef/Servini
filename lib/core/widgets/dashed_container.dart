import 'package:flutter/material.dart';

class DashedContainer extends StatelessWidget {
  final Widget? child;
  final double width;
  final double? height; // Made optional
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;
  final Color color;
  final double borderRadius;

  const DashedContainer({
    super.key,
    this.child,
    required this.width,
    this.height,
    this.strokeWidth = 1.0,
    this.dashWidth = 4.0,
    this.dashSpace = 4.0,
    this.color = Colors.black,
    this.borderRadius = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    // If height is not specified, let the child determine the size
    if (height == null) {
      return CustomPaint(
        painter: DashedBorderPainter(
          strokeWidth: strokeWidth,
          dashWidth: dashWidth,
          dashSpace: dashSpace,
          color: color,
          borderRadius: borderRadius,
        ),
        child: SizedBox(
          width: width,
          child: child,
        ),
      );
    } else {
      return CustomPaint(
        painter: DashedBorderPainter(
          strokeWidth: strokeWidth,
          dashWidth: dashWidth,
          dashSpace: dashSpace,
          color: color,
          borderRadius: borderRadius,
        ),
        child: SizedBox(
          width: width,
          height: height,
          child: child,
        ),
      );
    }
  }
}

class DashedBorderPainter extends CustomPainter {
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;
  final Color color;
  final double borderRadius;

  DashedBorderPainter({
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashSpace,
    required this.color,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    if (borderRadius > 0) {
      _drawDashedRoundedRect(canvas, size, paint);
    } else {
      _drawDashedRect(canvas, size, paint);
    }
  }

  void _drawDashedRect(Canvas canvas, Size size, Paint paint) {
    // Top border
    _drawDashedLine(canvas, Offset.zero, Offset(size.width, 0), paint);
    // Right border
    _drawDashedLine(
        canvas, Offset(size.width, 0), Offset(size.width, size.height), paint);
    // Bottom border
    _drawDashedLine(
        canvas, Offset(size.width, size.height), Offset(0, size.height), paint);
    // Left border
    _drawDashedLine(canvas, Offset(0, size.height), Offset.zero, paint);
  }

  void _drawDashedRoundedRect(Canvas canvas, Size size, Paint paint) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    final path = Path()..addRRect(rrect);
    final pathMetrics = path.computeMetrics();

    for (final pathMetric in pathMetrics) {
      final totalLength = pathMetric.length;
      double distance = 0;

      while (distance < totalLength) {
        final nextDistance = distance + dashWidth;
        if (nextDistance <= totalLength) {
          final start = pathMetric.getTangentForOffset(distance);
          final end = pathMetric.getTangentForOffset(nextDistance);
          if (start != null && end != null) {
            canvas.drawLine(start.position, end.position, paint);
          }
        }
        distance = nextDistance + dashSpace;
      }
    }
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    final distance = (end - start).distance;
    final dashCount = (distance / (dashWidth + dashSpace)).floor();

    for (int i = 0; i < dashCount; i++) {
      final dashStart =
          start + (end - start) * (i * (dashWidth + dashSpace) / distance);
      final dashEnd = start +
          (end - start) *
              ((i * (dashWidth + dashSpace) + dashWidth) / distance);
      canvas.drawLine(dashStart, dashEnd, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

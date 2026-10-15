import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:srp/app/features/reports/domain/entities/chart_data_entity.dart';
import 'package:srp/config/colors/app_colors.dart';

class PieChartWidget extends StatefulWidget {
  final PieChartDataEntity data;

  const PieChartWidget({
    super.key,
    required this.data,
  });

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {
  int touchedIndex = -1;

  Color _parseColor(String? colorString) {
    if (colorString == null) return AppColors.blue0066FF;
    try {
      return Color(int.parse(colorString.replaceFirst('#', '0xFF')));
    } catch (e) {
      return AppColors.blue0066FF;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.whiteColor : AppColors.blackColor;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight;
        final legendHeight = 60.h;
        final chartHeight = (availableHeight - legendHeight - 18.h).clamp(150.h, 250.h);
        
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Legend
            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: 16.w,
              runSpacing: 12.h,
              children: widget.data.segments.asMap().entries.map((entry) {
                final index = entry.key;
                final segment = entry.value;
                final color = _parseColor(segment.color);
                final isTouched = index == touchedIndex;
                
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: isTouched ? 18.w : 16.w,
                      height: isTouched ? 18.h : 16.h,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    8.w.horizontalSpace,
                    Text(
                      segment.label,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isTouched
                            ? textColor
                            : (isDark ? AppColors.grey8C8C8C : AppColors.blue64748B),
                        fontWeight: isTouched ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
            18.h.verticalSpace,
            // Pie Chart
            SizedBox(
              height: chartHeight,
              child: AspectRatio(
                aspectRatio: 1,
                child: PieChart(
                  PieChartData(
                    pieTouchData: PieTouchData(
                      touchCallback: (FlTouchEvent event, pieTouchResponse) {
                        if (!mounted) return;
                        setState(() {
                          if (!event.isInterestedForInteractions ||
                              pieTouchResponse == null ||
                              pieTouchResponse.touchedSection == null) {
                            touchedIndex = -1;
                            return;
                          }
                          touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
                        });
                      },
                    ),
                    startDegreeOffset: 180,
                    borderData: FlBorderData(show: false),
                    sectionsSpace: 1,
                    centerSpaceRadius: 0,
                    sections: _showingSections(textColor),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  List<PieChartSectionData> _showingSections(Color textColor) {
    return widget.data.segments.asMap().entries.map((entry) {
      final index = entry.key;
      final segment = entry.value;
      final isTouched = index == touchedIndex;
      final color = _parseColor(segment.color);

      // Different radius for each section to create visual variety
      double radius;
      switch (index) {
        case 0:
          radius = 80.r;
          break;
        case 1:
          radius = 65.r;
          break;
        case 2:
          radius = 60.r;
          break;
        case 3:
          radius = 70.r;
          break;
        default:
          radius = 75.r;
      }

      return PieChartSectionData(
        color: color,
        value: segment.value,
        title: '',
        radius: radius,
        titlePositionPercentageOffset: 0.55,
        borderSide: isTouched
            ? BorderSide(
                color: AppColors.whiteColor,
                width: 6,
              )
            : BorderSide(
                color: AppColors.whiteColor.withValues(alpha: 0),
              ),
      );
    }).toList();
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:srp/app/features/reports/domain/entities/chart_data_entity.dart';
import 'package:srp/config/colors/app_colors.dart';

class SimpleBarChartWidget extends StatelessWidget {
  final List<ChartDataEntity> data;
  final double? maxY;
  final String? yAxisLabel;
  final Color? barColor;

  const SimpleBarChartWidget({
    super.key,
    required this.data,
    this.maxY,
    this.yAxisLabel,
    this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.grey8C8C8C : AppColors.blue64748B;
    final gridColor = isDark
        ? AppColors.grey4A4A4A
        : AppColors.greyD0D0D0;

    // Calculate max value for Y axis
    double calculatedMaxY = maxY ?? 0;
    if (calculatedMaxY == 0) {
      for (var item in data) {
        if (item.value > calculatedMaxY) {
          calculatedMaxY = item.value;
        }
      }
      calculatedMaxY = (calculatedMaxY * 1.2).ceilToDouble();
    }

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: calculatedMaxY,
        minY: 0,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (group) => isDark
                ? AppColors.black252836
                : AppColors.whiteColor,
            tooltipPadding: EdgeInsets.all(8.w),
            tooltipMargin: 8.h,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final item = data[groupIndex];
              return BarTooltipItem(
                '${item.value.toStringAsFixed(0)} ${item.label}',
                TextStyle(
                  color: isDark ? AppColors.whiteColor : AppColors.blackColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= 0 && value.toInt() < data.length) {
                  return Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      data[value.toInt()].label,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }
                return const Text('');
              },
              reservedSize: 50.h,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 50.w,
              getTitlesWidget: (value, meta) {
                if (value % (calculatedMaxY / 5) == 0) {
                  return Text(
                    value.toStringAsFixed(0),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: calculatedMaxY / 5,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: gridColor,
              strokeWidth: 1,
            );
          },
        ),
        borderData: FlBorderData(
          show: true,
          border: Border(
            bottom: BorderSide(
              color: gridColor,
              width: 1,
            ),
            left: BorderSide(
              color: gridColor,
              width: 1,
            ),
          ),
        ),
        barGroups: data.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          Color finalColor;
          if (barColor != null) {
            finalColor = barColor!;
          } else if (item.color != null) {
            finalColor = Color(int.parse(item.color!.replaceFirst('#', '0xFF')));
          } else {
            finalColor = isDark ? AppColors.blue4B72D2 : AppColors.blue0066FF;
          }
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: item.value,
                color: finalColor,
                width: 20.w,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(4.r),
                  topRight: Radius.circular(4.r),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}


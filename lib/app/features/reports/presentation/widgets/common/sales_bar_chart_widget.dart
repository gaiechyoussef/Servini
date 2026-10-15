import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:srp/app/features/reports/domain/entities/chart_data_entity.dart';
import 'package:srp/config/colors/app_colors.dart';

class SalesBarChartWidget extends StatefulWidget {
  final List<BarChartDataEntity> data;
  final double? maxY;
  final bool isMainChart;

  const SalesBarChartWidget({
    super.key,
    required this.data,
    this.maxY,
    this.isMainChart = false,
  });

  @override
  State<SalesBarChartWidget> createState() => _SalesBarChartWidgetState();
}

class _SalesBarChartWidgetState extends State<SalesBarChartWidget> {
  int touchedGroupIndex = -1;
  List<BarChartGroupData>? _cachedRawBarGroups;
  bool? _cachedIsDark;
  List<BarChartDataEntity>? _cachedData;

  @override
  void didUpdateWidget(SalesBarChartWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Invalidate cache if data changed
    if (oldWidget.data != widget.data) {
      _cachedRawBarGroups = null;
      _cachedData = null;
    }
  }

  List<BarChartGroupData> _buildBarGroups(bool isDark) {
    return widget.data.asMap().entries.map((entry) {
      final index = entry.key;
      final period = entry.value;

      return BarChartGroupData(
        x: index,
        barsSpace: 4,
        barRods: period.bars.asMap().entries.map((barEntry) {
          final barIndex = barEntry.key;
          final bar = barEntry.value;
          final barColor = barIndex == 0
              ? (isDark ? AppColors.blue4B72D2 : AppColors.blue0066FF)
              : (isDark ? AppColors.blue002863 : AppColors.blue4B72D2);

          return BarChartRodData(
            toY: bar.value,
            color: barColor,
            width: widget.isMainChart ? 10.w : 5.w,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32.r),
              topRight: Radius.circular(32.r),
            ),
          );
        }).toList(),
      );
    }).toList();
  }

  double _calculateMaxY() {
    double calculatedMaxY = widget.maxY ?? 0;
    if (calculatedMaxY == 0) {
      for (var period in widget.data) {
        for (var bar in period.bars) {
          if (bar.value > calculatedMaxY) {
            calculatedMaxY = bar.value;
          }
        }
      }
      calculatedMaxY = (calculatedMaxY * 1.2).ceilToDouble();
    }
    return calculatedMaxY;
  }

  Color _getAverageColor(bool isDark) {
    final color1 = isDark ? AppColors.blue4B72D2 : AppColors.blue0066FF;
    final color2 = isDark ? AppColors.blue002863 : AppColors.blue4B72D2;

    // Calculate average color
    return Color.fromRGBO(
      ((color1.red + color2.red) / 2).round(),
      ((color1.green + color2.green) / 2).round(),
      ((color1.blue + color2.blue) / 2).round(),
      1.0,
    );
  }

  List<BarChartGroupData> _getBarGroups(bool isDark) {
    // Cache bar groups to avoid rebuilding on every build call
    if (_cachedRawBarGroups == null || 
        _cachedIsDark != isDark || 
        _cachedData != widget.data) {
      _cachedRawBarGroups = _buildBarGroups(isDark);
      _cachedIsDark = isDark;
      _cachedData = widget.data;
    }
    return _cachedRawBarGroups!;
  }

  List<BarChartGroupData> _getShowingBarGroups(bool isDark, Color avgColor) {
    final rawBarGroups = _getBarGroups(isDark);
    
    if (touchedGroupIndex == -1 || touchedGroupIndex >= rawBarGroups.length) {
      return List.of(rawBarGroups);
    }

    // If a group is touched, show average line
    final showingBarGroups = List<BarChartGroupData>.from(rawBarGroups);
    
    // Calculate average from original values
    var sum = 0.0;
    for (final rod in rawBarGroups[touchedGroupIndex].barRods) {
      sum += rod.toY;
    }
    final avg = sum / rawBarGroups[touchedGroupIndex].barRods.length;

    // Update the touched group to show average
    showingBarGroups[touchedGroupIndex] =
        showingBarGroups[touchedGroupIndex].copyWith(
      barRods: showingBarGroups[touchedGroupIndex].barRods.map((rod) {
        return rod.copyWith(
          toY: avg,
          color: avgColor,
        );
      }).toList(),
    );
    
    return showingBarGroups;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.grey8C8C8C : AppColors.blue64748B;
    final gridColor = isDark ? AppColors.grey4A4A4A : AppColors.greyD0D0D0;
    final calculatedMaxY = _calculateMaxY();
    final avgColor = _getAverageColor(isDark);
    final showingBarGroups = _getShowingBarGroups(isDark, avgColor);

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: calculatedMaxY,
        minY: 0,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (group) =>
                isDark ? AppColors.black252836 : AppColors.whiteColor,
            tooltipPadding: EdgeInsets.all(8.w),
            tooltipMargin: 8.h,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              if (groupIndex >= 0 && groupIndex < widget.data.length) {
                final barData = widget.data[groupIndex];
                if (rodIndex >= 0 && rodIndex < barData.bars.length) {
                  final bar = barData.bars[rodIndex];
                  return BarTooltipItem(
                    '${bar.label.toUpperCase()} ${bar.value.toStringAsFixed(1)}',
                    TextStyle(
                      color:
                          isDark ? AppColors.whiteColor : AppColors.blackColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  );
                }
              }
              return null;
            },
          ),
          touchCallback: (FlTouchEvent event, response) {
            if (!mounted) return;
            
            if (response == null || response.spot == null) {
              if (touchedGroupIndex != -1) {
                setState(() {
                  touchedGroupIndex = -1;
                });
              }
              return;
            }

            final newTouchedIndex = response.spot!.touchedBarGroupIndex;

            if (!event.isInterestedForInteractions) {
              if (touchedGroupIndex != -1) {
                setState(() {
                  touchedGroupIndex = -1;
                });
              }
              return;
            }

            if (touchedGroupIndex != newTouchedIndex) {
              setState(() {
                touchedGroupIndex = newTouchedIndex;
              });
            }
          },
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
                if (value.toInt() >= 0 && value.toInt() < widget.data.length) {
                  return Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      widget.data[value.toInt()].period,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
                return const Text('');
              },
              reservedSize: 40.h,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 50.w,
              getTitlesWidget: (value, meta) {
                if (value % (calculatedMaxY / 5) == 0) {
                  return Text(
                    '${(value / 1000).toStringAsFixed(value >= 1000 ? 0 : 1)}K',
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
        barGroups: showingBarGroups,
      ),
    );
  }
}

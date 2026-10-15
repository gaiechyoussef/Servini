import 'package:equatable/equatable.dart';

class ChartDataEntity extends Equatable {
  final String label;
  final double value;
  final String? color;

  const ChartDataEntity({
    required this.label,
    required this.value,
    this.color,
  });

  @override
  List<Object?> get props => [label, value, color];
}

class BarChartDataEntity extends Equatable {
  final String period;
  final List<ChartDataEntity> bars;

  const BarChartDataEntity({
    required this.period,
    required this.bars,
  });

  @override
  List<Object?> get props => [period, bars];
}

class PieChartDataEntity extends Equatable {
  final List<ChartDataEntity> segments;

  const PieChartDataEntity({
    required this.segments,
  });

  @override
  List<Object?> get props => [segments];
}


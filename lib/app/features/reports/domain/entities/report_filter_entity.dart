enum ReportFilterType {
  daily,
  weekly,
  monthly,
  yearly,
}

extension ReportFilterTypeExtension on ReportFilterType {
  String get displayName {
    switch (this) {
      case ReportFilterType.daily:
        return 'Daily';
      case ReportFilterType.weekly:
        return 'Weekly';
      case ReportFilterType.monthly:
        return 'Monthly';
      case ReportFilterType.yearly:
        return 'Yearly';
    }
  }
}


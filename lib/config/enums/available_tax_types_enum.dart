enum AvailableTaxTypesEnum {
  seven,
  nineteen,
}

extension AvailableTaxTypesExtension on AvailableTaxTypesEnum {
  String toPercentageString() {
    switch (this) {
      case AvailableTaxTypesEnum.seven:
        return '7%';
      case AvailableTaxTypesEnum.nineteen:
        return '19%';
    }
  }
}

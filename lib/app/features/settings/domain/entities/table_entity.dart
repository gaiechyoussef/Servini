class TableEntity {
  final String tableName;
  int personsPerTable;
  bool isSelected;
  TableEntity({
    required this.tableName,
    required this.personsPerTable,
    this.isSelected = false,
  });
}

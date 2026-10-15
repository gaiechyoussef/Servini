/// Represents a category group in the catalogue
class CatalogueCategoryGroup {
  final String id;
  final String label;
  final List<String> subCategoryIds;

  CatalogueCategoryGroup({
    required this.id,
    required this.label,
    required this.subCategoryIds,
  });
}


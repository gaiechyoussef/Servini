import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/data/sample_catalogue_menu.dart';
import 'package:srp/app/features/pos/domain/entities/catalogue_category_group.dart';

/// Helper class for catalogue-related operations
class CatalogueHelper {
  /// Build category groups from catalogue data
  static List<CatalogueCategoryGroup> buildGroups(POSCatalogue catalogue) {
    final categoriesRaw =
        (bowlnroll['categories'] as Map<String, dynamic>? ?? {});
    final groups = <CatalogueCategoryGroup>[];

    for (final entry in categoriesRaw.entries) {
      final sub = entry.value['sub'] as Map<String, dynamic>?;
      if (sub != null && sub.isNotEmpty) {
        groups.add(
          CatalogueCategoryGroup(
            id: entry.key,
            label: (entry.value['nam'] as String? ?? entry.key)
                .split(' ')
                .map((word) => word.isNotEmpty
                    ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
                    : '')
                .join(' '),
            subCategoryIds: sub.keys.toList(),
          ),
        );
      }
    }

    if (groups.isEmpty && catalogue.categories.isNotEmpty) {
      for (final entry in catalogue.categories.entries) {
        if (entry.value.itemIndices != null) {
          groups.add(
            CatalogueCategoryGroup(
              id: entry.key,
              label: entry.value.name,
              subCategoryIds: const [],
            ),
          );
        }
      }
    }
    return groups;
  }

  /// Resolve items based on selected category and search query
  static List<MenuItem> resolveItems({
    required POSCatalogue catalogue,
    required List<CatalogueCategoryGroup> groups,
    required int selectedGroupIndex,
    String? selectedSubCategoryId,
    String searchQuery = '',
  }) {
    if (groups.isEmpty) return [];

    final group = groups[selectedGroupIndex];
    List<MenuItem> baseItems = [];
    if (group.subCategoryIds.isEmpty) {
      final cat = catalogue.categories[group.id];
      if (cat != null) {
        baseItems = cat.getItems(catalogue.items);
      }
    } else if (selectedSubCategoryId != null) {
      final category = catalogue.categories[selectedSubCategoryId];
      if (category != null) {
        baseItems = category.getItems(catalogue.items);
      }
    }

    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return baseItems;
    }
    return baseItems
        .where((item) => item.name.toLowerCase().contains(query))
        .toList();
  }
}


class POSCatalogue {
  final String label;
  final Map<String, Category> categories;
  final Map<String, MenuItem> items; 
  final Map<String, MenuOption> options; 
  final Map<String, MenuChoice> choices;
  final String? createdBy;
  final String? createdAt;

  POSCatalogue({
    required this.label,
    required this.categories,
    required this.items, 
    required this.options,
    required this.choices, 
    this.createdBy,
    this.createdAt,
  });

  factory POSCatalogue.fromMapEntry(MapEntry<String, dynamic> entry) {
    final data = entry.value;
    final choices = <String, MenuChoice>{};
    if (data['choices'] != null) {
      final choicesData = data['choices'] as Map<String, dynamic>;
      for (final choiceEntry in choicesData.entries) {
        try {
          choices[choiceEntry.key] =
              MenuChoice.fromMap(choiceEntry.key, choiceEntry.value);
        } catch (e) {
          print('Error parsing choice ${choiceEntry.key}: $e');
        }
      }
    }

    final options = <String, MenuOption>{};

    final items = <String, MenuItem>{};
    if (data['items'] != null) {
      final itemsData = data['items'] as Map<String, dynamic>;
      for (final itemEntry in itemsData.entries) {
        try {
          items[itemEntry.key] =
              MenuItem.fromMap(itemEntry.key, itemEntry.value);
        } catch (e) {
          print('Error parsing item ${itemEntry.key}: $e');
        }
      }
    }

    return POSCatalogue(
      label: data['label'] ?? '',
      categories: (data['categories'] as Map<String, dynamic>?)?.map(
            (key, value) => MapEntry(key, Category.fromMap(key, value, items)),
          ) ??
          {},
      items: items, 
      options: options,
      choices: choices,
      createdBy: data['createdBy'],
      createdAt: data['createdAt'],
    );
  }
}

class Category {
  final String id;
  final String name;
  final Map<String, int>? itemIndices; 
  final String? imageUrl;

  Category({
    required this.id,
    required this.name,
    this.itemIndices,
    this.imageUrl,
  });

  factory Category.fromMap(
      String id, Map<String, dynamic> data, Map<String, MenuItem> allItems) {
    return Category(
      id: id,
      name: data['nam'] ?? '',
      itemIndices: (data['itm'] as Map<String, dynamic>?)?.map(
        (key, value) => MapEntry(key, value as int),
      ),
      imageUrl: data['pos']?['img'],
    );
  }

  List<MenuItem> getItems(Map<String, MenuItem> allItems) {
    if (itemIndices == null) return [];

    List<MenuItem> items = [];
    for (final itemId in itemIndices!.keys) {
      if (allItems.containsKey(itemId)) {
        items.add(allItems[itemId]!);
      }
    }
    return items;
  }
}

class MenuItem {
  final String id;
  final String name;
  final double price;
  final String? description;
  final String? imageUrl;
  final List<String> optionIds;
  final List<String> choiceIds;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    this.description,
    this.imageUrl,
    this.optionIds = const [],
    this.choiceIds = const [],
  });

  bool get hasChoices => choiceIds.isNotEmpty;
  bool get hasOptions => optionIds.isNotEmpty;


  factory MenuItem.fromMap(String id, Map<String, dynamic> data) {
    double price = 0.0;
    try {
      if (data['pri'] != null &&
          data['pri'] is Map &&
          data['pri']['v'] != null) {
        price = (data['pri']['v'] as num).toDouble();
      } else if (data['prc'] != null &&
          data['prc'] is Map &&
          data['prc']['v'] != null) {
        price = (data['prc']['v'] as num).toDouble();
      }
    } catch (e) {
      print('Error parsing price for item $id: $e');
    }

    List<String> optionIds = [];
    try {
      if (data['opt'] != null && data['opt'] is Map<String, dynamic>) {
        optionIds = data['opt'].keys.toList();
      }
    } catch (e) {
      print('Error parsing option IDs for item $id: $e');
    }

    List<String> choiceIds = [];
    return MenuItem(
      id: id,
      name: data['nam'] ?? 'Unknown Item',
      price: price,
      description: data['dsc'],
      imageUrl: data['pos']?['img'] ?? data['img'],
      optionIds: optionIds,
      choiceIds: choiceIds,
    );
  }
}

class MenuOption {
  final String id;
  final String name;
  final List<String>? defaultValues;
  final int? min;
  final int? max;
  final Map<String, String>? choices;

  MenuOption({
    required this.id,
    required this.name,
    this.defaultValues,
    this.min,
    this.max,
    this.choices,
  });

  factory MenuOption.fromMap(String id, Map<String, dynamic> data) {
    return MenuOption(
      id: id,
      name: data['nam'] ?? '',
      defaultValues: (data['def'] as List<dynamic>?)?.cast<String>(),
      min: data['min'],
      max: data['max'],
      choices: (data['chs'] as Map<String, dynamic>?)?.map(
        (key, value) => MapEntry(key, key),
      ),
    );
  }
}

class MenuChoice {
  final String id;
  final String name;
  final double? price;

  MenuChoice({
    required this.id,
    required this.name,
    this.price,
  });

  factory MenuChoice.fromMap(String id, Map<String, dynamic> data) {
    double? price;
    try {
      if (data['pri'] != null &&
          data['pri'] is Map &&
          data['pri']['v'] != null) {
        price = (data['pri']['v'] as num).toDouble();
      } else if (data['prc'] != null &&
          data['prc'] is Map &&
          data['prc']['v'] != null) {
        price = (data['prc']['v'] as num).toDouble();
      }
    } catch (e) {
      print('Error parsing choice price for $id: $e');
    }

    return MenuChoice(
      id: id,
      name: data['nam'] ?? '',
      price: price,
    );
  }
}

class OnlineMenu {
  final String id;
  final String location;
  final String language;
  final String linkedCatalogue;
  final String type;
  final Map<String, MenuPage> pages;

  OnlineMenu({
    required this.id,
    required this.location,
    required this.language,
    required this.linkedCatalogue,
    required this.type,
    required this.pages,
  });

  factory OnlineMenu.fromMap(Map<String, dynamic> data) {
    return OnlineMenu(
      id: data['id'] ?? '',
      location: data['location'] ?? '',
      language: data['language'] ?? '',
      linkedCatalogue: data['linked_catalogue'] ?? '',
      type: data['type'] ?? '',
      pages: (data['pages'] as Map<String, dynamic>?)?.map(
            (key, value) => MapEntry(key, MenuPage.fromMap(key, value)),
          ) ??
          {},
    );
  }
}

class MenuPage {
  final String id;
  final String name;
  final Map<String, int>? categories;
  final int? index;

  MenuPage({
    required this.id,
    required this.name,
    this.categories,
    this.index,
  });

  factory MenuPage.fromMap(String id, Map<String, dynamic> data) {
    return MenuPage(
      id: id,
      name: data['nam'] ?? '',
      categories: (data['cat'] as Map<String, dynamic>?)?.map(
        (key, value) => MapEntry(key, value as int),
      ),
      index: data['ind'],
    );
  }
}

class OrderItemModel {
  final String id;
  final String name;
  final double basePrice;
  final List<String> extras;
  final String? notes;
  int quantity;
  final DateTime addedAt;

  OrderItemModel({
    required this.id,
    required this.name,
    required this.basePrice,
    this.extras = const [],
    this.notes,
    this.quantity = 1,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  double get totalPrice => basePrice * quantity;
  
  String get displayName {
    if (extras.isNotEmpty) {
      return '$name (${extras.join(', ')})';
    }
    return name;
  }

  OrderItemModel copyWith({
    String? id,
    String? name,
    double? basePrice,
    List<String>? extras,
    String? notes,
    int? quantity,
    DateTime? addedAt,
  }) {
    return OrderItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      basePrice: basePrice ?? this.basePrice,
      extras: extras ?? this.extras,
      notes: notes ?? this.notes,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
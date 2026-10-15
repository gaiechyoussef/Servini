class ZoneEntity {
  final String id;
  final String? image;
  final String name;
  final String status;
  final List<TableEntity> tables;

  ZoneEntity({
    required this.id,
    this.image,
    required this.name,
    required this.status,
    required this.tables,
  });

  factory ZoneEntity.fromJson(Map<String, dynamic> json) {
    return ZoneEntity(
      id: json['id'] as String,
      image: json['image'] as String?,
      name: json['name'] as String,
      status: json['status'] as String,
      tables: (json['tables'] as List<dynamic>?)
              ?.map((table) => TableEntity.fromJson(table))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'status': status,
      'tables': tables.map((table) => table.toJson()).toList(),
    };
  }
}

class TableEntity {
  final int capacity;
  final String id;
  final String name;
  final String status;

  TableEntity({
    required this.capacity,
    required this.id,
    required this.name,
    required this.status,
  });

  factory TableEntity.fromJson(Map<String, dynamic> json) {
    return TableEntity(
      capacity: json['capacity'] as int,
      id: json['id'] as String,
      name: json['name'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'capacity': capacity,
      'id': id,
      'name': name,
      'status': status,
    };
  }
}

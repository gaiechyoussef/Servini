class PreparationStepEntity {
  final String? id;
  final String? stepName;
  final String? description;
  final String? time; // e.g., "12 min"

  PreparationStepEntity({
    this.id,
    this.stepName,
    this.description,
    this.time,
  });

  factory PreparationStepEntity.fromJson(Map<String, dynamic> json) {
    return PreparationStepEntity(
      id: json['id'] as String?,
      stepName: json['stepName'] as String?,
      description: json['description'] as String?,
      time: json['time'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'stepName': stepName,
      'description': description,
      'time': time,
    };
  }
}


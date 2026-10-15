import 'package:equatable/equatable.dart';

class AssistRequest extends Equatable {
  final String id;
  final String tableNumber;
  final String customerName;
  final String? avatarUrl;
  final String note;
  final DateTime requestedAt;
  final bool isCompleted;

  const AssistRequest({
    required this.id,
    required this.tableNumber,
    required this.customerName,
    this.avatarUrl,
    required this.note,
    required this.requestedAt,
    this.isCompleted = false,
  });

  AssistRequest copyWith({
    String? id,
    String? tableNumber,
    String? customerName,
    String? avatarUrl,
    String? note,
    DateTime? requestedAt,
    bool? isCompleted,
  }) {
    return AssistRequest(
      id: id ?? this.id,
      tableNumber: tableNumber ?? this.tableNumber,
      customerName: customerName ?? this.customerName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      note: note ?? this.note,
      requestedAt: requestedAt ?? this.requestedAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [
        id,
        tableNumber,
        customerName,
        avatarUrl,
        note,
        requestedAt,
        isCompleted,
      ];
}
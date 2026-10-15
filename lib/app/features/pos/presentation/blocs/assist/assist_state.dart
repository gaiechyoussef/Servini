import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/assist_request.dart';

abstract class AssistState extends Equatable {
  const AssistState();

  @override
  List<Object?> get props => [];
}

class AssistInitial extends AssistState {}

class AssistActive extends AssistState {
  final Map<String, AssistRequest> requests;

  const AssistActive({required this.requests});

  AssistActive copyWith({
    Map<String, AssistRequest>? requests,
  }) {
    return AssistActive(
      requests: requests ?? this.requests,
    );
  }

  List<AssistRequest> get pendingRequests =>
      requests.values.where((r) => !r.isCompleted).toList();

  List<AssistRequest> get completedRequests =>
      requests.values.where((r) => r.isCompleted).toList();

  bool get hasPendingRequests => pendingRequests.isNotEmpty;

  @override
  List<Object?> get props => [requests];
}
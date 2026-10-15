import 'package:equatable/equatable.dart';

abstract class AssistEvent extends Equatable {
  const AssistEvent();

  @override
  List<Object?> get props => [];
}

class InitializeAssistRequests extends AssistEvent {
  const InitializeAssistRequests();
}

class CreateAssistRequest extends AssistEvent {
  final String tableNumber;
  final String customerName;
  final String? avatarUrl;
  final String note;

  const CreateAssistRequest({
    required this.tableNumber,
    required this.customerName,
    this.avatarUrl,
    required this.note,
  });

  @override
  List<Object?> get props => [tableNumber, customerName, avatarUrl, note];
}

class CompleteAssistRequest extends AssistEvent {
  final String requestId;

  const CompleteAssistRequest(this.requestId);

  @override
  List<Object?> get props => [requestId];
}

class CompleteMultipleAssistRequests extends AssistEvent {
  final List<String> requestIds;

  const CompleteMultipleAssistRequests(this.requestIds);

  @override
  List<Object?> get props => [requestIds];
}
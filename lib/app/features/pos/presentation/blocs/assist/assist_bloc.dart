import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/assist_request.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_state.dart';

class AssistBloc extends Bloc<AssistEvent, AssistState> {
  AssistBloc() : super(AssistInitial()) {
    on<InitializeAssistRequests>(_onInitializeAssistRequests);
    on<CreateAssistRequest>(_onCreateAssistRequest);
    on<CompleteAssistRequest>(_onCompleteAssistRequest);
    on<CompleteMultipleAssistRequests>(_onCompleteMultipleAssistRequests);
  }

  void _onInitializeAssistRequests(
    InitializeAssistRequests event,
    Emitter<AssistState> emit,
  ) {
    final requests = <String, AssistRequest>{
      'assist_1': AssistRequest(
        id: 'assist_1',
        tableNumber: 'T1-13',
        customerName: 'Semi',
        avatarUrl:
            'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
        note: '11:00 PM',
        requestedAt: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      'assist_2': AssistRequest(
        id: 'assist_2',
        tableNumber: 'T1-14',
        customerName: 'Ahmed Ben Ali',
        avatarUrl:
            'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
        note: 'Need help with menu',
        requestedAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    };

    emit(AssistActive(requests: requests));
  }

  void _onCreateAssistRequest(
    CreateAssistRequest event,
    Emitter<AssistState> emit,
  ) {
    if (state is! AssistActive) {
      emit(AssistActive(requests: {}));
    }

    final currentState = state as AssistActive;
    final requestId = 'assist_${DateTime.now().millisecondsSinceEpoch}';
    final request = AssistRequest(
      id: requestId,
      tableNumber: event.tableNumber,
      customerName: event.customerName,
      avatarUrl: event.avatarUrl,
      note: event.note,
      requestedAt: DateTime.now(),
    );

    final updatedRequests = Map<String, AssistRequest>.from(currentState.requests)
      ..[requestId] = request;

    emit(currentState.copyWith(requests: updatedRequests));
  }

  void _onCompleteAssistRequest(
    CompleteAssistRequest event,
    Emitter<AssistState> emit,
  ) {
    if (state is! AssistActive) return;

    final currentState = state as AssistActive;
    final request = currentState.requests[event.requestId];

    if (request == null) return;

    final updatedRequest = request.copyWith(isCompleted: true);
    final updatedRequests = Map<String, AssistRequest>.from(currentState.requests)
      ..[event.requestId] = updatedRequest;

    emit(currentState.copyWith(requests: updatedRequests));
  }

  void _onCompleteMultipleAssistRequests(
    CompleteMultipleAssistRequests event,
    Emitter<AssistState> emit,
  ) {
    if (state is! AssistActive) return;

    final currentState = state as AssistActive;
    final updatedRequests = Map<String, AssistRequest>.from(currentState.requests);

    for (final requestId in event.requestIds) {
      final request = updatedRequests[requestId];
      if (request != null) {
        updatedRequests[requestId] = request.copyWith(isCompleted: true);
      }
    }

    emit(currentState.copyWith(requests: updatedRequests));
  }
}
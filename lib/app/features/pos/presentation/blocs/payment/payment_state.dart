import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';

abstract class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object?> get props => [];
}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentSessionActive extends PaymentState {
  final PaymentSession session;

  const PaymentSessionActive(this.session);

  @override
  List<Object?> get props => [session];
}

class PaymentProcessing extends PaymentState {
  final PaymentSession session;

  const PaymentProcessing(this.session);

  @override
  List<Object?> get props => [session];
}

class PaymentCompleted extends PaymentState {
  final PaymentSession session;
  final String transactionId;

  const PaymentCompleted(this.session, this.transactionId);

  @override
  List<Object?> get props => [session, transactionId];
}

class PaymentFailed extends PaymentState {
  final PaymentSession session;
  final String error;

  const PaymentFailed(this.session, this.error);

  @override
  List<Object?> get props => [session, error];
}

class PaymentCancelled extends PaymentState {
  const PaymentCancelled();
}
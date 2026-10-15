part of 'add_book_bloc.dart';

sealed class AddBookEvent extends Equatable {
  const AddBookEvent();

  @override
  List<Object?> get props => [];
}

class SportChanged extends AddBookEvent {
  final String sport;

  const SportChanged(this.sport);

  @override
  List<Object?> get props => [sport];
}

class TerrainChanged extends AddBookEvent {
  final String terrain;

  const TerrainChanged(this.terrain);

  @override
  List<Object?> get props => [terrain];
}

class WithCoachToggled extends AddBookEvent {
  final bool withCoach;

  const WithCoachToggled(this.withCoach);

  @override
  List<Object?> get props => [withCoach];
}

class EquipmentIncludedToggled extends AddBookEvent {
  final bool equipmentIncluded;

  const EquipmentIncludedToggled(this.equipmentIncluded);

  @override
  List<Object?> get props => [equipmentIncluded];
}

class MarkAsGuestToggled extends AddBookEvent {
  final bool markAsGuest;

  const MarkAsGuestToggled(this.markAsGuest);

  @override
  List<Object?> get props => [markAsGuest];
}

class PaymentMethodChanged extends AddBookEvent {
  final SportPaymentMethod method;

  const PaymentMethodChanged(this.method);

  @override
  List<Object?> get props => [method];
}

class ParticipantEmailChanged extends AddBookEvent {
  final bool showValidation;
  final bool hasAtSymbol;
  final bool hasDot;
  final bool isValidFormat;

  const ParticipantEmailChanged({
    required this.showValidation,
    required this.hasAtSymbol,
    required this.hasDot,
    required this.isValidFormat,
  });

  @override
  List<Object?> get props =>
      [showValidation, hasAtSymbol, hasDot, isValidFormat];
}

class AddParticipant extends AddBookEvent {
  final String email;

  const AddParticipant(this.email);

  @override
  List<Object?> get props => [email];
}

class RemoveParticipant extends AddBookEvent {
  final String email;

  const RemoveParticipant(this.email);

  @override
  List<Object?> get props => [email];
}

class NameChanged extends AddBookEvent {
  final String name;

  const NameChanged(this.name);

  @override
  List<Object?> get props => [name];
}

class PhoneChanged extends AddBookEvent {
  final String phone;

  const PhoneChanged(this.phone);

  @override
  List<Object?> get props => [phone];
}

class DateChanged extends AddBookEvent {
  final String date;

  const DateChanged(this.date);

  @override
  List<Object?> get props => [date];
}

class TimeChanged extends AddBookEvent {
  final String time;

  const TimeChanged(this.time);

  @override
  List<Object?> get props => [time];
}

class ReferenceChanged extends AddBookEvent {
  final String reference;

  const ReferenceChanged(this.reference);

  @override
  List<Object?> get props => [reference];
}

class ConfirmAddBook extends AddBookEvent {
  const ConfirmAddBook();
}

class CancelAddBook extends AddBookEvent {
  const CancelAddBook();
}

class ResetAddBookSignals extends AddBookEvent {
  const ResetAddBookSignals();
}


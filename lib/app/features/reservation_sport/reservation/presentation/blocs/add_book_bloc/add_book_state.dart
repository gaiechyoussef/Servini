part of 'add_book_bloc.dart';

class AddBookState extends Equatable {
  final bool shouldShowSuccessDialog;
  final bool shouldCloseAddFlow;
  final String selectedSport;
  final String selectedTerrain;
  final bool withCoach;
  final bool equipmentIncluded;
  final bool markAsGuest;
  final SportPaymentMethod paymentMethod;
  final List<String> participants;
  final bool participantHasAtSymbol;
  final bool participantHasDot;
  final bool participantIsValidFormat;
  final bool showParticipantValidation;
  final double totalAmount;
  final double advanceAmount;
  final double restAmount;
  final String clientName;
  final String phoneNumber;
  final String date;
  final String time;
  final String reference;

  AddBookState({
    this.shouldShowSuccessDialog = false,
    this.shouldCloseAddFlow = false,
    this.selectedSport = 'Golf',
    this.selectedTerrain = 'Terrain A',
    this.withCoach = false,
    this.equipmentIncluded = true,
    this.markAsGuest = true,
    this.paymentMethod = SportPaymentMethod.cash,
    this.participants = const [],
    this.participantHasAtSymbol = false,
    this.participantHasDot = false,
    this.participantIsValidFormat = false,
    this.showParticipantValidation = false,
    this.totalAmount = 160,
    this.advanceAmount = 0,
    double? restAmount,
    this.clientName = '',
    this.phoneNumber = '',
    this.date = '',
    this.time = '',
    this.reference = '',
  }) : restAmount = restAmount ?? _calculateRest(totalAmount, advanceAmount);

  AddBookState copyWith({
    bool? shouldShowSuccessDialog,
    bool? shouldCloseAddFlow,
    String? selectedSport,
    String? selectedTerrain,
    bool? withCoach,
    bool? equipmentIncluded,
    bool? markAsGuest,
    SportPaymentMethod? paymentMethod,
    List<String>? participants,
    bool? participantHasAtSymbol,
    bool? participantHasDot,
    bool? participantIsValidFormat,
    bool? showParticipantValidation,
    double? totalAmount,
    double? advanceAmount,
    double? restAmount,
    String? clientName,
    String? phoneNumber,
    String? date,
    String? time,
    String? reference,
  }) {
    final newTotal = totalAmount ?? this.totalAmount;
    final newAdvance = advanceAmount ?? this.advanceAmount;
    final newRest = restAmount ?? _calculateRest(newTotal, newAdvance);

    return AddBookState(
      shouldShowSuccessDialog:
          shouldShowSuccessDialog ?? this.shouldShowSuccessDialog,
      shouldCloseAddFlow: shouldCloseAddFlow ?? this.shouldCloseAddFlow,
      selectedSport: selectedSport ?? this.selectedSport,
      selectedTerrain: selectedTerrain ?? this.selectedTerrain,
      withCoach: withCoach ?? this.withCoach,
      equipmentIncluded: equipmentIncluded ?? this.equipmentIncluded,
      markAsGuest: markAsGuest ?? this.markAsGuest,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      participants: participants ?? this.participants,
      participantHasAtSymbol:
          participantHasAtSymbol ?? this.participantHasAtSymbol,
      participantHasDot: participantHasDot ?? this.participantHasDot,
      participantIsValidFormat:
          participantIsValidFormat ?? this.participantIsValidFormat,
      showParticipantValidation:
          showParticipantValidation ?? this.showParticipantValidation,
      totalAmount: newTotal,
      advanceAmount: newAdvance,
      restAmount: newRest,
      clientName: clientName ?? this.clientName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      date: date ?? this.date,
      time: time ?? this.time,
      reference: reference ?? this.reference,
    );
  }

  @override
  List<Object?> get props => [
        shouldShowSuccessDialog,
        shouldCloseAddFlow,
        selectedSport,
        selectedTerrain,
        withCoach,
        equipmentIncluded,
        markAsGuest,
        paymentMethod,
        participants,
        participantHasAtSymbol,
        participantHasDot,
        participantIsValidFormat,
        showParticipantValidation,
        totalAmount,
        advanceAmount,
        restAmount,
        clientName,
        phoneNumber,
        date,
        time,
        reference,
      ];
}

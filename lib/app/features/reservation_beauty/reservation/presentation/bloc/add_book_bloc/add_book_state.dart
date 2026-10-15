part of 'add_book_bloc.dart';

class AddBookState extends Equatable {
  final bool shouldShowSuccessDialog;
  final bool shouldCloseAddFlow;

  const AddBookState({
    this.shouldShowSuccessDialog = false,
    this.shouldCloseAddFlow = false,
  });

  AddBookState copyWith({
    bool? shouldShowSuccessDialog,
    bool? shouldCloseAddFlow,
  }) {
    return AddBookState(
      shouldShowSuccessDialog:
          shouldShowSuccessDialog ?? this.shouldShowSuccessDialog,
      shouldCloseAddFlow: shouldCloseAddFlow ?? this.shouldCloseAddFlow,
    );
  }

  @override
  List<Object?> get props => [shouldShowSuccessDialog, shouldCloseAddFlow];
}


part of 'add_book_bloc.dart';

sealed class AddBookEvent extends Equatable {
  const AddBookEvent();

  @override
  List<Object?> get props => [];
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


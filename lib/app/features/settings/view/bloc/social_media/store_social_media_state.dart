import 'package:equatable/equatable.dart';

abstract class SocialMediaLinksState extends Equatable {
  const SocialMediaLinksState();

  @override
  List<Object?> get props => [];
}

class SocialMediaLinksInitial extends SocialMediaLinksState {
  const SocialMediaLinksInitial();
}

class SocialMediaLinksLoading extends SocialMediaLinksState {
  const SocialMediaLinksLoading();
}

class SocialMediaLinksError extends SocialMediaLinksState {
  final String message;

  const SocialMediaLinksError(this.message);

  @override
  List<Object?> get props => [message];
}

class SocialMediaLinksLoaded extends SocialMediaLinksState {
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;

  const SocialMediaLinksLoaded({
    this.isLoading = false,
    this.errorMessage,
    this.successMessage,
  });

  SocialMediaLinksLoaded copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    String? successMessage,
    bool clearSuccess = false,
  }) {
    return SocialMediaLinksLoaded(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage:
          clearSuccess ? null : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props => [isLoading, errorMessage, successMessage];
}

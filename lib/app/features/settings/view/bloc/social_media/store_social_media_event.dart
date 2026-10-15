import 'package:equatable/equatable.dart';

abstract class SocialMediaLinksEvent extends Equatable {
  const SocialMediaLinksEvent();

  @override
  List<Object?> get props => [];
}

class FetchSocialMediaLinksEvent extends SocialMediaLinksEvent {
  const FetchSocialMediaLinksEvent();
}

class UpdateSocialMediaLinksEvent extends SocialMediaLinksEvent {
  const UpdateSocialMediaLinksEvent();
}

abstract class SplashState {}

class SplashInitial extends SplashState {}

class SplashLoading extends SplashState {}

class SplashLoaded extends SplashState {
  final String storeId;
  SplashLoaded(this.storeId);
}

class SplashError extends SplashState {
  final String message;
  SplashError(this.message);
}

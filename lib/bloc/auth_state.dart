abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {
  bool isLoading;

  AuthLoading({required this.isLoading});
}

class AuthenticatedState extends AuthState {
  String? token;

  AuthenticatedState(this.token);
}

class AuthFailure extends AuthState {
  String message;

  AuthFailure({required this.message});
}

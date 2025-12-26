abstract class AuthEvent {}

class LoginAttemptedEvent extends AuthEvent {
  String email;
  String password;
  LoginAttemptedEvent(this.email, this.password);
}

class LogOutAttemptedEvent extends AuthEvent {}

class AuthUserLoggedOutEvent extends AuthEvent {}

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:login_page/auth_storage.dart';

import '../data/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<LoginAttemptedEvent>(_handleLoginAttempted);
    // on<AuthUserLoggedOutEvent>(_handleUserLoggedOut);
  }

  Future<void> _handleLoginAttempted(
    LoginAttemptedEvent event,
    Emitter<AuthState> emit,
  ) async {
    AuthStorage authStorage = AuthStorage();
    emit(AuthLoading(isLoading: true));

    try {
      final response = await authRepository.login(event.email, event.password);

      final token = response.data?.token;

      // LOGIN CHECK
      if (response.status == "SUCCESS" && token != null && token.isNotEmpty) {
        await authStorage.saveToken(token);
        emit(AuthenticatedState(token));
      } else {
        emit(AuthFailure(message: response.message));
      }
    } catch (e) {
      emit(AuthFailure(message: e.toString()));
      print("login failed: $e");
    }
  }
}

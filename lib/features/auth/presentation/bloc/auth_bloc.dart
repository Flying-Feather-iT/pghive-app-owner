import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../services/api_request_helper.dart';
import 'auth_event_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthRegisterRequested>(_onAuthRegisterRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
  }

  Future<void> _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final result = await ApiRequestHelper.register(
        name: event.name,
        email: event.email,
        password: event.password,
        mobile: event.mobile,
        gender: event.gender,
        city: event.city,
        dob: event.dob,
      );

      final token = result['token'] ?? 'registered_user';
      emit(AuthAuthenticated(token.toString()));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    // Give the Splash Screen 3 seconds of screen time to be visible
    await Future.delayed(const Duration(seconds: 3));
    // For now, assume user is not logged in initially
    emit(AuthUnauthenticated());
  }

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    // Immediately authenticate for dummy mode
    emit(const AuthAuthenticated('dummy_token'));
  }

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(AuthUnauthenticated());
  }
}

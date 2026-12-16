import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/common/network/api_exception.dart';
import 'package:hospital_app/features/auth/bloc/auth_event.dart';
import 'package:hospital_app/features/auth/bloc/auth_state.dart';
import 'package:hospital_app/features/auth/data/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  late final StreamSubscription<void> _sessionExpiredSub;

  AuthBloc(
    this._authRepository,
    @Named('sessionExpiredController')
    StreamController<void> sessionExpiredController,
  ) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthRegisterRequested>(_onAuthRegisterRequested, transformer: droppable());
    on<AuthLoginRequested>(_onAuthLoginRequested, transformer: droppable());
    on<AuthLogoutRequested>(_onAuthLogoutRequested, transformer: droppable());

    _sessionExpiredSub = sessionExpiredController.stream.listen((_) {
      add(const AuthLogoutRequested());
    });
  }

  @override
  Future<void> close() {
    _sessionExpiredSub.cancel();
    return super.close();
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final user = await _authRepository.restoreSession();

      if (user == null) {
        emit(const AuthUnauthenticated());
        return;
      }

      emit(AuthAuthenticated(user));
    } catch (_) {
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(AuthLoading());

      final result = await _authRepository.register(
        email: event.email.trim(),
        password: event.password.trim(),
        phone: event.phone != null && event.phone!.isNotEmpty
            ? event.phone!.trim()
            : null,
      );

      emit(AuthAuthenticated(result.user));
    } on ApiException catch (e) {
      emit(AuthFailure(e.message));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(AuthLoading());

      final result = await _authRepository.login(
        email: event.email.trim(),
        password: event.password.trim(),
      );

      emit(AuthAuthenticated(result.user));
    } on ApiException catch (e) {
      emit(AuthFailure(e.message));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(AuthLoading());

      await _authRepository.logout();

      emit(const AuthUnauthenticated(message: 'Logged out successfully'));
    } on ApiException catch (e) {
      emit(AuthFailure(e.message));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}

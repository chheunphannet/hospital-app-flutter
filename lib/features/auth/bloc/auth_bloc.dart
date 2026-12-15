import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/auth/bloc/auth_event.dart';
import 'package:hospital_app/features/auth/bloc/auth_state.dart';
import 'package:hospital_app/features/auth/data/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  AuthBloc({required this._authRepository}) : super(AuthInitial()) {
    on<AuthCheckRequested>((event, emit) => _onAuthCheckRequested);
    on<AuthRegisterRequested>((event, emit) => _onAuthRegisterRequested);
    on<AuthLoginRequested>((event, emit) => _onAuthLoginRequested);
    on<AuthLoginRequested>((event, emit) => _onAuthLogoutRequested);
  }

  Future<void> _onAuthCheckRequested({
    required AuthCheckRequested event,
    required Emitter<AuthState> emit,
  }) async {
    emit(AuthLoading());

    final user = await _authRepository.restoreSession();

    if (user == null) {
      emit(AuthUnauthenticated());
      return;
    }

    emit(AuthAuthenticated(user));
  }

  Future<void> _onAuthRegisterRequested() async {
    /// TO DO
  }

  Future<void> _onAuthLoginRequested() async {
    /// TO DO
  }

  Future<void> _onAuthLogoutRequested() async {
    /// TO DO
  }
}

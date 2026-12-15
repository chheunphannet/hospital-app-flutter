import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/auth/data/repositories/user_graphql_repository.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/user_entity.dart';

sealed class CreateUserState extends Equatable {
  const CreateUserState();
  @override
  List<Object?> get props => [];
}

final class CreateUserInitial extends CreateUserState {
  const CreateUserInitial();
}

final class CreateUserSubmitting extends CreateUserState {
  const CreateUserSubmitting();
}

final class CreateUserSuccess extends CreateUserState {
  final UserEntity user;
  const CreateUserSuccess(this.user);
  @override
  List<Object?> get props => [user];
}

final class CreateUserError extends CreateUserState {
  final String message;
  const CreateUserError(this.message);
  @override
  List<Object?> get props => [message];
}

@injectable
class CreateUserCubit extends Cubit<CreateUserState> {
  final UserGraphqlRepository repository;
  CreateUserCubit(this.repository) : super(const CreateUserInitial());

  Future<void> submitUser({
    required String name,
    required String rocket,
  }) async {
    // Guard against double-taps while request is in flight
    if (state is CreateUserSubmitting) return;

    emit(const CreateUserSubmitting());
    try {
      final user = await repository.createUser(name: name, rocket: rocket);
      emit(CreateUserSuccess(user));
    } catch (e) {
      emit(CreateUserError(e.toString()));
    }
  }
}
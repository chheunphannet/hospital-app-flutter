import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/auth/data/repositories/capsule_repository.dart';
import 'package:hospital_app/features/auth/domain/entities/capsule_entity.dart';
import 'package:injectable/injectable.dart';

sealed class CapsuleState extends Equatable{
  const CapsuleState();

  @override
  List<Object?> get props => [];
}

class CapsuleInitial extends CapsuleState{
  const CapsuleInitial();
}

class CapsuleLoading extends CapsuleState{
  const CapsuleLoading();
}

final class CapsuleLoaded extends CapsuleState {
  final List<CapsuleEntity> capsules;
  const CapsuleLoaded(this.capsules);

  @override
  List<Object?> get props => [capsules];
}

final class CapsuleError extends CapsuleState {
  final String message;
  const CapsuleError(this.message);

  @override
  List<Object?> get props => [message];
}

@injectable
class CapsuleCubit extends Cubit<CapsuleState>{
  final CapsuleRepository capsuleRepository;
  CapsuleCubit(this.capsuleRepository) : super(const CapsuleInitial());

  Future<void> loadCapsules() async {
    emit(CapsuleLoading());
    try{
      final capsuleEntity = await capsuleRepository.fetchCapsules();
      emit(CapsuleLoaded(capsuleEntity));
    }catch (e) {
      emit(CapsuleError(e.toString()));
    }
  }
}
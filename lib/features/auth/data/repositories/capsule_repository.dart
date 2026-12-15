import 'package:hospital_app/features/auth/data/datasources/capsule_remote_data_source.dart';
import 'package:hospital_app/features/auth/domain/entities/capsule_entity.dart';
import 'package:injectable/injectable.dart';

abstract interface class CapsuleRepository {
  Future<List<CapsuleEntity>> fetchCapsules();
}

@LazySingleton(as: CapsuleRepository)
class CapsuleRepositoryImpl implements CapsuleRepository {
  final CapsuleRemoteDataSource remoteDataSource;
  CapsuleRepositoryImpl(this.remoteDataSource);

  @override
    Future<List<CapsuleEntity>> fetchCapsules() async{
      final model = await remoteDataSource.getCapsules(limit: 10);
      return model.map((e) => CapsuleEntity(
        id: e.id ?? '', 
        type: e.type ?? 'Unknown',
        status: e.status ?? 'Unknown',
        reuseCount: e.reuse_count ?? 0
        ),
      ).toList();
    }
}


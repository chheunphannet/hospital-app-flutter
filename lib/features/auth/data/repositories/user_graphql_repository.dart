import 'package:ferry/ferry.dart';
import 'package:hospital_app/__generated__/schema.schema.gql.dart';
import 'package:hospital_app/features/auth/data/graphql/__generated__/insert_users.req.gql.dart';
import 'package:hospital_app/features/auth/domain/entities/user_entity.dart';
import 'package:injectable/injectable.dart';

abstract class UserGraphqlRepository {
  Future<UserEntity> createUser({
    required String name,
    required String rocket,
  });
}

@LazySingleton(as: UserGraphqlRepository)
class UserGraphqlRepositoryImpl implements UserGraphqlRepository{
  final Client client;
  UserGraphqlRepositoryImpl(this.client);

  @override
  Future<UserEntity> createUser({required String name, required String rocket}) async{
    final req = GInsertUserReq(
      (b) => b
      ..fetchPolicy = FetchPolicy.NetworkOnly
      ..vars.objects.add(
        Gusers_insert_input(
          (u) => u
            ..name = name
            ..rocket = rocket 
        ),
      ), 
    );

    final response = await client.request(req).firstWhere(
      (res) => res.dataSource != DataSource.Optimistic); //comes from an optimistic cache update

    if (response.hasErrors) {
      throw Exception(
        response.graphqlErrors?.firstOrNull?.message ??
            response.linkException.toString(),
      );
    }

    final created = response.data?.insert_users?.returning.firstOrNull;

    if (created == null) {
      throw Exception('User was not returned by server');
    }

    return UserEntity(
      id: created.id.toString(), 
      name: created.name ?? name, 
      rocket: created.rocket ?? rocket
    );
  }
}
import 'package:ferry/ferry.dart';
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.data.gql.dart';
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.req.gql.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CapsuleRemoteDataSource {
  final Client client;
  CapsuleRemoteDataSource(this.client);

  Future<List<GGetCapsulesData_capsules>> getCapsules({int limit = 10}) async {
    final req = GGetCapsulesReq(
      (b) => b..vars.limit = limit,
    );

    final response = await client
        .request(req)
        .firstWhere((res) => res.dataSource != DataSource.Optimistic);

    if (response.hasErrors) {
      throw Exception(
        response.graphqlErrors?.first.message ??
            response.linkException.toString(),
      );
    }

    return response.data?.capsules
            ?.whereType<GGetCapsulesData_capsules>()
            .toList() ??
        [];
  }

  
}
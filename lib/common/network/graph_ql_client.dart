import 'package:ferry/ferry.dart';
import 'package:gql_http_link/gql_http_link.dart';
import 'package:hospital_app/__generated__/schema.schema.gql.dart' show possibleTypesMap; //only imprt possibleTypesMap from that file

class GraphQlClient {
  GraphQlClient._();  //Singleton

  static const String _endpoint ='https://spacex-production.up.railway.app/';
  static Client? _instance;
  static Client get instant => _instance ??= _create();

  static Client _create(){
    final link = HttpLink(_endpoint);
    final cache = Cache(possibleTypes: possibleTypesMap);

    return Client(link: link, cache: cache);
  }
}
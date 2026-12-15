// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:hospital_app/__generated__/schema.schema.gql.dart' as _i2;
import 'package:hospital_app/__generated__/serializers.gql.dart' as _i1;

part 'insert_users.data.gql.g.dart';

abstract class GInsertUserData
    implements Built<GInsertUserData, GInsertUserDataBuilder> {
  GInsertUserData._();

  factory GInsertUserData([void Function(GInsertUserDataBuilder b) updates]) =
      _$GInsertUserData;

  static void _initializeBuilder(GInsertUserDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GInsertUserData_insert_users? get insert_users;
  static Serializer<GInsertUserData> get serializer =>
      _$gInsertUserDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GInsertUserData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GInsertUserData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GInsertUserData.serializer,
        json,
      );
}

abstract class GInsertUserData_insert_users
    implements
        Built<GInsertUserData_insert_users,
            GInsertUserData_insert_usersBuilder> {
  GInsertUserData_insert_users._();

  factory GInsertUserData_insert_users(
          [void Function(GInsertUserData_insert_usersBuilder b) updates]) =
      _$GInsertUserData_insert_users;

  static void _initializeBuilder(GInsertUserData_insert_usersBuilder b) =>
      b..G__typename = 'users_mutation_response';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int get affected_rows;
  BuiltList<GInsertUserData_insert_users_returning> get returning;
  static Serializer<GInsertUserData_insert_users> get serializer =>
      _$gInsertUserDataInsertUsersSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GInsertUserData_insert_users.serializer,
        this,
      ) as Map<String, dynamic>);

  static GInsertUserData_insert_users? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GInsertUserData_insert_users.serializer,
        json,
      );
}

abstract class GInsertUserData_insert_users_returning
    implements
        Built<GInsertUserData_insert_users_returning,
            GInsertUserData_insert_users_returningBuilder> {
  GInsertUserData_insert_users_returning._();

  factory GInsertUserData_insert_users_returning(
      [void Function(GInsertUserData_insert_users_returningBuilder b)
          updates]) = _$GInsertUserData_insert_users_returning;

  static void _initializeBuilder(
          GInsertUserData_insert_users_returningBuilder b) =>
      b..G__typename = 'users';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  _i2.Guuid get id;
  String? get name;
  String? get rocket;
  static Serializer<GInsertUserData_insert_users_returning> get serializer =>
      _$gInsertUserDataInsertUsersReturningSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GInsertUserData_insert_users_returning.serializer,
        this,
      ) as Map<String, dynamic>);

  static GInsertUserData_insert_users_returning? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GInsertUserData_insert_users_returning.serializer,
        json,
      );
}

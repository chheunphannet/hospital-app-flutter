// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:hospital_app/__generated__/schema.schema.gql.dart' as _i1;
import 'package:hospital_app/__generated__/serializers.gql.dart' as _i2;

part 'insert_users.var.gql.g.dart';

abstract class GInsertUserVars
    implements Built<GInsertUserVars, GInsertUserVarsBuilder> {
  GInsertUserVars._();

  factory GInsertUserVars([void Function(GInsertUserVarsBuilder b) updates]) =
      _$GInsertUserVars;

  BuiltList<_i1.Gusers_insert_input> get objects;
  static Serializer<GInsertUserVars> get serializer =>
      _$gInsertUserVarsSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GInsertUserVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GInsertUserVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GInsertUserVars.serializer,
        json,
      );
}

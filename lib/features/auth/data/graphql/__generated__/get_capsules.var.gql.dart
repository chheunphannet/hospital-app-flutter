// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:hospital_app/__generated__/schema.schema.gql.dart' as _i1;
import 'package:hospital_app/__generated__/serializers.gql.dart' as _i2;

part 'get_capsules.var.gql.g.dart';

abstract class GGetCapsulesVars
    implements Built<GGetCapsulesVars, GGetCapsulesVarsBuilder> {
  GGetCapsulesVars._();

  factory GGetCapsulesVars([void Function(GGetCapsulesVarsBuilder b) updates]) =
      _$GGetCapsulesVars;

  _i1.GCapsulesFind? get find;
  int? get limit;
  static Serializer<GGetCapsulesVars> get serializer =>
      _$gGetCapsulesVarsSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GGetCapsulesVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GGetCapsulesVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GGetCapsulesVars.serializer,
        json,
      );
}

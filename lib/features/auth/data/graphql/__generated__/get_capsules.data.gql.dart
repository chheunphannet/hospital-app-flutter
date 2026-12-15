// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:hospital_app/__generated__/serializers.gql.dart' as _i1;

part 'get_capsules.data.gql.g.dart';

abstract class GGetCapsulesData
    implements Built<GGetCapsulesData, GGetCapsulesDataBuilder> {
  GGetCapsulesData._();

  factory GGetCapsulesData([void Function(GGetCapsulesDataBuilder b) updates]) =
      _$GGetCapsulesData;

  static void _initializeBuilder(GGetCapsulesDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  BuiltList<GGetCapsulesData_capsules?>? get capsules;
  static Serializer<GGetCapsulesData> get serializer =>
      _$gGetCapsulesDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GGetCapsulesData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GGetCapsulesData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GGetCapsulesData.serializer,
        json,
      );
}

abstract class GGetCapsulesData_capsules
    implements
        Built<GGetCapsulesData_capsules, GGetCapsulesData_capsulesBuilder> {
  GGetCapsulesData_capsules._();

  factory GGetCapsulesData_capsules(
          [void Function(GGetCapsulesData_capsulesBuilder b) updates]) =
      _$GGetCapsulesData_capsules;

  static void _initializeBuilder(GGetCapsulesData_capsulesBuilder b) =>
      b..G__typename = 'Capsule';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get id;
  String? get type;
  String? get status;
  int? get reuse_count;
  BuiltList<GGetCapsulesData_capsules_missions?>? get missions;
  static Serializer<GGetCapsulesData_capsules> get serializer =>
      _$gGetCapsulesDataCapsulesSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GGetCapsulesData_capsules.serializer,
        this,
      ) as Map<String, dynamic>);

  static GGetCapsulesData_capsules? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GGetCapsulesData_capsules.serializer,
        json,
      );
}

abstract class GGetCapsulesData_capsules_missions
    implements
        Built<GGetCapsulesData_capsules_missions,
            GGetCapsulesData_capsules_missionsBuilder> {
  GGetCapsulesData_capsules_missions._();

  factory GGetCapsulesData_capsules_missions(
      [void Function(GGetCapsulesData_capsules_missionsBuilder b)
          updates]) = _$GGetCapsulesData_capsules_missions;

  static void _initializeBuilder(GGetCapsulesData_capsules_missionsBuilder b) =>
      b..G__typename = 'CapsuleMission';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get name;
  int? get flight;
  static Serializer<GGetCapsulesData_capsules_missions> get serializer =>
      _$gGetCapsulesDataCapsulesMissionsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GGetCapsulesData_capsules_missions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GGetCapsulesData_capsules_missions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GGetCapsulesData_capsules_missions.serializer,
        json,
      );
}

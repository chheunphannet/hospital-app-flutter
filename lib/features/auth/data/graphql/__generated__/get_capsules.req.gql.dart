// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:hospital_app/__generated__/serializers.gql.dart' as _i6;
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.ast.gql.dart'
    as _i5;
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.data.gql.dart'
    as _i2;
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.var.gql.dart'
    as _i3;

part 'get_capsules.req.gql.g.dart';

abstract class GGetCapsulesReq
    implements
        Built<GGetCapsulesReq, GGetCapsulesReqBuilder>,
        _i1.OperationRequest<_i2.GGetCapsulesData, _i3.GGetCapsulesVars> {
  GGetCapsulesReq._();

  factory GGetCapsulesReq([void Function(GGetCapsulesReqBuilder b) updates]) =
      _$GGetCapsulesReq;

  static void _initializeBuilder(GGetCapsulesReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'GetCapsules',
    )
    ..executeOnListen = true;

  @override
  _i3.GGetCapsulesVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GGetCapsulesData? Function(
    _i2.GGetCapsulesData?,
    _i2.GGetCapsulesData?,
  )? get updateResult;
  @override
  _i2.GGetCapsulesData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GGetCapsulesData? parseData(Map<String, dynamic> json) =>
      _i2.GGetCapsulesData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GGetCapsulesData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GGetCapsulesData, _i3.GGetCapsulesVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GGetCapsulesReq> get serializer =>
      _$gGetCapsulesReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GGetCapsulesReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GGetCapsulesReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GGetCapsulesReq.serializer,
        json,
      );
}

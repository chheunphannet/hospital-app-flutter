// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart' show StandardJsonPlugin;
import 'package:ferry_exec/ferry_exec.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    show OperationSerializer;
import 'package:hospital_app/__generated__/schema.schema.gql.dart'
    show
        GCapsulesFind,
        GCoresFind,
        GDate,
        GHistoryFind,
        GLaunchFind,
        GMissionsFind,
        GObjectID,
        GPayloadsFind,
        GShipsFind,
        GString_comparison_exp,
        Gconflict_action,
        Gorder_by,
        Gtimestamptz,
        Gtimestamptz_comparison_exp,
        Gusers_aggregate_order_by,
        Gusers_arr_rel_insert_input,
        Gusers_bool_exp,
        Gusers_constraint,
        Gusers_insert_input,
        Gusers_max_order_by,
        Gusers_min_order_by,
        Gusers_obj_rel_insert_input,
        Gusers_on_conflict,
        Gusers_order_by,
        Gusers_select_column,
        Gusers_set_input,
        Gusers_update_column,
        Guuid,
        Guuid_comparison_exp;
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.data.gql.dart'
    show
        GGetCapsulesData,
        GGetCapsulesData_capsules,
        GGetCapsulesData_capsules_missions;
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.req.gql.dart'
    show GGetCapsulesReq;
import 'package:hospital_app/features/auth/data/graphql/__generated__/get_capsules.var.gql.dart'
    show GGetCapsulesVars;
import 'package:hospital_app/features/auth/data/graphql/__generated__/insert_users.data.gql.dart'
    show
        GInsertUserData,
        GInsertUserData_insert_users,
        GInsertUserData_insert_users_returning;
import 'package:hospital_app/features/auth/data/graphql/__generated__/insert_users.req.gql.dart'
    show GInsertUserReq;
import 'package:hospital_app/features/auth/data/graphql/__generated__/insert_users.var.gql.dart'
    show GInsertUserVars;

part 'serializers.gql.g.dart';

final SerializersBuilder _serializersBuilder = _$serializers.toBuilder()
  ..add(OperationSerializer())
  ..addPlugin(StandardJsonPlugin());
@SerializersFor([
  GCapsulesFind,
  GCoresFind,
  GDate,
  GGetCapsulesData,
  GGetCapsulesData_capsules,
  GGetCapsulesData_capsules_missions,
  GGetCapsulesReq,
  GGetCapsulesVars,
  GHistoryFind,
  GInsertUserData,
  GInsertUserData_insert_users,
  GInsertUserData_insert_users_returning,
  GInsertUserReq,
  GInsertUserVars,
  GLaunchFind,
  GMissionsFind,
  GObjectID,
  GPayloadsFind,
  GShipsFind,
  GString_comparison_exp,
  Gconflict_action,
  Gorder_by,
  Gtimestamptz,
  Gtimestamptz_comparison_exp,
  Gusers_aggregate_order_by,
  Gusers_arr_rel_insert_input,
  Gusers_bool_exp,
  Gusers_constraint,
  Gusers_insert_input,
  Gusers_max_order_by,
  Gusers_min_order_by,
  Gusers_obj_rel_insert_input,
  Gusers_on_conflict,
  Gusers_order_by,
  Gusers_select_column,
  Gusers_set_input,
  Gusers_update_column,
  Guuid,
  Guuid_comparison_exp,
])
final Serializers serializers = _serializersBuilder.build();

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_capsules.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GGetCapsulesVars> _$gGetCapsulesVarsSerializer =
    _$GGetCapsulesVarsSerializer();

class _$GGetCapsulesVarsSerializer
    implements StructuredSerializer<GGetCapsulesVars> {
  @override
  final Iterable<Type> types = const [GGetCapsulesVars, _$GGetCapsulesVars];
  @override
  final String wireName = 'GGetCapsulesVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GGetCapsulesVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[];
    Object? value;
    value = object.find;
    if (value != null) {
      result
        ..add('find')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(_i1.GCapsulesFind),
          ),
        );
    }
    value = object.limit;
    if (value != null) {
      result
        ..add('limit')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    return result;
  }

  @override
  GGetCapsulesVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GGetCapsulesVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'find':
          result.find.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(_i1.GCapsulesFind),
                )!
                as _i1.GCapsulesFind,
          );
          break;
        case 'limit':
          result.limit =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int?;
          break;
      }
    }

    return result.build();
  }
}

class _$GGetCapsulesVars extends GGetCapsulesVars {
  @override
  final _i1.GCapsulesFind? find;
  @override
  final int? limit;

  factory _$GGetCapsulesVars([
    void Function(GGetCapsulesVarsBuilder)? updates,
  ]) => (GGetCapsulesVarsBuilder()..update(updates))._build();

  _$GGetCapsulesVars._({this.find, this.limit}) : super._();
  @override
  GGetCapsulesVars rebuild(void Function(GGetCapsulesVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GGetCapsulesVarsBuilder toBuilder() =>
      GGetCapsulesVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GGetCapsulesVars &&
        find == other.find &&
        limit == other.limit;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, find.hashCode);
    _$hash = $jc(_$hash, limit.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GGetCapsulesVars')
          ..add('find', find)
          ..add('limit', limit))
        .toString();
  }
}

class GGetCapsulesVarsBuilder
    implements Builder<GGetCapsulesVars, GGetCapsulesVarsBuilder> {
  _$GGetCapsulesVars? _$v;

  _i1.GCapsulesFindBuilder? _find;
  _i1.GCapsulesFindBuilder get find =>
      _$this._find ??= _i1.GCapsulesFindBuilder();
  set find(_i1.GCapsulesFindBuilder? find) => _$this._find = find;

  int? _limit;
  int? get limit => _$this._limit;
  set limit(int? limit) => _$this._limit = limit;

  GGetCapsulesVarsBuilder();

  GGetCapsulesVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _find = $v.find?.toBuilder();
      _limit = $v.limit;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GGetCapsulesVars other) {
    _$v = other as _$GGetCapsulesVars;
  }

  @override
  void update(void Function(GGetCapsulesVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GGetCapsulesVars build() => _build();

  _$GGetCapsulesVars _build() {
    _$GGetCapsulesVars _$result;
    try {
      _$result =
          _$v ?? _$GGetCapsulesVars._(find: _find?.build(), limit: limit);
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'find';
        _find?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GGetCapsulesVars',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

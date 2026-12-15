// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insert_users.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GInsertUserVars> _$gInsertUserVarsSerializer =
    _$GInsertUserVarsSerializer();

class _$GInsertUserVarsSerializer
    implements StructuredSerializer<GInsertUserVars> {
  @override
  final Iterable<Type> types = const [GInsertUserVars, _$GInsertUserVars];
  @override
  final String wireName = 'GInsertUserVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GInsertUserVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'objects',
      serializers.serialize(
        object.objects,
        specifiedType: const FullType(BuiltList, const [
          const FullType(_i1.Gusers_insert_input),
        ]),
      ),
    ];

    return result;
  }

  @override
  GInsertUserVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GInsertUserVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'objects':
          result.objects.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(_i1.Gusers_insert_input),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GInsertUserVars extends GInsertUserVars {
  @override
  final BuiltList<_i1.Gusers_insert_input> objects;

  factory _$GInsertUserVars([void Function(GInsertUserVarsBuilder)? updates]) =>
      (GInsertUserVarsBuilder()..update(updates))._build();

  _$GInsertUserVars._({required this.objects}) : super._();
  @override
  GInsertUserVars rebuild(void Function(GInsertUserVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GInsertUserVarsBuilder toBuilder() => GInsertUserVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GInsertUserVars && objects == other.objects;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, objects.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GInsertUserVars',
    )..add('objects', objects)).toString();
  }
}

class GInsertUserVarsBuilder
    implements Builder<GInsertUserVars, GInsertUserVarsBuilder> {
  _$GInsertUserVars? _$v;

  ListBuilder<_i1.Gusers_insert_input>? _objects;
  ListBuilder<_i1.Gusers_insert_input> get objects =>
      _$this._objects ??= ListBuilder<_i1.Gusers_insert_input>();
  set objects(ListBuilder<_i1.Gusers_insert_input>? objects) =>
      _$this._objects = objects;

  GInsertUserVarsBuilder();

  GInsertUserVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _objects = $v.objects.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GInsertUserVars other) {
    _$v = other as _$GInsertUserVars;
  }

  @override
  void update(void Function(GInsertUserVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GInsertUserVars build() => _build();

  _$GInsertUserVars _build() {
    _$GInsertUserVars _$result;
    try {
      _$result = _$v ?? _$GInsertUserVars._(objects: objects.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'objects';
        objects.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GInsertUserVars',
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

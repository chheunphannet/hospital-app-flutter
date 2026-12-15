// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_capsules.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GGetCapsulesData> _$gGetCapsulesDataSerializer =
    _$GGetCapsulesDataSerializer();
Serializer<GGetCapsulesData_capsules> _$gGetCapsulesDataCapsulesSerializer =
    _$GGetCapsulesData_capsulesSerializer();
Serializer<GGetCapsulesData_capsules_missions>
_$gGetCapsulesDataCapsulesMissionsSerializer =
    _$GGetCapsulesData_capsules_missionsSerializer();

class _$GGetCapsulesDataSerializer
    implements StructuredSerializer<GGetCapsulesData> {
  @override
  final Iterable<Type> types = const [GGetCapsulesData, _$GGetCapsulesData];
  @override
  final String wireName = 'GGetCapsulesData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GGetCapsulesData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
    ];
    Object? value;
    value = object.capsules;
    if (value != null) {
      result
        ..add('capsules')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(GGetCapsulesData_capsules),
            ]),
          ),
        );
    }
    return result;
  }

  @override
  GGetCapsulesData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GGetCapsulesDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'capsules':
          result.capsules.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType.nullable(GGetCapsulesData_capsules),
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

class _$GGetCapsulesData_capsulesSerializer
    implements StructuredSerializer<GGetCapsulesData_capsules> {
  @override
  final Iterable<Type> types = const [
    GGetCapsulesData_capsules,
    _$GGetCapsulesData_capsules,
  ];
  @override
  final String wireName = 'GGetCapsulesData_capsules';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GGetCapsulesData_capsules object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
    ];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.type;
    if (value != null) {
      result
        ..add('type')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.status;
    if (value != null) {
      result
        ..add('status')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.reuse_count;
    if (value != null) {
      result
        ..add('reuse_count')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.missions;
    if (value != null) {
      result
        ..add('missions')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(GGetCapsulesData_capsules_missions),
            ]),
          ),
        );
    }
    return result;
  }

  @override
  GGetCapsulesData_capsules deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GGetCapsulesData_capsulesBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'id':
          result.id =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'type':
          result.type =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'status':
          result.status =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'reuse_count':
          result.reuse_count =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int?;
          break;
        case 'missions':
          result.missions.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType.nullable(GGetCapsulesData_capsules_missions),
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

class _$GGetCapsulesData_capsules_missionsSerializer
    implements StructuredSerializer<GGetCapsulesData_capsules_missions> {
  @override
  final Iterable<Type> types = const [
    GGetCapsulesData_capsules_missions,
    _$GGetCapsulesData_capsules_missions,
  ];
  @override
  final String wireName = 'GGetCapsulesData_capsules_missions';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GGetCapsulesData_capsules_missions object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
    ];
    Object? value;
    value = object.name;
    if (value != null) {
      result
        ..add('name')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.flight;
    if (value != null) {
      result
        ..add('flight')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    return result;
  }

  @override
  GGetCapsulesData_capsules_missions deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GGetCapsulesData_capsules_missionsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'name':
          result.name =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'flight':
          result.flight =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int?;
          break;
      }
    }

    return result.build();
  }
}

class _$GGetCapsulesData extends GGetCapsulesData {
  @override
  final String G__typename;
  @override
  final BuiltList<GGetCapsulesData_capsules?>? capsules;

  factory _$GGetCapsulesData([
    void Function(GGetCapsulesDataBuilder)? updates,
  ]) => (GGetCapsulesDataBuilder()..update(updates))._build();

  _$GGetCapsulesData._({required this.G__typename, this.capsules}) : super._();
  @override
  GGetCapsulesData rebuild(void Function(GGetCapsulesDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GGetCapsulesDataBuilder toBuilder() =>
      GGetCapsulesDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GGetCapsulesData &&
        G__typename == other.G__typename &&
        capsules == other.capsules;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, capsules.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GGetCapsulesData')
          ..add('G__typename', G__typename)
          ..add('capsules', capsules))
        .toString();
  }
}

class GGetCapsulesDataBuilder
    implements Builder<GGetCapsulesData, GGetCapsulesDataBuilder> {
  _$GGetCapsulesData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  ListBuilder<GGetCapsulesData_capsules?>? _capsules;
  ListBuilder<GGetCapsulesData_capsules?> get capsules =>
      _$this._capsules ??= ListBuilder<GGetCapsulesData_capsules?>();
  set capsules(ListBuilder<GGetCapsulesData_capsules?>? capsules) =>
      _$this._capsules = capsules;

  GGetCapsulesDataBuilder() {
    GGetCapsulesData._initializeBuilder(this);
  }

  GGetCapsulesDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _capsules = $v.capsules?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GGetCapsulesData other) {
    _$v = other as _$GGetCapsulesData;
  }

  @override
  void update(void Function(GGetCapsulesDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GGetCapsulesData build() => _build();

  _$GGetCapsulesData _build() {
    _$GGetCapsulesData _$result;
    try {
      _$result =
          _$v ??
          _$GGetCapsulesData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GGetCapsulesData',
              'G__typename',
            ),
            capsules: _capsules?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'capsules';
        _capsules?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GGetCapsulesData',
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

class _$GGetCapsulesData_capsules extends GGetCapsulesData_capsules {
  @override
  final String G__typename;
  @override
  final String? id;
  @override
  final String? type;
  @override
  final String? status;
  @override
  final int? reuse_count;
  @override
  final BuiltList<GGetCapsulesData_capsules_missions?>? missions;

  factory _$GGetCapsulesData_capsules([
    void Function(GGetCapsulesData_capsulesBuilder)? updates,
  ]) => (GGetCapsulesData_capsulesBuilder()..update(updates))._build();

  _$GGetCapsulesData_capsules._({
    required this.G__typename,
    this.id,
    this.type,
    this.status,
    this.reuse_count,
    this.missions,
  }) : super._();
  @override
  GGetCapsulesData_capsules rebuild(
    void Function(GGetCapsulesData_capsulesBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GGetCapsulesData_capsulesBuilder toBuilder() =>
      GGetCapsulesData_capsulesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GGetCapsulesData_capsules &&
        G__typename == other.G__typename &&
        id == other.id &&
        type == other.type &&
        status == other.status &&
        reuse_count == other.reuse_count &&
        missions == other.missions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, reuse_count.hashCode);
    _$hash = $jc(_$hash, missions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GGetCapsulesData_capsules')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('type', type)
          ..add('status', status)
          ..add('reuse_count', reuse_count)
          ..add('missions', missions))
        .toString();
  }
}

class GGetCapsulesData_capsulesBuilder
    implements
        Builder<GGetCapsulesData_capsules, GGetCapsulesData_capsulesBuilder> {
  _$GGetCapsulesData_capsules? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  int? _reuse_count;
  int? get reuse_count => _$this._reuse_count;
  set reuse_count(int? reuse_count) => _$this._reuse_count = reuse_count;

  ListBuilder<GGetCapsulesData_capsules_missions?>? _missions;
  ListBuilder<GGetCapsulesData_capsules_missions?> get missions =>
      _$this._missions ??= ListBuilder<GGetCapsulesData_capsules_missions?>();
  set missions(ListBuilder<GGetCapsulesData_capsules_missions?>? missions) =>
      _$this._missions = missions;

  GGetCapsulesData_capsulesBuilder() {
    GGetCapsulesData_capsules._initializeBuilder(this);
  }

  GGetCapsulesData_capsulesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _type = $v.type;
      _status = $v.status;
      _reuse_count = $v.reuse_count;
      _missions = $v.missions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GGetCapsulesData_capsules other) {
    _$v = other as _$GGetCapsulesData_capsules;
  }

  @override
  void update(void Function(GGetCapsulesData_capsulesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GGetCapsulesData_capsules build() => _build();

  _$GGetCapsulesData_capsules _build() {
    _$GGetCapsulesData_capsules _$result;
    try {
      _$result =
          _$v ??
          _$GGetCapsulesData_capsules._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GGetCapsulesData_capsules',
              'G__typename',
            ),
            id: id,
            type: type,
            status: status,
            reuse_count: reuse_count,
            missions: _missions?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'missions';
        _missions?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GGetCapsulesData_capsules',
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

class _$GGetCapsulesData_capsules_missions
    extends GGetCapsulesData_capsules_missions {
  @override
  final String G__typename;
  @override
  final String? name;
  @override
  final int? flight;

  factory _$GGetCapsulesData_capsules_missions([
    void Function(GGetCapsulesData_capsules_missionsBuilder)? updates,
  ]) => (GGetCapsulesData_capsules_missionsBuilder()..update(updates))._build();

  _$GGetCapsulesData_capsules_missions._({
    required this.G__typename,
    this.name,
    this.flight,
  }) : super._();
  @override
  GGetCapsulesData_capsules_missions rebuild(
    void Function(GGetCapsulesData_capsules_missionsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GGetCapsulesData_capsules_missionsBuilder toBuilder() =>
      GGetCapsulesData_capsules_missionsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GGetCapsulesData_capsules_missions &&
        G__typename == other.G__typename &&
        name == other.name &&
        flight == other.flight;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, flight.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GGetCapsulesData_capsules_missions')
          ..add('G__typename', G__typename)
          ..add('name', name)
          ..add('flight', flight))
        .toString();
  }
}

class GGetCapsulesData_capsules_missionsBuilder
    implements
        Builder<
          GGetCapsulesData_capsules_missions,
          GGetCapsulesData_capsules_missionsBuilder
        > {
  _$GGetCapsulesData_capsules_missions? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _flight;
  int? get flight => _$this._flight;
  set flight(int? flight) => _$this._flight = flight;

  GGetCapsulesData_capsules_missionsBuilder() {
    GGetCapsulesData_capsules_missions._initializeBuilder(this);
  }

  GGetCapsulesData_capsules_missionsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _name = $v.name;
      _flight = $v.flight;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GGetCapsulesData_capsules_missions other) {
    _$v = other as _$GGetCapsulesData_capsules_missions;
  }

  @override
  void update(
    void Function(GGetCapsulesData_capsules_missionsBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GGetCapsulesData_capsules_missions build() => _build();

  _$GGetCapsulesData_capsules_missions _build() {
    final _$result =
        _$v ??
        _$GGetCapsulesData_capsules_missions._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
            G__typename,
            r'GGetCapsulesData_capsules_missions',
            'G__typename',
          ),
          name: name,
          flight: flight,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

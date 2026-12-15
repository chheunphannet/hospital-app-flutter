// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insert_users.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GInsertUserData> _$gInsertUserDataSerializer =
    _$GInsertUserDataSerializer();
Serializer<GInsertUserData_insert_users>
_$gInsertUserDataInsertUsersSerializer =
    _$GInsertUserData_insert_usersSerializer();
Serializer<GInsertUserData_insert_users_returning>
_$gInsertUserDataInsertUsersReturningSerializer =
    _$GInsertUserData_insert_users_returningSerializer();

class _$GInsertUserDataSerializer
    implements StructuredSerializer<GInsertUserData> {
  @override
  final Iterable<Type> types = const [GInsertUserData, _$GInsertUserData];
  @override
  final String wireName = 'GInsertUserData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GInsertUserData object, {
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
    value = object.insert_users;
    if (value != null) {
      result
        ..add('insert_users')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(GInsertUserData_insert_users),
          ),
        );
    }
    return result;
  }

  @override
  GInsertUserData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GInsertUserDataBuilder();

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
        case 'insert_users':
          result.insert_users.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(GInsertUserData_insert_users),
                )!
                as GInsertUserData_insert_users,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GInsertUserData_insert_usersSerializer
    implements StructuredSerializer<GInsertUserData_insert_users> {
  @override
  final Iterable<Type> types = const [
    GInsertUserData_insert_users,
    _$GInsertUserData_insert_users,
  ];
  @override
  final String wireName = 'GInsertUserData_insert_users';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GInsertUserData_insert_users object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'affected_rows',
      serializers.serialize(
        object.affected_rows,
        specifiedType: const FullType(int),
      ),
      'returning',
      serializers.serialize(
        object.returning,
        specifiedType: const FullType(BuiltList, const [
          const FullType(GInsertUserData_insert_users_returning),
        ]),
      ),
    ];

    return result;
  }

  @override
  GInsertUserData_insert_users deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GInsertUserData_insert_usersBuilder();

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
        case 'affected_rows':
          result.affected_rows =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
        case 'returning':
          result.returning.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(GInsertUserData_insert_users_returning),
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

class _$GInsertUserData_insert_users_returningSerializer
    implements StructuredSerializer<GInsertUserData_insert_users_returning> {
  @override
  final Iterable<Type> types = const [
    GInsertUserData_insert_users_returning,
    _$GInsertUserData_insert_users_returning,
  ];
  @override
  final String wireName = 'GInsertUserData_insert_users_returning';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GInsertUserData_insert_users_returning object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'id',
      serializers.serialize(
        object.id,
        specifiedType: const FullType(_i2.Guuid),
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
    value = object.rocket;
    if (value != null) {
      result
        ..add('rocket')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  GInsertUserData_insert_users_returning deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GInsertUserData_insert_users_returningBuilder();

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
          result.id.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(_i2.Guuid),
                )!
                as _i2.Guuid,
          );
          break;
        case 'name':
          result.name =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'rocket':
          result.rocket =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GInsertUserData extends GInsertUserData {
  @override
  final String G__typename;
  @override
  final GInsertUserData_insert_users? insert_users;

  factory _$GInsertUserData([void Function(GInsertUserDataBuilder)? updates]) =>
      (GInsertUserDataBuilder()..update(updates))._build();

  _$GInsertUserData._({required this.G__typename, this.insert_users})
    : super._();
  @override
  GInsertUserData rebuild(void Function(GInsertUserDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GInsertUserDataBuilder toBuilder() => GInsertUserDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GInsertUserData &&
        G__typename == other.G__typename &&
        insert_users == other.insert_users;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, insert_users.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GInsertUserData')
          ..add('G__typename', G__typename)
          ..add('insert_users', insert_users))
        .toString();
  }
}

class GInsertUserDataBuilder
    implements Builder<GInsertUserData, GInsertUserDataBuilder> {
  _$GInsertUserData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GInsertUserData_insert_usersBuilder? _insert_users;
  GInsertUserData_insert_usersBuilder get insert_users =>
      _$this._insert_users ??= GInsertUserData_insert_usersBuilder();
  set insert_users(GInsertUserData_insert_usersBuilder? insert_users) =>
      _$this._insert_users = insert_users;

  GInsertUserDataBuilder() {
    GInsertUserData._initializeBuilder(this);
  }

  GInsertUserDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _insert_users = $v.insert_users?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GInsertUserData other) {
    _$v = other as _$GInsertUserData;
  }

  @override
  void update(void Function(GInsertUserDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GInsertUserData build() => _build();

  _$GInsertUserData _build() {
    _$GInsertUserData _$result;
    try {
      _$result =
          _$v ??
          _$GInsertUserData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GInsertUserData',
              'G__typename',
            ),
            insert_users: _insert_users?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'insert_users';
        _insert_users?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GInsertUserData',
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

class _$GInsertUserData_insert_users extends GInsertUserData_insert_users {
  @override
  final String G__typename;
  @override
  final int affected_rows;
  @override
  final BuiltList<GInsertUserData_insert_users_returning> returning;

  factory _$GInsertUserData_insert_users([
    void Function(GInsertUserData_insert_usersBuilder)? updates,
  ]) => (GInsertUserData_insert_usersBuilder()..update(updates))._build();

  _$GInsertUserData_insert_users._({
    required this.G__typename,
    required this.affected_rows,
    required this.returning,
  }) : super._();
  @override
  GInsertUserData_insert_users rebuild(
    void Function(GInsertUserData_insert_usersBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GInsertUserData_insert_usersBuilder toBuilder() =>
      GInsertUserData_insert_usersBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GInsertUserData_insert_users &&
        G__typename == other.G__typename &&
        affected_rows == other.affected_rows &&
        returning == other.returning;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, affected_rows.hashCode);
    _$hash = $jc(_$hash, returning.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GInsertUserData_insert_users')
          ..add('G__typename', G__typename)
          ..add('affected_rows', affected_rows)
          ..add('returning', returning))
        .toString();
  }
}

class GInsertUserData_insert_usersBuilder
    implements
        Builder<
          GInsertUserData_insert_users,
          GInsertUserData_insert_usersBuilder
        > {
  _$GInsertUserData_insert_users? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _affected_rows;
  int? get affected_rows => _$this._affected_rows;
  set affected_rows(int? affected_rows) =>
      _$this._affected_rows = affected_rows;

  ListBuilder<GInsertUserData_insert_users_returning>? _returning;
  ListBuilder<GInsertUserData_insert_users_returning> get returning =>
      _$this._returning ??=
          ListBuilder<GInsertUserData_insert_users_returning>();
  set returning(
    ListBuilder<GInsertUserData_insert_users_returning>? returning,
  ) => _$this._returning = returning;

  GInsertUserData_insert_usersBuilder() {
    GInsertUserData_insert_users._initializeBuilder(this);
  }

  GInsertUserData_insert_usersBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _affected_rows = $v.affected_rows;
      _returning = $v.returning.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GInsertUserData_insert_users other) {
    _$v = other as _$GInsertUserData_insert_users;
  }

  @override
  void update(void Function(GInsertUserData_insert_usersBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GInsertUserData_insert_users build() => _build();

  _$GInsertUserData_insert_users _build() {
    _$GInsertUserData_insert_users _$result;
    try {
      _$result =
          _$v ??
          _$GInsertUserData_insert_users._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GInsertUserData_insert_users',
              'G__typename',
            ),
            affected_rows: BuiltValueNullFieldError.checkNotNull(
              affected_rows,
              r'GInsertUserData_insert_users',
              'affected_rows',
            ),
            returning: returning.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'returning';
        returning.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GInsertUserData_insert_users',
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

class _$GInsertUserData_insert_users_returning
    extends GInsertUserData_insert_users_returning {
  @override
  final String G__typename;
  @override
  final _i2.Guuid id;
  @override
  final String? name;
  @override
  final String? rocket;

  factory _$GInsertUserData_insert_users_returning([
    void Function(GInsertUserData_insert_users_returningBuilder)? updates,
  ]) => (GInsertUserData_insert_users_returningBuilder()..update(updates))
      ._build();

  _$GInsertUserData_insert_users_returning._({
    required this.G__typename,
    required this.id,
    this.name,
    this.rocket,
  }) : super._();
  @override
  GInsertUserData_insert_users_returning rebuild(
    void Function(GInsertUserData_insert_users_returningBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GInsertUserData_insert_users_returningBuilder toBuilder() =>
      GInsertUserData_insert_users_returningBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GInsertUserData_insert_users_returning &&
        G__typename == other.G__typename &&
        id == other.id &&
        name == other.name &&
        rocket == other.rocket;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, rocket.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GInsertUserData_insert_users_returning',
          )
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('name', name)
          ..add('rocket', rocket))
        .toString();
  }
}

class GInsertUserData_insert_users_returningBuilder
    implements
        Builder<
          GInsertUserData_insert_users_returning,
          GInsertUserData_insert_users_returningBuilder
        > {
  _$GInsertUserData_insert_users_returning? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  _i2.GuuidBuilder? _id;
  _i2.GuuidBuilder get id => _$this._id ??= _i2.GuuidBuilder();
  set id(_i2.GuuidBuilder? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _rocket;
  String? get rocket => _$this._rocket;
  set rocket(String? rocket) => _$this._rocket = rocket;

  GInsertUserData_insert_users_returningBuilder() {
    GInsertUserData_insert_users_returning._initializeBuilder(this);
  }

  GInsertUserData_insert_users_returningBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id.toBuilder();
      _name = $v.name;
      _rocket = $v.rocket;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GInsertUserData_insert_users_returning other) {
    _$v = other as _$GInsertUserData_insert_users_returning;
  }

  @override
  void update(
    void Function(GInsertUserData_insert_users_returningBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GInsertUserData_insert_users_returning build() => _build();

  _$GInsertUserData_insert_users_returning _build() {
    _$GInsertUserData_insert_users_returning _$result;
    try {
      _$result =
          _$v ??
          _$GInsertUserData_insert_users_returning._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GInsertUserData_insert_users_returning',
              'G__typename',
            ),
            id: id.build(),
            name: name,
            rocket: rocket,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'id';
        id.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GInsertUserData_insert_users_returning',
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

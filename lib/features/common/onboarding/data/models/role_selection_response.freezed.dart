// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'role_selection_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RoleSelectionResponse _$RoleSelectionResponseFromJson(
  Map<String, dynamic> json,
) {
  return _RoleSelectionResponse.fromJson(json);
}

/// @nodoc
mixin _$RoleSelectionResponse {
  @_StringConverter()
  String get status => throw _privateConstructorUsedError;
  @_StringConverter()
  String get message => throw _privateConstructorUsedError;
  @_IntConverter()
  int get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_role_selected')
  @_IntConverter()
  int get isRoleSelected => throw _privateConstructorUsedError;
  List<RoleData> get data => throw _privateConstructorUsedError;

  /// Serializes this RoleSelectionResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoleSelectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoleSelectionResponseCopyWith<RoleSelectionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoleSelectionResponseCopyWith<$Res> {
  factory $RoleSelectionResponseCopyWith(
    RoleSelectionResponse value,
    $Res Function(RoleSelectionResponse) then,
  ) = _$RoleSelectionResponseCopyWithImpl<$Res, RoleSelectionResponse>;
  @useResult
  $Res call({
    @_StringConverter() String status,
    @_StringConverter() String message,
    @_IntConverter() int code,
    @JsonKey(name: 'is_role_selected') @_IntConverter() int isRoleSelected,
    List<RoleData> data,
  });
}

/// @nodoc
class _$RoleSelectionResponseCopyWithImpl<
  $Res,
  $Val extends RoleSelectionResponse
>
    implements $RoleSelectionResponseCopyWith<$Res> {
  _$RoleSelectionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoleSelectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? code = null,
    Object? isRoleSelected = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int,
            isRoleSelected: null == isRoleSelected
                ? _value.isRoleSelected
                : isRoleSelected // ignore: cast_nullable_to_non_nullable
                      as int,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<RoleData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RoleSelectionResponseImplCopyWith<$Res>
    implements $RoleSelectionResponseCopyWith<$Res> {
  factory _$$RoleSelectionResponseImplCopyWith(
    _$RoleSelectionResponseImpl value,
    $Res Function(_$RoleSelectionResponseImpl) then,
  ) = __$$RoleSelectionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String status,
    @_StringConverter() String message,
    @_IntConverter() int code,
    @JsonKey(name: 'is_role_selected') @_IntConverter() int isRoleSelected,
    List<RoleData> data,
  });
}

/// @nodoc
class __$$RoleSelectionResponseImplCopyWithImpl<$Res>
    extends
        _$RoleSelectionResponseCopyWithImpl<$Res, _$RoleSelectionResponseImpl>
    implements _$$RoleSelectionResponseImplCopyWith<$Res> {
  __$$RoleSelectionResponseImplCopyWithImpl(
    _$RoleSelectionResponseImpl _value,
    $Res Function(_$RoleSelectionResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RoleSelectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? code = null,
    Object? isRoleSelected = null,
    Object? data = null,
  }) {
    return _then(
      _$RoleSelectionResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        isRoleSelected: null == isRoleSelected
            ? _value.isRoleSelected
            : isRoleSelected // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<RoleData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RoleSelectionResponseImpl implements _RoleSelectionResponse {
  const _$RoleSelectionResponseImpl({
    @_StringConverter() this.status = '',
    @_StringConverter() this.message = '',
    @_IntConverter() this.code = 0,
    @JsonKey(name: 'is_role_selected') @_IntConverter() this.isRoleSelected = 0,
    final List<RoleData> data = const [],
  }) : _data = data;

  factory _$RoleSelectionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoleSelectionResponseImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String status;
  @override
  @JsonKey()
  @_StringConverter()
  final String message;
  @override
  @JsonKey()
  @_IntConverter()
  final int code;
  @override
  @JsonKey(name: 'is_role_selected')
  @_IntConverter()
  final int isRoleSelected;
  final List<RoleData> _data;
  @override
  @JsonKey()
  List<RoleData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'RoleSelectionResponse(status: $status, message: $message, code: $code, isRoleSelected: $isRoleSelected, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoleSelectionResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.isRoleSelected, isRoleSelected) ||
                other.isRoleSelected == isRoleSelected) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    message,
    code,
    isRoleSelected,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of RoleSelectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoleSelectionResponseImplCopyWith<_$RoleSelectionResponseImpl>
  get copyWith =>
      __$$RoleSelectionResponseImplCopyWithImpl<_$RoleSelectionResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RoleSelectionResponseImplToJson(this);
  }
}

abstract class _RoleSelectionResponse implements RoleSelectionResponse {
  const factory _RoleSelectionResponse({
    @_StringConverter() final String status,
    @_StringConverter() final String message,
    @_IntConverter() final int code,
    @JsonKey(name: 'is_role_selected')
    @_IntConverter()
    final int isRoleSelected,
    final List<RoleData> data,
  }) = _$RoleSelectionResponseImpl;

  factory _RoleSelectionResponse.fromJson(Map<String, dynamic> json) =
      _$RoleSelectionResponseImpl.fromJson;

  @override
  @_StringConverter()
  String get status;
  @override
  @_StringConverter()
  String get message;
  @override
  @_IntConverter()
  int get code;
  @override
  @JsonKey(name: 'is_role_selected')
  @_IntConverter()
  int get isRoleSelected;
  @override
  List<RoleData> get data;

  /// Create a copy of RoleSelectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoleSelectionResponseImplCopyWith<_$RoleSelectionResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

RoleData _$RoleDataFromJson(Map<String, dynamic> json) {
  return _RoleData.fromJson(json);
}

/// @nodoc
mixin _$RoleData {
  @_StringConverter()
  String get id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId => throw _privateConstructorUsedError;

  /// Serializes this RoleData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoleData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoleDataCopyWith<RoleData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoleDataCopyWith<$Res> {
  factory $RoleDataCopyWith(RoleData value, $Res Function(RoleData) then) =
      _$RoleDataCopyWithImpl<$Res, RoleData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String role,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
  });
}

/// @nodoc
class _$RoleDataCopyWithImpl<$Res, $Val extends RoleData>
    implements $RoleDataCopyWith<$Res> {
  _$RoleDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoleData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? role = null, Object? roleId = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RoleDataImplCopyWith<$Res>
    implements $RoleDataCopyWith<$Res> {
  factory _$$RoleDataImplCopyWith(
    _$RoleDataImpl value,
    $Res Function(_$RoleDataImpl) then,
  ) = __$$RoleDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String role,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
  });
}

/// @nodoc
class __$$RoleDataImplCopyWithImpl<$Res>
    extends _$RoleDataCopyWithImpl<$Res, _$RoleDataImpl>
    implements _$$RoleDataImplCopyWith<$Res> {
  __$$RoleDataImplCopyWithImpl(
    _$RoleDataImpl _value,
    $Res Function(_$RoleDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RoleData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? role = null, Object? roleId = null}) {
    return _then(
      _$RoleDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RoleDataImpl implements _RoleData {
  const _$RoleDataImpl({
    @_StringConverter() this.id = '',
    @_StringConverter() this.role = '',
    @JsonKey(name: 'role_id') @_StringConverter() this.roleId = '',
  });

  factory _$RoleDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoleDataImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  @override
  @JsonKey()
  @_StringConverter()
  final String role;
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  final String roleId;

  @override
  String toString() {
    return 'RoleData(id: $id, role: $role, roleId: $roleId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoleDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.roleId, roleId) || other.roleId == roleId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, role, roleId);

  /// Create a copy of RoleData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoleDataImplCopyWith<_$RoleDataImpl> get copyWith =>
      __$$RoleDataImplCopyWithImpl<_$RoleDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoleDataImplToJson(this);
  }
}

abstract class _RoleData implements RoleData {
  const factory _RoleData({
    @_StringConverter() final String id,
    @_StringConverter() final String role,
    @JsonKey(name: 'role_id') @_StringConverter() final String roleId,
  }) = _$RoleDataImpl;

  factory _RoleData.fromJson(Map<String, dynamic> json) =
      _$RoleDataImpl.fromJson;

  @override
  @_StringConverter()
  String get id;
  @override
  @_StringConverter()
  String get role;
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId;

  /// Create a copy of RoleData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoleDataImplCopyWith<_$RoleDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

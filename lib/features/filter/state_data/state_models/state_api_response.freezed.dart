// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'state_api_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StateApiResponse _$StateApiResponseFromJson(Map<String, dynamic> json) {
  return _StateApiResponse.fromJson(json);
}

/// @nodoc
mixin _$StateApiResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<StateData> get data => throw _privateConstructorUsedError;

  /// Serializes this StateApiResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StateApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StateApiResponseCopyWith<StateApiResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StateApiResponseCopyWith<$Res> {
  factory $StateApiResponseCopyWith(
    StateApiResponse value,
    $Res Function(StateApiResponse) then,
  ) = _$StateApiResponseCopyWithImpl<$Res, StateApiResponse>;
  @useResult
  $Res call({int code, String status, List<StateData> data});
}

/// @nodoc
class _$StateApiResponseCopyWithImpl<$Res, $Val extends StateApiResponse>
    implements $StateApiResponseCopyWith<$Res> {
  _$StateApiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StateApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null, Object? status = null, Object? data = null}) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<StateData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StateApiResponseImplCopyWith<$Res>
    implements $StateApiResponseCopyWith<$Res> {
  factory _$$StateApiResponseImplCopyWith(
    _$StateApiResponseImpl value,
    $Res Function(_$StateApiResponseImpl) then,
  ) = __$$StateApiResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<StateData> data});
}

/// @nodoc
class __$$StateApiResponseImplCopyWithImpl<$Res>
    extends _$StateApiResponseCopyWithImpl<$Res, _$StateApiResponseImpl>
    implements _$$StateApiResponseImplCopyWith<$Res> {
  __$$StateApiResponseImplCopyWithImpl(
    _$StateApiResponseImpl _value,
    $Res Function(_$StateApiResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StateApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null, Object? status = null, Object? data = null}) {
    return _then(
      _$StateApiResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<StateData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StateApiResponseImpl implements _StateApiResponse {
  const _$StateApiResponseImpl({
    this.code = 0,
    this.status = '',
    final List<StateData> data = const [],
  }) : _data = data;

  factory _$StateApiResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$StateApiResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<StateData> _data;
  @override
  @JsonKey()
  List<StateData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'StateApiResponse(code: $code, status: $status, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StateApiResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of StateApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StateApiResponseImplCopyWith<_$StateApiResponseImpl> get copyWith =>
      __$$StateApiResponseImplCopyWithImpl<_$StateApiResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StateApiResponseImplToJson(this);
  }
}

abstract class _StateApiResponse implements StateApiResponse {
  const factory _StateApiResponse({
    final int code,
    final String status,
    final List<StateData> data,
  }) = _$StateApiResponseImpl;

  factory _StateApiResponse.fromJson(Map<String, dynamic> json) =
      _$StateApiResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<StateData> get data;

  /// Create a copy of StateApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StateApiResponseImplCopyWith<_$StateApiResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StateData _$StateDataFromJson(Map<String, dynamic> json) {
  return _StateData.fromJson(json);
}

/// @nodoc
mixin _$StateData {
  int get id => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get state_name => throw _privateConstructorUsedError;
  String get state_code => throw _privateConstructorUsedError;

  /// Serializes this StateData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StateDataCopyWith<StateData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StateDataCopyWith<$Res> {
  factory $StateDataCopyWith(StateData value, $Res Function(StateData) then) =
      _$StateDataCopyWithImpl<$Res, StateData>;
  @useResult
  $Res call({int id, String state, String state_name, String state_code});
}

/// @nodoc
class _$StateDataCopyWithImpl<$Res, $Val extends StateData>
    implements $StateDataCopyWith<$Res> {
  _$StateDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? state = null,
    Object? state_name = null,
    Object? state_code = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
            state_name: null == state_name
                ? _value.state_name
                : state_name // ignore: cast_nullable_to_non_nullable
                      as String,
            state_code: null == state_code
                ? _value.state_code
                : state_code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StateDataImplCopyWith<$Res>
    implements $StateDataCopyWith<$Res> {
  factory _$$StateDataImplCopyWith(
    _$StateDataImpl value,
    $Res Function(_$StateDataImpl) then,
  ) = __$$StateDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String state, String state_name, String state_code});
}

/// @nodoc
class __$$StateDataImplCopyWithImpl<$Res>
    extends _$StateDataCopyWithImpl<$Res, _$StateDataImpl>
    implements _$$StateDataImplCopyWith<$Res> {
  __$$StateDataImplCopyWithImpl(
    _$StateDataImpl _value,
    $Res Function(_$StateDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? state = null,
    Object? state_name = null,
    Object? state_code = null,
  }) {
    return _then(
      _$StateDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
        state_name: null == state_name
            ? _value.state_name
            : state_name // ignore: cast_nullable_to_non_nullable
                  as String,
        state_code: null == state_code
            ? _value.state_code
            : state_code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StateDataImpl implements _StateData {
  const _$StateDataImpl({
    this.id = 0,
    this.state = '',
    this.state_name = '',
    this.state_code = '',
  });

  factory _$StateDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$StateDataImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String state;
  @override
  @JsonKey()
  final String state_name;
  @override
  @JsonKey()
  final String state_code;

  @override
  String toString() {
    return 'StateData(id: $id, state: $state, state_name: $state_name, state_code: $state_code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StateDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.state_name, state_name) ||
                other.state_name == state_name) &&
            (identical(other.state_code, state_code) ||
                other.state_code == state_code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, state, state_name, state_code);

  /// Create a copy of StateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StateDataImplCopyWith<_$StateDataImpl> get copyWith =>
      __$$StateDataImplCopyWithImpl<_$StateDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StateDataImplToJson(this);
  }
}

abstract class _StateData implements StateData {
  const factory _StateData({
    final int id,
    final String state,
    final String state_name,
    final String state_code,
  }) = _$StateDataImpl;

  factory _StateData.fromJson(Map<String, dynamic> json) =
      _$StateDataImpl.fromJson;

  @override
  int get id;
  @override
  String get state;
  @override
  String get state_name;
  @override
  String get state_code;

  /// Create a copy of StateData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StateDataImplCopyWith<_$StateDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

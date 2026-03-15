// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tab_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TabResponse _$TabResponseFromJson(Map<String, dynamic> json) {
  return _TabResponse.fromJson(json);
}

/// @nodoc
mixin _$TabResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<TabData> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this TabResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TabResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TabResponseCopyWith<TabResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabResponseCopyWith<$Res> {
  factory $TabResponseCopyWith(
    TabResponse value,
    $Res Function(TabResponse) then,
  ) = _$TabResponseCopyWithImpl<$Res, TabResponse>;
  @useResult
  $Res call({int code, String status, List<TabData> data, String message});
}

/// @nodoc
class _$TabResponseCopyWithImpl<$Res, $Val extends TabResponse>
    implements $TabResponseCopyWith<$Res> {
  _$TabResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TabResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? data = null,
    Object? message = null,
  }) {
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
                      as List<TabData>,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TabResponseImplCopyWith<$Res>
    implements $TabResponseCopyWith<$Res> {
  factory _$$TabResponseImplCopyWith(
    _$TabResponseImpl value,
    $Res Function(_$TabResponseImpl) then,
  ) = __$$TabResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<TabData> data, String message});
}

/// @nodoc
class __$$TabResponseImplCopyWithImpl<$Res>
    extends _$TabResponseCopyWithImpl<$Res, _$TabResponseImpl>
    implements _$$TabResponseImplCopyWith<$Res> {
  __$$TabResponseImplCopyWithImpl(
    _$TabResponseImpl _value,
    $Res Function(_$TabResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TabResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? data = null,
    Object? message = null,
  }) {
    return _then(
      _$TabResponseImpl(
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
                  as List<TabData>,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TabResponseImpl implements _TabResponse {
  const _$TabResponseImpl({
    this.code = 0,
    this.status = '',
    final List<TabData> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$TabResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TabResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<TabData> _data;
  @override
  @JsonKey()
  List<TabData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'TabResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    const DeepCollectionEquality().hash(_data),
    message,
  );

  /// Create a copy of TabResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TabResponseImplCopyWith<_$TabResponseImpl> get copyWith =>
      __$$TabResponseImplCopyWithImpl<_$TabResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TabResponseImplToJson(this);
  }
}

abstract class _TabResponse implements TabResponse {
  const factory _TabResponse({
    final int code,
    final String status,
    final List<TabData> data,
    final String message,
  }) = _$TabResponseImpl;

  factory _TabResponse.fromJson(Map<String, dynamic> json) =
      _$TabResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<TabData> get data;
  @override
  String get message;

  /// Create a copy of TabResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TabResponseImplCopyWith<_$TabResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TabData _$TabDataFromJson(Map<String, dynamic> json) {
  return _TabData.fromJson(json);
}

/// @nodoc
mixin _$TabData {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'title')
  String? get title_name => throw _privateConstructorUsedError;

  /// Serializes this TabData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TabData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TabDataCopyWith<TabData> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabDataCopyWith<$Res> {
  factory $TabDataCopyWith(TabData value, $Res Function(TabData) then) =
      _$TabDataCopyWithImpl<$Res, TabData>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title_name,
  });
}

/// @nodoc
class _$TabDataCopyWithImpl<$Res, $Val extends TabData>
    implements $TabDataCopyWith<$Res> {
  _$TabDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TabData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed, Object? title_name = freezed}) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            title_name: freezed == title_name
                ? _value.title_name
                : title_name // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TabDataImplCopyWith<$Res> implements $TabDataCopyWith<$Res> {
  factory _$$TabDataImplCopyWith(
    _$TabDataImpl value,
    $Res Function(_$TabDataImpl) then,
  ) = __$$TabDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title_name,
  });
}

/// @nodoc
class __$$TabDataImplCopyWithImpl<$Res>
    extends _$TabDataCopyWithImpl<$Res, _$TabDataImpl>
    implements _$$TabDataImplCopyWith<$Res> {
  __$$TabDataImplCopyWithImpl(
    _$TabDataImpl _value,
    $Res Function(_$TabDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TabData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed, Object? title_name = freezed}) {
    return _then(
      _$TabDataImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        title_name: freezed == title_name
            ? _value.title_name
            : title_name // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TabDataImpl implements _TabData {
  const _$TabDataImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'title') this.title_name,
  });

  factory _$TabDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$TabDataImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'title')
  final String? title_name;

  @override
  String toString() {
    return 'TabData(id: $id, title_name: $title_name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title_name, title_name) ||
                other.title_name == title_name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title_name);

  /// Create a copy of TabData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TabDataImplCopyWith<_$TabDataImpl> get copyWith =>
      __$$TabDataImplCopyWithImpl<_$TabDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TabDataImplToJson(this);
  }
}

abstract class _TabData implements TabData {
  const factory _TabData({
    @JsonKey(name: 'id') final String? id,
    @JsonKey(name: 'title') final String? title_name,
  }) = _$TabDataImpl;

  factory _TabData.fromJson(Map<String, dynamic> json) = _$TabDataImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  @JsonKey(name: 'title')
  String? get title_name;

  /// Create a copy of TabData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TabDataImplCopyWith<_$TabDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

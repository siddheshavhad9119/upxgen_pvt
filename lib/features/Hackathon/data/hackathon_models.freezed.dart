// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hackathon_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

HackathonResponse _$HackathonResponseFromJson(Map<String, dynamic> json) {
  return _HackathonResponse.fromJson(json);
}

/// @nodoc
mixin _$HackathonResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<HackathonData> get data => throw _privateConstructorUsedError;

  /// Serializes this HackathonResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HackathonResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HackathonResponseCopyWith<HackathonResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HackathonResponseCopyWith<$Res> {
  factory $HackathonResponseCopyWith(
    HackathonResponse value,
    $Res Function(HackathonResponse) then,
  ) = _$HackathonResponseCopyWithImpl<$Res, HackathonResponse>;
  @useResult
  $Res call({
    int code,
    String status,
    String message,
    List<HackathonData> data,
  });
}

/// @nodoc
class _$HackathonResponseCopyWithImpl<$Res, $Val extends HackathonResponse>
    implements $HackathonResponseCopyWith<$Res> {
  _$HackathonResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HackathonResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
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
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<HackathonData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HackathonResponseImplCopyWith<$Res>
    implements $HackathonResponseCopyWith<$Res> {
  factory _$$HackathonResponseImplCopyWith(
    _$HackathonResponseImpl value,
    $Res Function(_$HackathonResponseImpl) then,
  ) = __$$HackathonResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int code,
    String status,
    String message,
    List<HackathonData> data,
  });
}

/// @nodoc
class __$$HackathonResponseImplCopyWithImpl<$Res>
    extends _$HackathonResponseCopyWithImpl<$Res, _$HackathonResponseImpl>
    implements _$$HackathonResponseImplCopyWith<$Res> {
  __$$HackathonResponseImplCopyWithImpl(
    _$HackathonResponseImpl _value,
    $Res Function(_$HackathonResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HackathonResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$HackathonResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<HackathonData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HackathonResponseImpl implements _HackathonResponse {
  const _$HackathonResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    final List<HackathonData> data = const [],
  }) : _data = data;

  factory _$HackathonResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$HackathonResponseImplFromJson(json);

  @override
  final int code;
  @override
  final String status;
  @override
  final String message;
  final List<HackathonData> _data;
  @override
  @JsonKey()
  List<HackathonData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'HackathonResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HackathonResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of HackathonResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HackathonResponseImplCopyWith<_$HackathonResponseImpl> get copyWith =>
      __$$HackathonResponseImplCopyWithImpl<_$HackathonResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$HackathonResponseImplToJson(this);
  }
}

abstract class _HackathonResponse implements HackathonResponse {
  const factory _HackathonResponse({
    required final int code,
    required final String status,
    required final String message,
    final List<HackathonData> data,
  }) = _$HackathonResponseImpl;

  factory _HackathonResponse.fromJson(Map<String, dynamic> json) =
      _$HackathonResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<HackathonData> get data;

  /// Create a copy of HackathonResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HackathonResponseImplCopyWith<_$HackathonResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HackathonData _$HackathonDataFromJson(Map<String, dynamic> json) {
  return _HackathonData.fromJson(json);
}

/// @nodoc
mixin _$HackathonData {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;

  /// Serializes this HackathonData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HackathonData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HackathonDataCopyWith<HackathonData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HackathonDataCopyWith<$Res> {
  factory $HackathonDataCopyWith(
    HackathonData value,
    $Res Function(HackathonData) then,
  ) = _$HackathonDataCopyWithImpl<$Res, HackathonData>;
  @useResult
  $Res call({
    int id,
    String name,
    String description,
    String status,
    String url,
    String image,
  });
}

/// @nodoc
class _$HackathonDataCopyWithImpl<$Res, $Val extends HackathonData>
    implements $HackathonDataCopyWith<$Res> {
  _$HackathonDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HackathonData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? status = null,
    Object? url = null,
    Object? image = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HackathonDataImplCopyWith<$Res>
    implements $HackathonDataCopyWith<$Res> {
  factory _$$HackathonDataImplCopyWith(
    _$HackathonDataImpl value,
    $Res Function(_$HackathonDataImpl) then,
  ) = __$$HackathonDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    String description,
    String status,
    String url,
    String image,
  });
}

/// @nodoc
class __$$HackathonDataImplCopyWithImpl<$Res>
    extends _$HackathonDataCopyWithImpl<$Res, _$HackathonDataImpl>
    implements _$$HackathonDataImplCopyWith<$Res> {
  __$$HackathonDataImplCopyWithImpl(
    _$HackathonDataImpl _value,
    $Res Function(_$HackathonDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HackathonData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? status = null,
    Object? url = null,
    Object? image = null,
  }) {
    return _then(
      _$HackathonDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HackathonDataImpl implements _HackathonData {
  const _$HackathonDataImpl({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
    required this.url,
    required this.image,
  });

  factory _$HackathonDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$HackathonDataImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String description;
  @override
  final String status;
  @override
  final String url;
  @override
  final String image;

  @override
  String toString() {
    return 'HackathonData(id: $id, name: $name, description: $description, status: $status, url: $url, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HackathonDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.image, image) || other.image == image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, description, status, url, image);

  /// Create a copy of HackathonData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HackathonDataImplCopyWith<_$HackathonDataImpl> get copyWith =>
      __$$HackathonDataImplCopyWithImpl<_$HackathonDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HackathonDataImplToJson(this);
  }
}

abstract class _HackathonData implements HackathonData {
  const factory _HackathonData({
    required final int id,
    required final String name,
    required final String description,
    required final String status,
    required final String url,
    required final String image,
  }) = _$HackathonDataImpl;

  factory _HackathonData.fromJson(Map<String, dynamic> json) =
      _$HackathonDataImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get description;
  @override
  String get status;
  @override
  String get url;
  @override
  String get image;

  /// Create a copy of HackathonData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HackathonDataImplCopyWith<_$HackathonDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

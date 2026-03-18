// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fcm_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FcmResponse _$FcmResponseFromJson(Map<String, dynamic> json) {
  return _FcmResponse.fromJson(json);
}

/// @nodoc
mixin _$FcmResponse {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  /// Serializes this FcmResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FcmResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FcmResponseCopyWith<FcmResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FcmResponseCopyWith<$Res> {
  factory $FcmResponseCopyWith(
    FcmResponse value,
    $Res Function(FcmResponse) then,
  ) = _$FcmResponseCopyWithImpl<$Res, FcmResponse>;
  @useResult
  $Res call({bool status, String message, String code});
}

/// @nodoc
class _$FcmResponseCopyWithImpl<$Res, $Val extends FcmResponse>
    implements $FcmResponseCopyWith<$Res> {
  _$FcmResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FcmResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? code = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FcmResponseImplCopyWith<$Res>
    implements $FcmResponseCopyWith<$Res> {
  factory _$$FcmResponseImplCopyWith(
    _$FcmResponseImpl value,
    $Res Function(_$FcmResponseImpl) then,
  ) = __$$FcmResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, String code});
}

/// @nodoc
class __$$FcmResponseImplCopyWithImpl<$Res>
    extends _$FcmResponseCopyWithImpl<$Res, _$FcmResponseImpl>
    implements _$$FcmResponseImplCopyWith<$Res> {
  __$$FcmResponseImplCopyWithImpl(
    _$FcmResponseImpl _value,
    $Res Function(_$FcmResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FcmResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? code = null,
  }) {
    return _then(
      _$FcmResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FcmResponseImpl implements _FcmResponse {
  const _$FcmResponseImpl({
    this.status = false,
    this.message = '',
    this.code = '',
  });

  factory _$FcmResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$FcmResponseImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String code;

  @override
  String toString() {
    return 'FcmResponse(status: $status, message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FcmResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, code);

  /// Create a copy of FcmResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FcmResponseImplCopyWith<_$FcmResponseImpl> get copyWith =>
      __$$FcmResponseImplCopyWithImpl<_$FcmResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FcmResponseImplToJson(this);
  }
}

abstract class _FcmResponse implements FcmResponse {
  const factory _FcmResponse({
    final bool status,
    final String message,
    final String code,
  }) = _$FcmResponseImpl;

  factory _FcmResponse.fromJson(Map<String, dynamic> json) =
      _$FcmResponseImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get code;

  /// Create a copy of FcmResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FcmResponseImplCopyWith<_$FcmResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

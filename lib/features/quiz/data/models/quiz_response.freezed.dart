// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuizResponse _$QuizResponseFromJson(Map<String, dynamic> json) {
  return _QuizResponse.fromJson(json);
}

/// @nodoc
mixin _$QuizResponse {
  @JsonKey(name: 'code')
  int? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  List<QuizData>? get data => throw _privateConstructorUsedError;

  /// Serializes this QuizResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuizResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizResponseCopyWith<QuizResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizResponseCopyWith<$Res> {
  factory $QuizResponseCopyWith(
    QuizResponse value,
    $Res Function(QuizResponse) then,
  ) = _$QuizResponseCopyWithImpl<$Res, QuizResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<QuizData>? data,
  });
}

/// @nodoc
class _$QuizResponseCopyWithImpl<$Res, $Val extends QuizResponse>
    implements $QuizResponseCopyWith<$Res> {
  _$QuizResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<QuizData>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuizResponseImplCopyWith<$Res>
    implements $QuizResponseCopyWith<$Res> {
  factory _$$QuizResponseImplCopyWith(
    _$QuizResponseImpl value,
    $Res Function(_$QuizResponseImpl) then,
  ) = __$$QuizResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<QuizData>? data,
  });
}

/// @nodoc
class __$$QuizResponseImplCopyWithImpl<$Res>
    extends _$QuizResponseCopyWithImpl<$Res, _$QuizResponseImpl>
    implements _$$QuizResponseImplCopyWith<$Res> {
  __$$QuizResponseImplCopyWithImpl(
    _$QuizResponseImpl _value,
    $Res Function(_$QuizResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _$QuizResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<QuizData>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizResponseImpl implements _QuizResponse {
  const _$QuizResponseImpl({
    @JsonKey(name: 'code') this.code,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'message') this.message,
    @JsonKey(name: 'data') final List<QuizData>? data,
  }) : _data = data;

  factory _$QuizResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizResponseImplFromJson(json);

  @override
  @JsonKey(name: 'code')
  final int? code;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'message')
  final String? message;
  final List<QuizData>? _data;
  @override
  @JsonKey(name: 'data')
  List<QuizData>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'QuizResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizResponseImpl &&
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

  /// Create a copy of QuizResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizResponseImplCopyWith<_$QuizResponseImpl> get copyWith =>
      __$$QuizResponseImplCopyWithImpl<_$QuizResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizResponseImplToJson(this);
  }
}

abstract class _QuizResponse implements QuizResponse {
  const factory _QuizResponse({
    @JsonKey(name: 'code') final int? code,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'message') final String? message,
    @JsonKey(name: 'data') final List<QuizData>? data,
  }) = _$QuizResponseImpl;

  factory _QuizResponse.fromJson(Map<String, dynamic> json) =
      _$QuizResponseImpl.fromJson;

  @override
  @JsonKey(name: 'code')
  int? get code;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'message')
  String? get message;
  @override
  @JsonKey(name: 'data')
  List<QuizData>? get data;

  /// Create a copy of QuizResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizResponseImplCopyWith<_$QuizResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuizData _$QuizDataFromJson(Map<String, dynamic> json) {
  return _QuizData.fromJson(json);
}

/// @nodoc
mixin _$QuizData {
  @JsonKey(name: 'strick_value')
  String? get strickValue => throw _privateConstructorUsedError;
  @JsonKey(name: 'strick_count')
  String? get strickCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_strick_count')
  int? get totalStrickCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'quiz_id')
  String? get quizId => throw _privateConstructorUsedError;

  /// Serializes this QuizData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuizData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizDataCopyWith<QuizData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizDataCopyWith<$Res> {
  factory $QuizDataCopyWith(QuizData value, $Res Function(QuizData) then) =
      _$QuizDataCopyWithImpl<$Res, QuizData>;
  @useResult
  $Res call({
    @JsonKey(name: 'strick_value') String? strickValue,
    @JsonKey(name: 'strick_count') String? strickCount,
    @JsonKey(name: 'total_strick_count') int? totalStrickCount,
    @JsonKey(name: 'quiz_id') String? quizId,
  });
}

/// @nodoc
class _$QuizDataCopyWithImpl<$Res, $Val extends QuizData>
    implements $QuizDataCopyWith<$Res> {
  _$QuizDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? strickValue = freezed,
    Object? strickCount = freezed,
    Object? totalStrickCount = freezed,
    Object? quizId = freezed,
  }) {
    return _then(
      _value.copyWith(
            strickValue: freezed == strickValue
                ? _value.strickValue
                : strickValue // ignore: cast_nullable_to_non_nullable
                      as String?,
            strickCount: freezed == strickCount
                ? _value.strickCount
                : strickCount // ignore: cast_nullable_to_non_nullable
                      as String?,
            totalStrickCount: freezed == totalStrickCount
                ? _value.totalStrickCount
                : totalStrickCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            quizId: freezed == quizId
                ? _value.quizId
                : quizId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuizDataImplCopyWith<$Res>
    implements $QuizDataCopyWith<$Res> {
  factory _$$QuizDataImplCopyWith(
    _$QuizDataImpl value,
    $Res Function(_$QuizDataImpl) then,
  ) = __$$QuizDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'strick_value') String? strickValue,
    @JsonKey(name: 'strick_count') String? strickCount,
    @JsonKey(name: 'total_strick_count') int? totalStrickCount,
    @JsonKey(name: 'quiz_id') String? quizId,
  });
}

/// @nodoc
class __$$QuizDataImplCopyWithImpl<$Res>
    extends _$QuizDataCopyWithImpl<$Res, _$QuizDataImpl>
    implements _$$QuizDataImplCopyWith<$Res> {
  __$$QuizDataImplCopyWithImpl(
    _$QuizDataImpl _value,
    $Res Function(_$QuizDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? strickValue = freezed,
    Object? strickCount = freezed,
    Object? totalStrickCount = freezed,
    Object? quizId = freezed,
  }) {
    return _then(
      _$QuizDataImpl(
        strickValue: freezed == strickValue
            ? _value.strickValue
            : strickValue // ignore: cast_nullable_to_non_nullable
                  as String?,
        strickCount: freezed == strickCount
            ? _value.strickCount
            : strickCount // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalStrickCount: freezed == totalStrickCount
            ? _value.totalStrickCount
            : totalStrickCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        quizId: freezed == quizId
            ? _value.quizId
            : quizId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizDataImpl implements _QuizData {
  const _$QuizDataImpl({
    @JsonKey(name: 'strick_value') this.strickValue,
    @JsonKey(name: 'strick_count') this.strickCount,
    @JsonKey(name: 'total_strick_count') this.totalStrickCount,
    @JsonKey(name: 'quiz_id') this.quizId,
  });

  factory _$QuizDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizDataImplFromJson(json);

  @override
  @JsonKey(name: 'strick_value')
  final String? strickValue;
  @override
  @JsonKey(name: 'strick_count')
  final String? strickCount;
  @override
  @JsonKey(name: 'total_strick_count')
  final int? totalStrickCount;
  @override
  @JsonKey(name: 'quiz_id')
  final String? quizId;

  @override
  String toString() {
    return 'QuizData(strickValue: $strickValue, strickCount: $strickCount, totalStrickCount: $totalStrickCount, quizId: $quizId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizDataImpl &&
            (identical(other.strickValue, strickValue) ||
                other.strickValue == strickValue) &&
            (identical(other.strickCount, strickCount) ||
                other.strickCount == strickCount) &&
            (identical(other.totalStrickCount, totalStrickCount) ||
                other.totalStrickCount == totalStrickCount) &&
            (identical(other.quizId, quizId) || other.quizId == quizId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    strickValue,
    strickCount,
    totalStrickCount,
    quizId,
  );

  /// Create a copy of QuizData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizDataImplCopyWith<_$QuizDataImpl> get copyWith =>
      __$$QuizDataImplCopyWithImpl<_$QuizDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizDataImplToJson(this);
  }
}

abstract class _QuizData implements QuizData {
  const factory _QuizData({
    @JsonKey(name: 'strick_value') final String? strickValue,
    @JsonKey(name: 'strick_count') final String? strickCount,
    @JsonKey(name: 'total_strick_count') final int? totalStrickCount,
    @JsonKey(name: 'quiz_id') final String? quizId,
  }) = _$QuizDataImpl;

  factory _QuizData.fromJson(Map<String, dynamic> json) =
      _$QuizDataImpl.fromJson;

  @override
  @JsonKey(name: 'strick_value')
  String? get strickValue;
  @override
  @JsonKey(name: 'strick_count')
  String? get strickCount;
  @override
  @JsonKey(name: 'total_strick_count')
  int? get totalStrickCount;
  @override
  @JsonKey(name: 'quiz_id')
  String? get quizId;

  /// Create a copy of QuizData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizDataImplCopyWith<_$QuizDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClaimResponse _$ClaimResponseFromJson(Map<String, dynamic> json) {
  return _ClaimResponse.fromJson(json);
}

/// @nodoc
mixin _$ClaimResponse {
  @JsonKey(name: 'code')
  int? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  List<ClaimData>? get data => throw _privateConstructorUsedError;

  /// Serializes this ClaimResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClaimResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClaimResponseCopyWith<ClaimResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClaimResponseCopyWith<$Res> {
  factory $ClaimResponseCopyWith(
    ClaimResponse value,
    $Res Function(ClaimResponse) then,
  ) = _$ClaimResponseCopyWithImpl<$Res, ClaimResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<ClaimData>? data,
  });
}

/// @nodoc
class _$ClaimResponseCopyWithImpl<$Res, $Val extends ClaimResponse>
    implements $ClaimResponseCopyWith<$Res> {
  _$ClaimResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClaimResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<ClaimData>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClaimResponseImplCopyWith<$Res>
    implements $ClaimResponseCopyWith<$Res> {
  factory _$$ClaimResponseImplCopyWith(
    _$ClaimResponseImpl value,
    $Res Function(_$ClaimResponseImpl) then,
  ) = __$$ClaimResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<ClaimData>? data,
  });
}

/// @nodoc
class __$$ClaimResponseImplCopyWithImpl<$Res>
    extends _$ClaimResponseCopyWithImpl<$Res, _$ClaimResponseImpl>
    implements _$$ClaimResponseImplCopyWith<$Res> {
  __$$ClaimResponseImplCopyWithImpl(
    _$ClaimResponseImpl _value,
    $Res Function(_$ClaimResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClaimResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _$ClaimResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<ClaimData>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClaimResponseImpl implements _ClaimResponse {
  const _$ClaimResponseImpl({
    @JsonKey(name: 'code') this.code,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'message') this.message,
    @JsonKey(name: 'data') final List<ClaimData>? data,
  }) : _data = data;

  factory _$ClaimResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClaimResponseImplFromJson(json);

  @override
  @JsonKey(name: 'code')
  final int? code;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'message')
  final String? message;
  final List<ClaimData>? _data;
  @override
  @JsonKey(name: 'data')
  List<ClaimData>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ClaimResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClaimResponseImpl &&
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

  /// Create a copy of ClaimResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClaimResponseImplCopyWith<_$ClaimResponseImpl> get copyWith =>
      __$$ClaimResponseImplCopyWithImpl<_$ClaimResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClaimResponseImplToJson(this);
  }
}

abstract class _ClaimResponse implements ClaimResponse {
  const factory _ClaimResponse({
    @JsonKey(name: 'code') final int? code,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'message') final String? message,
    @JsonKey(name: 'data') final List<ClaimData>? data,
  }) = _$ClaimResponseImpl;

  factory _ClaimResponse.fromJson(Map<String, dynamic> json) =
      _$ClaimResponseImpl.fromJson;

  @override
  @JsonKey(name: 'code')
  int? get code;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'message')
  String? get message;
  @override
  @JsonKey(name: 'data')
  List<ClaimData>? get data;

  /// Create a copy of ClaimResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClaimResponseImplCopyWith<_$ClaimResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClaimData _$ClaimDataFromJson(Map<String, dynamic> json) {
  return _ClaimData.fromJson(json);
}

/// @nodoc
mixin _$ClaimData {
  @JsonKey(name: 'day')
  String get day => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_claimed')
  String get isClaimed => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_today')
  String get isToday => throw _privateConstructorUsedError;
  @JsonKey(name: 'claimed_today')
  String get claimedToday => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_strick_count')
  String get totalStrickCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'requested_streak')
  String get requestedStreak => throw _privateConstructorUsedError;
  @JsonKey(name: 'converted_streak')
  String get convertedStreak => throw _privateConstructorUsedError;
  @JsonKey(name: 'coins_added')
  String get coinsAdded => throw _privateConstructorUsedError;
  @JsonKey(name: 'remaining_streak')
  String get remainingStreak => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_coins')
  String get totalCoins => throw _privateConstructorUsedError;

  /// Serializes this ClaimData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClaimData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClaimDataCopyWith<ClaimData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClaimDataCopyWith<$Res> {
  factory $ClaimDataCopyWith(ClaimData value, $Res Function(ClaimData) then) =
      _$ClaimDataCopyWithImpl<$Res, ClaimData>;
  @useResult
  $Res call({
    @JsonKey(name: 'day') String day,
    @JsonKey(name: 'is_claimed') String isClaimed,
    @JsonKey(name: 'is_today') String isToday,
    @JsonKey(name: 'claimed_today') String claimedToday,
    @JsonKey(name: 'total_strick_count') String totalStrickCount,
    @JsonKey(name: 'requested_streak') String requestedStreak,
    @JsonKey(name: 'converted_streak') String convertedStreak,
    @JsonKey(name: 'coins_added') String coinsAdded,
    @JsonKey(name: 'remaining_streak') String remainingStreak,
    @JsonKey(name: 'total_coins') String totalCoins,
  });
}

/// @nodoc
class _$ClaimDataCopyWithImpl<$Res, $Val extends ClaimData>
    implements $ClaimDataCopyWith<$Res> {
  _$ClaimDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClaimData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? isClaimed = null,
    Object? isToday = null,
    Object? claimedToday = null,
    Object? totalStrickCount = null,
    Object? requestedStreak = null,
    Object? convertedStreak = null,
    Object? coinsAdded = null,
    Object? remainingStreak = null,
    Object? totalCoins = null,
  }) {
    return _then(
      _value.copyWith(
            day: null == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as String,
            isClaimed: null == isClaimed
                ? _value.isClaimed
                : isClaimed // ignore: cast_nullable_to_non_nullable
                      as String,
            isToday: null == isToday
                ? _value.isToday
                : isToday // ignore: cast_nullable_to_non_nullable
                      as String,
            claimedToday: null == claimedToday
                ? _value.claimedToday
                : claimedToday // ignore: cast_nullable_to_non_nullable
                      as String,
            totalStrickCount: null == totalStrickCount
                ? _value.totalStrickCount
                : totalStrickCount // ignore: cast_nullable_to_non_nullable
                      as String,
            requestedStreak: null == requestedStreak
                ? _value.requestedStreak
                : requestedStreak // ignore: cast_nullable_to_non_nullable
                      as String,
            convertedStreak: null == convertedStreak
                ? _value.convertedStreak
                : convertedStreak // ignore: cast_nullable_to_non_nullable
                      as String,
            coinsAdded: null == coinsAdded
                ? _value.coinsAdded
                : coinsAdded // ignore: cast_nullable_to_non_nullable
                      as String,
            remainingStreak: null == remainingStreak
                ? _value.remainingStreak
                : remainingStreak // ignore: cast_nullable_to_non_nullable
                      as String,
            totalCoins: null == totalCoins
                ? _value.totalCoins
                : totalCoins // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClaimDataImplCopyWith<$Res>
    implements $ClaimDataCopyWith<$Res> {
  factory _$$ClaimDataImplCopyWith(
    _$ClaimDataImpl value,
    $Res Function(_$ClaimDataImpl) then,
  ) = __$$ClaimDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'day') String day,
    @JsonKey(name: 'is_claimed') String isClaimed,
    @JsonKey(name: 'is_today') String isToday,
    @JsonKey(name: 'claimed_today') String claimedToday,
    @JsonKey(name: 'total_strick_count') String totalStrickCount,
    @JsonKey(name: 'requested_streak') String requestedStreak,
    @JsonKey(name: 'converted_streak') String convertedStreak,
    @JsonKey(name: 'coins_added') String coinsAdded,
    @JsonKey(name: 'remaining_streak') String remainingStreak,
    @JsonKey(name: 'total_coins') String totalCoins,
  });
}

/// @nodoc
class __$$ClaimDataImplCopyWithImpl<$Res>
    extends _$ClaimDataCopyWithImpl<$Res, _$ClaimDataImpl>
    implements _$$ClaimDataImplCopyWith<$Res> {
  __$$ClaimDataImplCopyWithImpl(
    _$ClaimDataImpl _value,
    $Res Function(_$ClaimDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClaimData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? isClaimed = null,
    Object? isToday = null,
    Object? claimedToday = null,
    Object? totalStrickCount = null,
    Object? requestedStreak = null,
    Object? convertedStreak = null,
    Object? coinsAdded = null,
    Object? remainingStreak = null,
    Object? totalCoins = null,
  }) {
    return _then(
      _$ClaimDataImpl(
        day: null == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as String,
        isClaimed: null == isClaimed
            ? _value.isClaimed
            : isClaimed // ignore: cast_nullable_to_non_nullable
                  as String,
        isToday: null == isToday
            ? _value.isToday
            : isToday // ignore: cast_nullable_to_non_nullable
                  as String,
        claimedToday: null == claimedToday
            ? _value.claimedToday
            : claimedToday // ignore: cast_nullable_to_non_nullable
                  as String,
        totalStrickCount: null == totalStrickCount
            ? _value.totalStrickCount
            : totalStrickCount // ignore: cast_nullable_to_non_nullable
                  as String,
        requestedStreak: null == requestedStreak
            ? _value.requestedStreak
            : requestedStreak // ignore: cast_nullable_to_non_nullable
                  as String,
        convertedStreak: null == convertedStreak
            ? _value.convertedStreak
            : convertedStreak // ignore: cast_nullable_to_non_nullable
                  as String,
        coinsAdded: null == coinsAdded
            ? _value.coinsAdded
            : coinsAdded // ignore: cast_nullable_to_non_nullable
                  as String,
        remainingStreak: null == remainingStreak
            ? _value.remainingStreak
            : remainingStreak // ignore: cast_nullable_to_non_nullable
                  as String,
        totalCoins: null == totalCoins
            ? _value.totalCoins
            : totalCoins // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClaimDataImpl implements _ClaimData {
  const _$ClaimDataImpl({
    @JsonKey(name: 'day') this.day = '',
    @JsonKey(name: 'is_claimed') this.isClaimed = '',
    @JsonKey(name: 'is_today') this.isToday = '',
    @JsonKey(name: 'claimed_today') this.claimedToday = '',
    @JsonKey(name: 'total_strick_count') this.totalStrickCount = '',
    @JsonKey(name: 'requested_streak') this.requestedStreak = '',
    @JsonKey(name: 'converted_streak') this.convertedStreak = '',
    @JsonKey(name: 'coins_added') this.coinsAdded = '',
    @JsonKey(name: 'remaining_streak') this.remainingStreak = '',
    @JsonKey(name: 'total_coins') this.totalCoins = '',
  });

  factory _$ClaimDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClaimDataImplFromJson(json);

  @override
  @JsonKey(name: 'day')
  final String day;
  @override
  @JsonKey(name: 'is_claimed')
  final String isClaimed;
  @override
  @JsonKey(name: 'is_today')
  final String isToday;
  @override
  @JsonKey(name: 'claimed_today')
  final String claimedToday;
  @override
  @JsonKey(name: 'total_strick_count')
  final String totalStrickCount;
  @override
  @JsonKey(name: 'requested_streak')
  final String requestedStreak;
  @override
  @JsonKey(name: 'converted_streak')
  final String convertedStreak;
  @override
  @JsonKey(name: 'coins_added')
  final String coinsAdded;
  @override
  @JsonKey(name: 'remaining_streak')
  final String remainingStreak;
  @override
  @JsonKey(name: 'total_coins')
  final String totalCoins;

  @override
  String toString() {
    return 'ClaimData(day: $day, isClaimed: $isClaimed, isToday: $isToday, claimedToday: $claimedToday, totalStrickCount: $totalStrickCount, requestedStreak: $requestedStreak, convertedStreak: $convertedStreak, coinsAdded: $coinsAdded, remainingStreak: $remainingStreak, totalCoins: $totalCoins)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClaimDataImpl &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.isClaimed, isClaimed) ||
                other.isClaimed == isClaimed) &&
            (identical(other.isToday, isToday) || other.isToday == isToday) &&
            (identical(other.claimedToday, claimedToday) ||
                other.claimedToday == claimedToday) &&
            (identical(other.totalStrickCount, totalStrickCount) ||
                other.totalStrickCount == totalStrickCount) &&
            (identical(other.requestedStreak, requestedStreak) ||
                other.requestedStreak == requestedStreak) &&
            (identical(other.convertedStreak, convertedStreak) ||
                other.convertedStreak == convertedStreak) &&
            (identical(other.coinsAdded, coinsAdded) ||
                other.coinsAdded == coinsAdded) &&
            (identical(other.remainingStreak, remainingStreak) ||
                other.remainingStreak == remainingStreak) &&
            (identical(other.totalCoins, totalCoins) ||
                other.totalCoins == totalCoins));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    day,
    isClaimed,
    isToday,
    claimedToday,
    totalStrickCount,
    requestedStreak,
    convertedStreak,
    coinsAdded,
    remainingStreak,
    totalCoins,
  );

  /// Create a copy of ClaimData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClaimDataImplCopyWith<_$ClaimDataImpl> get copyWith =>
      __$$ClaimDataImplCopyWithImpl<_$ClaimDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClaimDataImplToJson(this);
  }
}

abstract class _ClaimData implements ClaimData {
  const factory _ClaimData({
    @JsonKey(name: 'day') final String day,
    @JsonKey(name: 'is_claimed') final String isClaimed,
    @JsonKey(name: 'is_today') final String isToday,
    @JsonKey(name: 'claimed_today') final String claimedToday,
    @JsonKey(name: 'total_strick_count') final String totalStrickCount,
    @JsonKey(name: 'requested_streak') final String requestedStreak,
    @JsonKey(name: 'converted_streak') final String convertedStreak,
    @JsonKey(name: 'coins_added') final String coinsAdded,
    @JsonKey(name: 'remaining_streak') final String remainingStreak,
    @JsonKey(name: 'total_coins') final String totalCoins,
  }) = _$ClaimDataImpl;

  factory _ClaimData.fromJson(Map<String, dynamic> json) =
      _$ClaimDataImpl.fromJson;

  @override
  @JsonKey(name: 'day')
  String get day;
  @override
  @JsonKey(name: 'is_claimed')
  String get isClaimed;
  @override
  @JsonKey(name: 'is_today')
  String get isToday;
  @override
  @JsonKey(name: 'claimed_today')
  String get claimedToday;
  @override
  @JsonKey(name: 'total_strick_count')
  String get totalStrickCount;
  @override
  @JsonKey(name: 'requested_streak')
  String get requestedStreak;
  @override
  @JsonKey(name: 'converted_streak')
  String get convertedStreak;
  @override
  @JsonKey(name: 'coins_added')
  String get coinsAdded;
  @override
  @JsonKey(name: 'remaining_streak')
  String get remainingStreak;
  @override
  @JsonKey(name: 'total_coins')
  String get totalCoins;

  /// Create a copy of ClaimData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClaimDataImplCopyWith<_$ClaimDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoinResponse _$CoinResponseFromJson(Map<String, dynamic> json) {
  return _CoinResponse.fromJson(json);
}

/// @nodoc
mixin _$CoinResponse {
  @JsonKey(name: 'code')
  int? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  List<CoinData>? get data => throw _privateConstructorUsedError;

  /// Serializes this CoinResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinResponseCopyWith<CoinResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinResponseCopyWith<$Res> {
  factory $CoinResponseCopyWith(
    CoinResponse value,
    $Res Function(CoinResponse) then,
  ) = _$CoinResponseCopyWithImpl<$Res, CoinResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<CoinData>? data,
  });
}

/// @nodoc
class _$CoinResponseCopyWithImpl<$Res, $Val extends CoinResponse>
    implements $CoinResponseCopyWith<$Res> {
  _$CoinResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<CoinData>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinResponseImplCopyWith<$Res>
    implements $CoinResponseCopyWith<$Res> {
  factory _$$CoinResponseImplCopyWith(
    _$CoinResponseImpl value,
    $Res Function(_$CoinResponseImpl) then,
  ) = __$$CoinResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<CoinData>? data,
  });
}

/// @nodoc
class __$$CoinResponseImplCopyWithImpl<$Res>
    extends _$CoinResponseCopyWithImpl<$Res, _$CoinResponseImpl>
    implements _$$CoinResponseImplCopyWith<$Res> {
  __$$CoinResponseImplCopyWithImpl(
    _$CoinResponseImpl _value,
    $Res Function(_$CoinResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _$CoinResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<CoinData>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinResponseImpl implements _CoinResponse {
  const _$CoinResponseImpl({
    @JsonKey(name: 'code') this.code,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'message') this.message,
    @JsonKey(name: 'data') final List<CoinData>? data,
  }) : _data = data;

  factory _$CoinResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinResponseImplFromJson(json);

  @override
  @JsonKey(name: 'code')
  final int? code;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'message')
  final String? message;
  final List<CoinData>? _data;
  @override
  @JsonKey(name: 'data')
  List<CoinData>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CoinResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinResponseImpl &&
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

  /// Create a copy of CoinResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinResponseImplCopyWith<_$CoinResponseImpl> get copyWith =>
      __$$CoinResponseImplCopyWithImpl<_$CoinResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinResponseImplToJson(this);
  }
}

abstract class _CoinResponse implements CoinResponse {
  const factory _CoinResponse({
    @JsonKey(name: 'code') final int? code,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'message') final String? message,
    @JsonKey(name: 'data') final List<CoinData>? data,
  }) = _$CoinResponseImpl;

  factory _CoinResponse.fromJson(Map<String, dynamic> json) =
      _$CoinResponseImpl.fromJson;

  @override
  @JsonKey(name: 'code')
  int? get code;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'message')
  String? get message;
  @override
  @JsonKey(name: 'data')
  List<CoinData>? get data;

  /// Create a copy of CoinResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinResponseImplCopyWith<_$CoinResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoinData _$CoinDataFromJson(Map<String, dynamic> json) {
  return _CoinData.fromJson(json);
}

/// @nodoc
mixin _$CoinData {
  @JsonKey(name: 'coin_count')
  String? get coinCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_coin_count')
  int? get totalCoinCount => throw _privateConstructorUsedError;

  /// Serializes this CoinData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinDataCopyWith<CoinData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinDataCopyWith<$Res> {
  factory $CoinDataCopyWith(CoinData value, $Res Function(CoinData) then) =
      _$CoinDataCopyWithImpl<$Res, CoinData>;
  @useResult
  $Res call({
    @JsonKey(name: 'coin_count') String? coinCount,
    @JsonKey(name: 'total_coin_count') int? totalCoinCount,
  });
}

/// @nodoc
class _$CoinDataCopyWithImpl<$Res, $Val extends CoinData>
    implements $CoinDataCopyWith<$Res> {
  _$CoinDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? coinCount = freezed, Object? totalCoinCount = freezed}) {
    return _then(
      _value.copyWith(
            coinCount: freezed == coinCount
                ? _value.coinCount
                : coinCount // ignore: cast_nullable_to_non_nullable
                      as String?,
            totalCoinCount: freezed == totalCoinCount
                ? _value.totalCoinCount
                : totalCoinCount // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinDataImplCopyWith<$Res>
    implements $CoinDataCopyWith<$Res> {
  factory _$$CoinDataImplCopyWith(
    _$CoinDataImpl value,
    $Res Function(_$CoinDataImpl) then,
  ) = __$$CoinDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'coin_count') String? coinCount,
    @JsonKey(name: 'total_coin_count') int? totalCoinCount,
  });
}

/// @nodoc
class __$$CoinDataImplCopyWithImpl<$Res>
    extends _$CoinDataCopyWithImpl<$Res, _$CoinDataImpl>
    implements _$$CoinDataImplCopyWith<$Res> {
  __$$CoinDataImplCopyWithImpl(
    _$CoinDataImpl _value,
    $Res Function(_$CoinDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? coinCount = freezed, Object? totalCoinCount = freezed}) {
    return _then(
      _$CoinDataImpl(
        coinCount: freezed == coinCount
            ? _value.coinCount
            : coinCount // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalCoinCount: freezed == totalCoinCount
            ? _value.totalCoinCount
            : totalCoinCount // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinDataImpl implements _CoinData {
  const _$CoinDataImpl({
    @JsonKey(name: 'coin_count') this.coinCount,
    @JsonKey(name: 'total_coin_count') this.totalCoinCount,
  });

  factory _$CoinDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinDataImplFromJson(json);

  @override
  @JsonKey(name: 'coin_count')
  final String? coinCount;
  @override
  @JsonKey(name: 'total_coin_count')
  final int? totalCoinCount;

  @override
  String toString() {
    return 'CoinData(coinCount: $coinCount, totalCoinCount: $totalCoinCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinDataImpl &&
            (identical(other.coinCount, coinCount) ||
                other.coinCount == coinCount) &&
            (identical(other.totalCoinCount, totalCoinCount) ||
                other.totalCoinCount == totalCoinCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, coinCount, totalCoinCount);

  /// Create a copy of CoinData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinDataImplCopyWith<_$CoinDataImpl> get copyWith =>
      __$$CoinDataImplCopyWithImpl<_$CoinDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinDataImplToJson(this);
  }
}

abstract class _CoinData implements CoinData {
  const factory _CoinData({
    @JsonKey(name: 'coin_count') final String? coinCount,
    @JsonKey(name: 'total_coin_count') final int? totalCoinCount,
  }) = _$CoinDataImpl;

  factory _CoinData.fromJson(Map<String, dynamic> json) =
      _$CoinDataImpl.fromJson;

  @override
  @JsonKey(name: 'coin_count')
  String? get coinCount;
  @override
  @JsonKey(name: 'total_coin_count')
  int? get totalCoinCount;

  /// Create a copy of CoinData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinDataImplCopyWith<_$CoinDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

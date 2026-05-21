// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'total_strick_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TotalStrickResponse _$TotalStrickResponseFromJson(Map<String, dynamic> json) {
  return _TotalStrickResponse.fromJson(json);
}

/// @nodoc
mixin _$TotalStrickResponse {
  @JsonKey(name: 'status')
  bool? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_count')
  String? get totalCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_strick_count')
  String? get totalStrickCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  List<StrickData> get data => throw _privateConstructorUsedError;
  @JsonKey(name: 'streak_master')
  List<StreakMaster> get streakMaster => throw _privateConstructorUsedError;

  /// Serializes this TotalStrickResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TotalStrickResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TotalStrickResponseCopyWith<TotalStrickResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TotalStrickResponseCopyWith<$Res> {
  factory $TotalStrickResponseCopyWith(
    TotalStrickResponse value,
    $Res Function(TotalStrickResponse) then,
  ) = _$TotalStrickResponseCopyWithImpl<$Res, TotalStrickResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'status') bool? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'total_count') String? totalCount,
    @JsonKey(name: 'total_strick_count') String? totalStrickCount,
    @JsonKey(name: 'data') List<StrickData> data,
    @JsonKey(name: 'streak_master') List<StreakMaster> streakMaster,
  });
}

/// @nodoc
class _$TotalStrickResponseCopyWithImpl<$Res, $Val extends TotalStrickResponse>
    implements $TotalStrickResponseCopyWith<$Res> {
  _$TotalStrickResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TotalStrickResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? totalCount = freezed,
    Object? totalStrickCount = freezed,
    Object? data = null,
    Object? streakMaster = null,
  }) {
    return _then(
      _value.copyWith(
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            totalCount: freezed == totalCount
                ? _value.totalCount
                : totalCount // ignore: cast_nullable_to_non_nullable
                      as String?,
            totalStrickCount: freezed == totalStrickCount
                ? _value.totalStrickCount
                : totalStrickCount // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<StrickData>,
            streakMaster: null == streakMaster
                ? _value.streakMaster
                : streakMaster // ignore: cast_nullable_to_non_nullable
                      as List<StreakMaster>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TotalStrickResponseImplCopyWith<$Res>
    implements $TotalStrickResponseCopyWith<$Res> {
  factory _$$TotalStrickResponseImplCopyWith(
    _$TotalStrickResponseImpl value,
    $Res Function(_$TotalStrickResponseImpl) then,
  ) = __$$TotalStrickResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'status') bool? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'total_count') String? totalCount,
    @JsonKey(name: 'total_strick_count') String? totalStrickCount,
    @JsonKey(name: 'data') List<StrickData> data,
    @JsonKey(name: 'streak_master') List<StreakMaster> streakMaster,
  });
}

/// @nodoc
class __$$TotalStrickResponseImplCopyWithImpl<$Res>
    extends _$TotalStrickResponseCopyWithImpl<$Res, _$TotalStrickResponseImpl>
    implements _$$TotalStrickResponseImplCopyWith<$Res> {
  __$$TotalStrickResponseImplCopyWithImpl(
    _$TotalStrickResponseImpl _value,
    $Res Function(_$TotalStrickResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TotalStrickResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? totalCount = freezed,
    Object? totalStrickCount = freezed,
    Object? data = null,
    Object? streakMaster = null,
  }) {
    return _then(
      _$TotalStrickResponseImpl(
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalCount: freezed == totalCount
            ? _value.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalStrickCount: freezed == totalStrickCount
            ? _value.totalStrickCount
            : totalStrickCount // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<StrickData>,
        streakMaster: null == streakMaster
            ? _value._streakMaster
            : streakMaster // ignore: cast_nullable_to_non_nullable
                  as List<StreakMaster>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TotalStrickResponseImpl implements _TotalStrickResponse {
  const _$TotalStrickResponseImpl({
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'message') this.message,
    @JsonKey(name: 'total_count') this.totalCount,
    @JsonKey(name: 'total_strick_count') this.totalStrickCount,
    @JsonKey(name: 'data') final List<StrickData> data = const [],
    @JsonKey(name: 'streak_master')
    final List<StreakMaster> streakMaster = const [],
  }) : _data = data,
       _streakMaster = streakMaster;

  factory _$TotalStrickResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TotalStrickResponseImplFromJson(json);

  @override
  @JsonKey(name: 'status')
  final bool? status;
  @override
  @JsonKey(name: 'message')
  final String? message;
  @override
  @JsonKey(name: 'total_count')
  final String? totalCount;
  @override
  @JsonKey(name: 'total_strick_count')
  final String? totalStrickCount;
  final List<StrickData> _data;
  @override
  @JsonKey(name: 'data')
  List<StrickData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  final List<StreakMaster> _streakMaster;
  @override
  @JsonKey(name: 'streak_master')
  List<StreakMaster> get streakMaster {
    if (_streakMaster is EqualUnmodifiableListView) return _streakMaster;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_streakMaster);
  }

  @override
  String toString() {
    return 'TotalStrickResponse(status: $status, message: $message, totalCount: $totalCount, totalStrickCount: $totalStrickCount, data: $data, streakMaster: $streakMaster)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotalStrickResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.totalStrickCount, totalStrickCount) ||
                other.totalStrickCount == totalStrickCount) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality().equals(
              other._streakMaster,
              _streakMaster,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    message,
    totalCount,
    totalStrickCount,
    const DeepCollectionEquality().hash(_data),
    const DeepCollectionEquality().hash(_streakMaster),
  );

  /// Create a copy of TotalStrickResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotalStrickResponseImplCopyWith<_$TotalStrickResponseImpl> get copyWith =>
      __$$TotalStrickResponseImplCopyWithImpl<_$TotalStrickResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TotalStrickResponseImplToJson(this);
  }
}

abstract class _TotalStrickResponse implements TotalStrickResponse {
  const factory _TotalStrickResponse({
    @JsonKey(name: 'status') final bool? status,
    @JsonKey(name: 'message') final String? message,
    @JsonKey(name: 'total_count') final String? totalCount,
    @JsonKey(name: 'total_strick_count') final String? totalStrickCount,
    @JsonKey(name: 'data') final List<StrickData> data,
    @JsonKey(name: 'streak_master') final List<StreakMaster> streakMaster,
  }) = _$TotalStrickResponseImpl;

  factory _TotalStrickResponse.fromJson(Map<String, dynamic> json) =
      _$TotalStrickResponseImpl.fromJson;

  @override
  @JsonKey(name: 'status')
  bool? get status;
  @override
  @JsonKey(name: 'message')
  String? get message;
  @override
  @JsonKey(name: 'total_count')
  String? get totalCount;
  @override
  @JsonKey(name: 'total_strick_count')
  String? get totalStrickCount;
  @override
  @JsonKey(name: 'data')
  List<StrickData> get data;
  @override
  @JsonKey(name: 'streak_master')
  List<StreakMaster> get streakMaster;

  /// Create a copy of TotalStrickResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotalStrickResponseImplCopyWith<_$TotalStrickResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DailyActivity _$DailyActivityFromJson(Map<String, dynamic> json) {
  return _DailyActivity.fromJson(json);
}

/// @nodoc
mixin _$DailyActivity {
  @JsonKey(name: 'count')
  String? get count => throw _privateConstructorUsedError;
  @JsonKey(name: 'percentage')
  String? get percentage => throw _privateConstructorUsedError;

  /// Serializes this DailyActivity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DailyActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyActivityCopyWith<DailyActivity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyActivityCopyWith<$Res> {
  factory $DailyActivityCopyWith(
    DailyActivity value,
    $Res Function(DailyActivity) then,
  ) = _$DailyActivityCopyWithImpl<$Res, DailyActivity>;
  @useResult
  $Res call({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  });
}

/// @nodoc
class _$DailyActivityCopyWithImpl<$Res, $Val extends DailyActivity>
    implements $DailyActivityCopyWith<$Res> {
  _$DailyActivityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyActivity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = freezed, Object? percentage = freezed}) {
    return _then(
      _value.copyWith(
            count: freezed == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as String?,
            percentage: freezed == percentage
                ? _value.percentage
                : percentage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DailyActivityImplCopyWith<$Res>
    implements $DailyActivityCopyWith<$Res> {
  factory _$$DailyActivityImplCopyWith(
    _$DailyActivityImpl value,
    $Res Function(_$DailyActivityImpl) then,
  ) = __$$DailyActivityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  });
}

/// @nodoc
class __$$DailyActivityImplCopyWithImpl<$Res>
    extends _$DailyActivityCopyWithImpl<$Res, _$DailyActivityImpl>
    implements _$$DailyActivityImplCopyWith<$Res> {
  __$$DailyActivityImplCopyWithImpl(
    _$DailyActivityImpl _value,
    $Res Function(_$DailyActivityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DailyActivity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = freezed, Object? percentage = freezed}) {
    return _then(
      _$DailyActivityImpl(
        count: freezed == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as String?,
        percentage: freezed == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyActivityImpl implements _DailyActivity {
  const _$DailyActivityImpl({
    @JsonKey(name: 'count') this.count,
    @JsonKey(name: 'percentage') this.percentage,
  });

  factory _$DailyActivityImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyActivityImplFromJson(json);

  @override
  @JsonKey(name: 'count')
  final String? count;
  @override
  @JsonKey(name: 'percentage')
  final String? percentage;

  @override
  String toString() {
    return 'DailyActivity(count: $count, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyActivityImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, percentage);

  /// Create a copy of DailyActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyActivityImplCopyWith<_$DailyActivityImpl> get copyWith =>
      __$$DailyActivityImplCopyWithImpl<_$DailyActivityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyActivityImplToJson(this);
  }
}

abstract class _DailyActivity implements DailyActivity {
  const factory _DailyActivity({
    @JsonKey(name: 'count') final String? count,
    @JsonKey(name: 'percentage') final String? percentage,
  }) = _$DailyActivityImpl;

  factory _DailyActivity.fromJson(Map<String, dynamic> json) =
      _$DailyActivityImpl.fromJson;

  @override
  @JsonKey(name: 'count')
  String? get count;
  @override
  @JsonKey(name: 'percentage')
  String? get percentage;

  /// Create a copy of DailyActivity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyActivityImplCopyWith<_$DailyActivityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Networking _$NetworkingFromJson(Map<String, dynamic> json) {
  return _Networking.fromJson(json);
}

/// @nodoc
mixin _$Networking {
  @JsonKey(name: 'count')
  String? get count => throw _privateConstructorUsedError;
  @JsonKey(name: 'percentage')
  String? get percentage => throw _privateConstructorUsedError;

  /// Serializes this Networking to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Networking
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkingCopyWith<Networking> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkingCopyWith<$Res> {
  factory $NetworkingCopyWith(
    Networking value,
    $Res Function(Networking) then,
  ) = _$NetworkingCopyWithImpl<$Res, Networking>;
  @useResult
  $Res call({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  });
}

/// @nodoc
class _$NetworkingCopyWithImpl<$Res, $Val extends Networking>
    implements $NetworkingCopyWith<$Res> {
  _$NetworkingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Networking
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = freezed, Object? percentage = freezed}) {
    return _then(
      _value.copyWith(
            count: freezed == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as String?,
            percentage: freezed == percentage
                ? _value.percentage
                : percentage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NetworkingImplCopyWith<$Res>
    implements $NetworkingCopyWith<$Res> {
  factory _$$NetworkingImplCopyWith(
    _$NetworkingImpl value,
    $Res Function(_$NetworkingImpl) then,
  ) = __$$NetworkingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  });
}

/// @nodoc
class __$$NetworkingImplCopyWithImpl<$Res>
    extends _$NetworkingCopyWithImpl<$Res, _$NetworkingImpl>
    implements _$$NetworkingImplCopyWith<$Res> {
  __$$NetworkingImplCopyWithImpl(
    _$NetworkingImpl _value,
    $Res Function(_$NetworkingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Networking
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = freezed, Object? percentage = freezed}) {
    return _then(
      _$NetworkingImpl(
        count: freezed == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as String?,
        percentage: freezed == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkingImpl implements _Networking {
  const _$NetworkingImpl({
    @JsonKey(name: 'count') this.count,
    @JsonKey(name: 'percentage') this.percentage,
  });

  factory _$NetworkingImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkingImplFromJson(json);

  @override
  @JsonKey(name: 'count')
  final String? count;
  @override
  @JsonKey(name: 'percentage')
  final String? percentage;

  @override
  String toString() {
    return 'Networking(count: $count, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkingImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, percentage);

  /// Create a copy of Networking
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkingImplCopyWith<_$NetworkingImpl> get copyWith =>
      __$$NetworkingImplCopyWithImpl<_$NetworkingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkingImplToJson(this);
  }
}

abstract class _Networking implements Networking {
  const factory _Networking({
    @JsonKey(name: 'count') final String? count,
    @JsonKey(name: 'percentage') final String? percentage,
  }) = _$NetworkingImpl;

  factory _Networking.fromJson(Map<String, dynamic> json) =
      _$NetworkingImpl.fromJson;

  @override
  @JsonKey(name: 'count')
  String? get count;
  @override
  @JsonKey(name: 'percentage')
  String? get percentage;

  /// Create a copy of Networking
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkingImplCopyWith<_$NetworkingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Quiz _$QuizFromJson(Map<String, dynamic> json) {
  return _Quiz.fromJson(json);
}

/// @nodoc
mixin _$Quiz {
  @JsonKey(name: 'count')
  String? get count => throw _privateConstructorUsedError;
  @JsonKey(name: 'percentage')
  String? get percentage => throw _privateConstructorUsedError;

  /// Serializes this Quiz to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Quiz
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizCopyWith<Quiz> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizCopyWith<$Res> {
  factory $QuizCopyWith(Quiz value, $Res Function(Quiz) then) =
      _$QuizCopyWithImpl<$Res, Quiz>;
  @useResult
  $Res call({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  });
}

/// @nodoc
class _$QuizCopyWithImpl<$Res, $Val extends Quiz>
    implements $QuizCopyWith<$Res> {
  _$QuizCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Quiz
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = freezed, Object? percentage = freezed}) {
    return _then(
      _value.copyWith(
            count: freezed == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as String?,
            percentage: freezed == percentage
                ? _value.percentage
                : percentage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuizImplCopyWith<$Res> implements $QuizCopyWith<$Res> {
  factory _$$QuizImplCopyWith(
    _$QuizImpl value,
    $Res Function(_$QuizImpl) then,
  ) = __$$QuizImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  });
}

/// @nodoc
class __$$QuizImplCopyWithImpl<$Res>
    extends _$QuizCopyWithImpl<$Res, _$QuizImpl>
    implements _$$QuizImplCopyWith<$Res> {
  __$$QuizImplCopyWithImpl(_$QuizImpl _value, $Res Function(_$QuizImpl) _then)
    : super(_value, _then);

  /// Create a copy of Quiz
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = freezed, Object? percentage = freezed}) {
    return _then(
      _$QuizImpl(
        count: freezed == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as String?,
        percentage: freezed == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizImpl implements _Quiz {
  const _$QuizImpl({
    @JsonKey(name: 'count') this.count,
    @JsonKey(name: 'percentage') this.percentage,
  });

  factory _$QuizImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizImplFromJson(json);

  @override
  @JsonKey(name: 'count')
  final String? count;
  @override
  @JsonKey(name: 'percentage')
  final String? percentage;

  @override
  String toString() {
    return 'Quiz(count: $count, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, percentage);

  /// Create a copy of Quiz
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizImplCopyWith<_$QuizImpl> get copyWith =>
      __$$QuizImplCopyWithImpl<_$QuizImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizImplToJson(this);
  }
}

abstract class _Quiz implements Quiz {
  const factory _Quiz({
    @JsonKey(name: 'count') final String? count,
    @JsonKey(name: 'percentage') final String? percentage,
  }) = _$QuizImpl;

  factory _Quiz.fromJson(Map<String, dynamic> json) = _$QuizImpl.fromJson;

  @override
  @JsonKey(name: 'count')
  String? get count;
  @override
  @JsonKey(name: 'percentage')
  String? get percentage;

  /// Create a copy of Quiz
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizImplCopyWith<_$QuizImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StrickData _$StrickDataFromJson(Map<String, dynamic> json) {
  return _StrickData.fromJson(json);
}

/// @nodoc
mixin _$StrickData {
  @JsonKey(name: 'daily_activity')
  ActivityData get dailyActivity => throw _privateConstructorUsedError;
  @JsonKey(name: 'networking')
  ActivityData get networking => throw _privateConstructorUsedError;
  @JsonKey(name: 'quiz')
  ActivityData get quiz => throw _privateConstructorUsedError;

  /// Serializes this StrickData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StrickDataCopyWith<StrickData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StrickDataCopyWith<$Res> {
  factory $StrickDataCopyWith(
    StrickData value,
    $Res Function(StrickData) then,
  ) = _$StrickDataCopyWithImpl<$Res, StrickData>;
  @useResult
  $Res call({
    @JsonKey(name: 'daily_activity') ActivityData dailyActivity,
    @JsonKey(name: 'networking') ActivityData networking,
    @JsonKey(name: 'quiz') ActivityData quiz,
  });

  $ActivityDataCopyWith<$Res> get dailyActivity;
  $ActivityDataCopyWith<$Res> get networking;
  $ActivityDataCopyWith<$Res> get quiz;
}

/// @nodoc
class _$StrickDataCopyWithImpl<$Res, $Val extends StrickData>
    implements $StrickDataCopyWith<$Res> {
  _$StrickDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyActivity = null,
    Object? networking = null,
    Object? quiz = null,
  }) {
    return _then(
      _value.copyWith(
            dailyActivity: null == dailyActivity
                ? _value.dailyActivity
                : dailyActivity // ignore: cast_nullable_to_non_nullable
                      as ActivityData,
            networking: null == networking
                ? _value.networking
                : networking // ignore: cast_nullable_to_non_nullable
                      as ActivityData,
            quiz: null == quiz
                ? _value.quiz
                : quiz // ignore: cast_nullable_to_non_nullable
                      as ActivityData,
          )
          as $Val,
    );
  }

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActivityDataCopyWith<$Res> get dailyActivity {
    return $ActivityDataCopyWith<$Res>(_value.dailyActivity, (value) {
      return _then(_value.copyWith(dailyActivity: value) as $Val);
    });
  }

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActivityDataCopyWith<$Res> get networking {
    return $ActivityDataCopyWith<$Res>(_value.networking, (value) {
      return _then(_value.copyWith(networking: value) as $Val);
    });
  }

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActivityDataCopyWith<$Res> get quiz {
    return $ActivityDataCopyWith<$Res>(_value.quiz, (value) {
      return _then(_value.copyWith(quiz: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StrickDataImplCopyWith<$Res>
    implements $StrickDataCopyWith<$Res> {
  factory _$$StrickDataImplCopyWith(
    _$StrickDataImpl value,
    $Res Function(_$StrickDataImpl) then,
  ) = __$$StrickDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'daily_activity') ActivityData dailyActivity,
    @JsonKey(name: 'networking') ActivityData networking,
    @JsonKey(name: 'quiz') ActivityData quiz,
  });

  @override
  $ActivityDataCopyWith<$Res> get dailyActivity;
  @override
  $ActivityDataCopyWith<$Res> get networking;
  @override
  $ActivityDataCopyWith<$Res> get quiz;
}

/// @nodoc
class __$$StrickDataImplCopyWithImpl<$Res>
    extends _$StrickDataCopyWithImpl<$Res, _$StrickDataImpl>
    implements _$$StrickDataImplCopyWith<$Res> {
  __$$StrickDataImplCopyWithImpl(
    _$StrickDataImpl _value,
    $Res Function(_$StrickDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyActivity = null,
    Object? networking = null,
    Object? quiz = null,
  }) {
    return _then(
      _$StrickDataImpl(
        dailyActivity: null == dailyActivity
            ? _value.dailyActivity
            : dailyActivity // ignore: cast_nullable_to_non_nullable
                  as ActivityData,
        networking: null == networking
            ? _value.networking
            : networking // ignore: cast_nullable_to_non_nullable
                  as ActivityData,
        quiz: null == quiz
            ? _value.quiz
            : quiz // ignore: cast_nullable_to_non_nullable
                  as ActivityData,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StrickDataImpl implements _StrickData {
  const _$StrickDataImpl({
    @JsonKey(name: 'daily_activity') required this.dailyActivity,
    @JsonKey(name: 'networking') required this.networking,
    @JsonKey(name: 'quiz') required this.quiz,
  });

  factory _$StrickDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$StrickDataImplFromJson(json);

  @override
  @JsonKey(name: 'daily_activity')
  final ActivityData dailyActivity;
  @override
  @JsonKey(name: 'networking')
  final ActivityData networking;
  @override
  @JsonKey(name: 'quiz')
  final ActivityData quiz;

  @override
  String toString() {
    return 'StrickData(dailyActivity: $dailyActivity, networking: $networking, quiz: $quiz)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StrickDataImpl &&
            (identical(other.dailyActivity, dailyActivity) ||
                other.dailyActivity == dailyActivity) &&
            (identical(other.networking, networking) ||
                other.networking == networking) &&
            (identical(other.quiz, quiz) || other.quiz == quiz));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dailyActivity, networking, quiz);

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StrickDataImplCopyWith<_$StrickDataImpl> get copyWith =>
      __$$StrickDataImplCopyWithImpl<_$StrickDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StrickDataImplToJson(this);
  }
}

abstract class _StrickData implements StrickData {
  const factory _StrickData({
    @JsonKey(name: 'daily_activity') required final ActivityData dailyActivity,
    @JsonKey(name: 'networking') required final ActivityData networking,
    @JsonKey(name: 'quiz') required final ActivityData quiz,
  }) = _$StrickDataImpl;

  factory _StrickData.fromJson(Map<String, dynamic> json) =
      _$StrickDataImpl.fromJson;

  @override
  @JsonKey(name: 'daily_activity')
  ActivityData get dailyActivity;
  @override
  @JsonKey(name: 'networking')
  ActivityData get networking;
  @override
  @JsonKey(name: 'quiz')
  ActivityData get quiz;

  /// Create a copy of StrickData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StrickDataImplCopyWith<_$StrickDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActivityData _$ActivityDataFromJson(Map<String, dynamic> json) {
  return _ActivityData.fromJson(json);
}

/// @nodoc
mixin _$ActivityData {
  @JsonKey(name: 'count')
  String get count => throw _privateConstructorUsedError;
  @JsonKey(name: 'percentage')
  String get percentage => throw _privateConstructorUsedError;

  /// Serializes this ActivityData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivityData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityDataCopyWith<ActivityData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityDataCopyWith<$Res> {
  factory $ActivityDataCopyWith(
    ActivityData value,
    $Res Function(ActivityData) then,
  ) = _$ActivityDataCopyWithImpl<$Res, ActivityData>;
  @useResult
  $Res call({
    @JsonKey(name: 'count') String count,
    @JsonKey(name: 'percentage') String percentage,
  });
}

/// @nodoc
class _$ActivityDataCopyWithImpl<$Res, $Val extends ActivityData>
    implements $ActivityDataCopyWith<$Res> {
  _$ActivityDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? percentage = null}) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as String,
            percentage: null == percentage
                ? _value.percentage
                : percentage // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActivityDataImplCopyWith<$Res>
    implements $ActivityDataCopyWith<$Res> {
  factory _$$ActivityDataImplCopyWith(
    _$ActivityDataImpl value,
    $Res Function(_$ActivityDataImpl) then,
  ) = __$$ActivityDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'count') String count,
    @JsonKey(name: 'percentage') String percentage,
  });
}

/// @nodoc
class __$$ActivityDataImplCopyWithImpl<$Res>
    extends _$ActivityDataCopyWithImpl<$Res, _$ActivityDataImpl>
    implements _$$ActivityDataImplCopyWith<$Res> {
  __$$ActivityDataImplCopyWithImpl(
    _$ActivityDataImpl _value,
    $Res Function(_$ActivityDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? percentage = null}) {
    return _then(
      _$ActivityDataImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as String,
        percentage: null == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ActivityDataImpl implements _ActivityData {
  const _$ActivityDataImpl({
    @JsonKey(name: 'count') this.count = '',
    @JsonKey(name: 'percentage') this.percentage = '',
  });

  factory _$ActivityDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityDataImplFromJson(json);

  @override
  @JsonKey(name: 'count')
  final String count;
  @override
  @JsonKey(name: 'percentage')
  final String percentage;

  @override
  String toString() {
    return 'ActivityData(count: $count, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityDataImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, percentage);

  /// Create a copy of ActivityData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityDataImplCopyWith<_$ActivityDataImpl> get copyWith =>
      __$$ActivityDataImplCopyWithImpl<_$ActivityDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityDataImplToJson(this);
  }
}

abstract class _ActivityData implements ActivityData {
  const factory _ActivityData({
    @JsonKey(name: 'count') final String count,
    @JsonKey(name: 'percentage') final String percentage,
  }) = _$ActivityDataImpl;

  factory _ActivityData.fromJson(Map<String, dynamic> json) =
      _$ActivityDataImpl.fromJson;

  @override
  @JsonKey(name: 'count')
  String get count;
  @override
  @JsonKey(name: 'percentage')
  String get percentage;

  /// Create a copy of ActivityData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityDataImplCopyWith<_$ActivityDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StreakMaster _$StreakMasterFromJson(Map<String, dynamic> json) {
  return _StreakMaster.fromJson(json);
}

/// @nodoc
mixin _$StreakMaster {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'type')
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'task_name')
  String? get taskName => throw _privateConstructorUsedError;
  @JsonKey(name: 'strick_value')
  String? get strickValue => throw _privateConstructorUsedError;
  @JsonKey(name: 'description')
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this StreakMaster to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StreakMaster
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StreakMasterCopyWith<StreakMaster> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StreakMasterCopyWith<$Res> {
  factory $StreakMasterCopyWith(
    StreakMaster value,
    $Res Function(StreakMaster) then,
  ) = _$StreakMasterCopyWithImpl<$Res, StreakMaster>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'task_name') String? taskName,
    @JsonKey(name: 'strick_value') String? strickValue,
    @JsonKey(name: 'description') String? description,
  });
}

/// @nodoc
class _$StreakMasterCopyWithImpl<$Res, $Val extends StreakMaster>
    implements $StreakMasterCopyWith<$Res> {
  _$StreakMasterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StreakMaster
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = freezed,
    Object? taskName = freezed,
    Object? strickValue = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String?,
            taskName: freezed == taskName
                ? _value.taskName
                : taskName // ignore: cast_nullable_to_non_nullable
                      as String?,
            strickValue: freezed == strickValue
                ? _value.strickValue
                : strickValue // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StreakMasterImplCopyWith<$Res>
    implements $StreakMasterCopyWith<$Res> {
  factory _$$StreakMasterImplCopyWith(
    _$StreakMasterImpl value,
    $Res Function(_$StreakMasterImpl) then,
  ) = __$$StreakMasterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'task_name') String? taskName,
    @JsonKey(name: 'strick_value') String? strickValue,
    @JsonKey(name: 'description') String? description,
  });
}

/// @nodoc
class __$$StreakMasterImplCopyWithImpl<$Res>
    extends _$StreakMasterCopyWithImpl<$Res, _$StreakMasterImpl>
    implements _$$StreakMasterImplCopyWith<$Res> {
  __$$StreakMasterImplCopyWithImpl(
    _$StreakMasterImpl _value,
    $Res Function(_$StreakMasterImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StreakMaster
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = freezed,
    Object? taskName = freezed,
    Object? strickValue = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _$StreakMasterImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
        taskName: freezed == taskName
            ? _value.taskName
            : taskName // ignore: cast_nullable_to_non_nullable
                  as String?,
        strickValue: freezed == strickValue
            ? _value.strickValue
            : strickValue // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StreakMasterImpl implements _StreakMaster {
  const _$StreakMasterImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'type') this.type,
    @JsonKey(name: 'task_name') this.taskName,
    @JsonKey(name: 'strick_value') this.strickValue,
    @JsonKey(name: 'description') this.description,
  });

  factory _$StreakMasterImpl.fromJson(Map<String, dynamic> json) =>
      _$$StreakMasterImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'type')
  final String? type;
  @override
  @JsonKey(name: 'task_name')
  final String? taskName;
  @override
  @JsonKey(name: 'strick_value')
  final String? strickValue;
  @override
  @JsonKey(name: 'description')
  final String? description;

  @override
  String toString() {
    return 'StreakMaster(id: $id, type: $type, taskName: $taskName, strickValue: $strickValue, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StreakMasterImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.taskName, taskName) ||
                other.taskName == taskName) &&
            (identical(other.strickValue, strickValue) ||
                other.strickValue == strickValue) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, type, taskName, strickValue, description);

  /// Create a copy of StreakMaster
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StreakMasterImplCopyWith<_$StreakMasterImpl> get copyWith =>
      __$$StreakMasterImplCopyWithImpl<_$StreakMasterImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StreakMasterImplToJson(this);
  }
}

abstract class _StreakMaster implements StreakMaster {
  const factory _StreakMaster({
    @JsonKey(name: 'id') final String? id,
    @JsonKey(name: 'type') final String? type,
    @JsonKey(name: 'task_name') final String? taskName,
    @JsonKey(name: 'strick_value') final String? strickValue,
    @JsonKey(name: 'description') final String? description,
  }) = _$StreakMasterImpl;

  factory _StreakMaster.fromJson(Map<String, dynamic> json) =
      _$StreakMasterImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  @JsonKey(name: 'type')
  String? get type;
  @override
  @JsonKey(name: 'task_name')
  String? get taskName;
  @override
  @JsonKey(name: 'strick_value')
  String? get strickValue;
  @override
  @JsonKey(name: 'description')
  String? get description;

  /// Create a copy of StreakMaster
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StreakMasterImplCopyWith<_$StreakMasterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_awards_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CoinTaskResponse _$CoinTaskResponseFromJson(Map<String, dynamic> json) {
  return _CoinTaskResponse.fromJson(json);
}

/// @nodoc
mixin _$CoinTaskResponse {
  bool get status => throw _privateConstructorUsedError;
  List<CoinTaskDto> get data => throw _privateConstructorUsedError;

  /// Serializes this CoinTaskResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinTaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinTaskResponseCopyWith<CoinTaskResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinTaskResponseCopyWith<$Res> {
  factory $CoinTaskResponseCopyWith(
    CoinTaskResponse value,
    $Res Function(CoinTaskResponse) then,
  ) = _$CoinTaskResponseCopyWithImpl<$Res, CoinTaskResponse>;
  @useResult
  $Res call({bool status, List<CoinTaskDto> data});
}

/// @nodoc
class _$CoinTaskResponseCopyWithImpl<$Res, $Val extends CoinTaskResponse>
    implements $CoinTaskResponseCopyWith<$Res> {
  _$CoinTaskResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinTaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? status = null, Object? data = null}) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<CoinTaskDto>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinTaskResponseImplCopyWith<$Res>
    implements $CoinTaskResponseCopyWith<$Res> {
  factory _$$CoinTaskResponseImplCopyWith(
    _$CoinTaskResponseImpl value,
    $Res Function(_$CoinTaskResponseImpl) then,
  ) = __$$CoinTaskResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, List<CoinTaskDto> data});
}

/// @nodoc
class __$$CoinTaskResponseImplCopyWithImpl<$Res>
    extends _$CoinTaskResponseCopyWithImpl<$Res, _$CoinTaskResponseImpl>
    implements _$$CoinTaskResponseImplCopyWith<$Res> {
  __$$CoinTaskResponseImplCopyWithImpl(
    _$CoinTaskResponseImpl _value,
    $Res Function(_$CoinTaskResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinTaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? status = null, Object? data = null}) {
    return _then(
      _$CoinTaskResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<CoinTaskDto>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinTaskResponseImpl implements _CoinTaskResponse {
  const _$CoinTaskResponseImpl({
    this.status = false,
    final List<CoinTaskDto> data = const [],
  }) : _data = data;

  factory _$CoinTaskResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinTaskResponseImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  final List<CoinTaskDto> _data;
  @override
  @JsonKey()
  List<CoinTaskDto> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CoinTaskResponse(status: $status, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinTaskResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of CoinTaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinTaskResponseImplCopyWith<_$CoinTaskResponseImpl> get copyWith =>
      __$$CoinTaskResponseImplCopyWithImpl<_$CoinTaskResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinTaskResponseImplToJson(this);
  }
}

abstract class _CoinTaskResponse implements CoinTaskResponse {
  const factory _CoinTaskResponse({
    final bool status,
    final List<CoinTaskDto> data,
  }) = _$CoinTaskResponseImpl;

  factory _CoinTaskResponse.fromJson(Map<String, dynamic> json) =
      _$CoinTaskResponseImpl.fromJson;

  @override
  bool get status;
  @override
  List<CoinTaskDto> get data;

  /// Create a copy of CoinTaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinTaskResponseImplCopyWith<_$CoinTaskResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoinTaskDto _$CoinTaskDtoFromJson(Map<String, dynamic> json) {
  return _CoinTaskDto.fromJson(json);
}

/// @nodoc
mixin _$CoinTaskDto {
  String get task_name => throw _privateConstructorUsedError;
  String get coin_master_id => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get coin_value => throw _privateConstructorUsedError;

  /// Serializes this CoinTaskDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinTaskDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinTaskDtoCopyWith<CoinTaskDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinTaskDtoCopyWith<$Res> {
  factory $CoinTaskDtoCopyWith(
    CoinTaskDto value,
    $Res Function(CoinTaskDto) then,
  ) = _$CoinTaskDtoCopyWithImpl<$Res, CoinTaskDto>;
  @useResult
  $Res call({
    String task_name,
    String coin_master_id,
    String description,
    String coin_value,
  });
}

/// @nodoc
class _$CoinTaskDtoCopyWithImpl<$Res, $Val extends CoinTaskDto>
    implements $CoinTaskDtoCopyWith<$Res> {
  _$CoinTaskDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinTaskDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task_name = null,
    Object? coin_master_id = null,
    Object? description = null,
    Object? coin_value = null,
  }) {
    return _then(
      _value.copyWith(
            task_name: null == task_name
                ? _value.task_name
                : task_name // ignore: cast_nullable_to_non_nullable
                      as String,
            coin_master_id: null == coin_master_id
                ? _value.coin_master_id
                : coin_master_id // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            coin_value: null == coin_value
                ? _value.coin_value
                : coin_value // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinTaskDtoImplCopyWith<$Res>
    implements $CoinTaskDtoCopyWith<$Res> {
  factory _$$CoinTaskDtoImplCopyWith(
    _$CoinTaskDtoImpl value,
    $Res Function(_$CoinTaskDtoImpl) then,
  ) = __$$CoinTaskDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String task_name,
    String coin_master_id,
    String description,
    String coin_value,
  });
}

/// @nodoc
class __$$CoinTaskDtoImplCopyWithImpl<$Res>
    extends _$CoinTaskDtoCopyWithImpl<$Res, _$CoinTaskDtoImpl>
    implements _$$CoinTaskDtoImplCopyWith<$Res> {
  __$$CoinTaskDtoImplCopyWithImpl(
    _$CoinTaskDtoImpl _value,
    $Res Function(_$CoinTaskDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinTaskDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task_name = null,
    Object? coin_master_id = null,
    Object? description = null,
    Object? coin_value = null,
  }) {
    return _then(
      _$CoinTaskDtoImpl(
        task_name: null == task_name
            ? _value.task_name
            : task_name // ignore: cast_nullable_to_non_nullable
                  as String,
        coin_master_id: null == coin_master_id
            ? _value.coin_master_id
            : coin_master_id // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        coin_value: null == coin_value
            ? _value.coin_value
            : coin_value // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinTaskDtoImpl implements _CoinTaskDto {
  const _$CoinTaskDtoImpl({
    this.task_name = '',
    this.coin_master_id = '',
    this.description = '',
    this.coin_value = '',
  });

  factory _$CoinTaskDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinTaskDtoImplFromJson(json);

  @override
  @JsonKey()
  final String task_name;
  @override
  @JsonKey()
  final String coin_master_id;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String coin_value;

  @override
  String toString() {
    return 'CoinTaskDto(task_name: $task_name, coin_master_id: $coin_master_id, description: $description, coin_value: $coin_value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinTaskDtoImpl &&
            (identical(other.task_name, task_name) ||
                other.task_name == task_name) &&
            (identical(other.coin_master_id, coin_master_id) ||
                other.coin_master_id == coin_master_id) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.coin_value, coin_value) ||
                other.coin_value == coin_value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    task_name,
    coin_master_id,
    description,
    coin_value,
  );

  /// Create a copy of CoinTaskDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinTaskDtoImplCopyWith<_$CoinTaskDtoImpl> get copyWith =>
      __$$CoinTaskDtoImplCopyWithImpl<_$CoinTaskDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinTaskDtoImplToJson(this);
  }
}

abstract class _CoinTaskDto implements CoinTaskDto {
  const factory _CoinTaskDto({
    final String task_name,
    final String coin_master_id,
    final String description,
    final String coin_value,
  }) = _$CoinTaskDtoImpl;

  factory _CoinTaskDto.fromJson(Map<String, dynamic> json) =
      _$CoinTaskDtoImpl.fromJson;

  @override
  String get task_name;
  @override
  String get coin_master_id;
  @override
  String get description;
  @override
  String get coin_value;

  /// Create a copy of CoinTaskDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinTaskDtoImplCopyWith<_$CoinTaskDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoinTaskModel _$CoinTaskModelFromJson(Map<String, dynamic> json) {
  return _CoinTaskModel.fromJson(json);
}

/// @nodoc
mixin _$CoinTaskModel {
  String get title => throw _privateConstructorUsedError;
  String get coins => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  /// Serializes this CoinTaskModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinTaskModelCopyWith<CoinTaskModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinTaskModelCopyWith<$Res> {
  factory $CoinTaskModelCopyWith(
    CoinTaskModel value,
    $Res Function(CoinTaskModel) then,
  ) = _$CoinTaskModelCopyWithImpl<$Res, CoinTaskModel>;
  @useResult
  $Res call({String title, String coins, String description});
}

/// @nodoc
class _$CoinTaskModelCopyWithImpl<$Res, $Val extends CoinTaskModel>
    implements $CoinTaskModelCopyWith<$Res> {
  _$CoinTaskModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? coins = null,
    Object? description = null,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            coins: null == coins
                ? _value.coins
                : coins // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinTaskModelImplCopyWith<$Res>
    implements $CoinTaskModelCopyWith<$Res> {
  factory _$$CoinTaskModelImplCopyWith(
    _$CoinTaskModelImpl value,
    $Res Function(_$CoinTaskModelImpl) then,
  ) = __$$CoinTaskModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String coins, String description});
}

/// @nodoc
class __$$CoinTaskModelImplCopyWithImpl<$Res>
    extends _$CoinTaskModelCopyWithImpl<$Res, _$CoinTaskModelImpl>
    implements _$$CoinTaskModelImplCopyWith<$Res> {
  __$$CoinTaskModelImplCopyWithImpl(
    _$CoinTaskModelImpl _value,
    $Res Function(_$CoinTaskModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? coins = null,
    Object? description = null,
  }) {
    return _then(
      _$CoinTaskModelImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        coins: null == coins
            ? _value.coins
            : coins // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinTaskModelImpl implements _CoinTaskModel {
  const _$CoinTaskModelImpl({
    this.title = '',
    this.coins = '',
    this.description = '',
  });

  factory _$CoinTaskModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinTaskModelImplFromJson(json);

  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String coins;
  @override
  @JsonKey()
  final String description;

  @override
  String toString() {
    return 'CoinTaskModel(title: $title, coins: $coins, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinTaskModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.coins, coins) || other.coins == coins) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, coins, description);

  /// Create a copy of CoinTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinTaskModelImplCopyWith<_$CoinTaskModelImpl> get copyWith =>
      __$$CoinTaskModelImplCopyWithImpl<_$CoinTaskModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinTaskModelImplToJson(this);
  }
}

abstract class _CoinTaskModel implements CoinTaskModel {
  const factory _CoinTaskModel({
    final String title,
    final String coins,
    final String description,
  }) = _$CoinTaskModelImpl;

  factory _CoinTaskModel.fromJson(Map<String, dynamic> json) =
      _$CoinTaskModelImpl.fromJson;

  @override
  String get title;
  @override
  String get coins;
  @override
  String get description;

  /// Create a copy of CoinTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinTaskModelImplCopyWith<_$CoinTaskModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoinAwardsDataResponse _$CoinAwardsDataResponseFromJson(
  Map<String, dynamic> json,
) {
  return _CoinAwardsDataResponse.fromJson(json);
}

/// @nodoc
mixin _$CoinAwardsDataResponse {
  @_StringConverter()
  String get code => throw _privateConstructorUsedError; // ← API sends int
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get user_total_coins => throw _privateConstructorUsedError;
  List<CoinAwardsData> get data => throw _privateConstructorUsedError;

  /// Serializes this CoinAwardsDataResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinAwardsDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinAwardsDataResponseCopyWith<CoinAwardsDataResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinAwardsDataResponseCopyWith<$Res> {
  factory $CoinAwardsDataResponseCopyWith(
    CoinAwardsDataResponse value,
    $Res Function(CoinAwardsDataResponse) then,
  ) = _$CoinAwardsDataResponseCopyWithImpl<$Res, CoinAwardsDataResponse>;
  @useResult
  $Res call({
    @_StringConverter() String code,
    String status,
    String message,
    String user_total_coins,
    List<CoinAwardsData> data,
  });
}

/// @nodoc
class _$CoinAwardsDataResponseCopyWithImpl<
  $Res,
  $Val extends CoinAwardsDataResponse
>
    implements $CoinAwardsDataResponseCopyWith<$Res> {
  _$CoinAwardsDataResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinAwardsDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? user_total_coins = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            user_total_coins: null == user_total_coins
                ? _value.user_total_coins
                : user_total_coins // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<CoinAwardsData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinAwardsDataResponseImplCopyWith<$Res>
    implements $CoinAwardsDataResponseCopyWith<$Res> {
  factory _$$CoinAwardsDataResponseImplCopyWith(
    _$CoinAwardsDataResponseImpl value,
    $Res Function(_$CoinAwardsDataResponseImpl) then,
  ) = __$$CoinAwardsDataResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String code,
    String status,
    String message,
    String user_total_coins,
    List<CoinAwardsData> data,
  });
}

/// @nodoc
class __$$CoinAwardsDataResponseImplCopyWithImpl<$Res>
    extends
        _$CoinAwardsDataResponseCopyWithImpl<$Res, _$CoinAwardsDataResponseImpl>
    implements _$$CoinAwardsDataResponseImplCopyWith<$Res> {
  __$$CoinAwardsDataResponseImplCopyWithImpl(
    _$CoinAwardsDataResponseImpl _value,
    $Res Function(_$CoinAwardsDataResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinAwardsDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? user_total_coins = null,
    Object? data = null,
  }) {
    return _then(
      _$CoinAwardsDataResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        user_total_coins: null == user_total_coins
            ? _value.user_total_coins
            : user_total_coins // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<CoinAwardsData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinAwardsDataResponseImpl implements _CoinAwardsDataResponse {
  const _$CoinAwardsDataResponseImpl({
    @_StringConverter() this.code = '',
    this.status = '',
    this.message = '',
    this.user_total_coins = '',
    final List<CoinAwardsData> data = const [],
  }) : _data = data;

  factory _$CoinAwardsDataResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinAwardsDataResponseImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String code;
  // ← API sends int
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String user_total_coins;
  final List<CoinAwardsData> _data;
  @override
  @JsonKey()
  List<CoinAwardsData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CoinAwardsDataResponse(code: $code, status: $status, message: $message, user_total_coins: $user_total_coins, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinAwardsDataResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.user_total_coins, user_total_coins) ||
                other.user_total_coins == user_total_coins) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    user_total_coins,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of CoinAwardsDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinAwardsDataResponseImplCopyWith<_$CoinAwardsDataResponseImpl>
  get copyWith =>
      __$$CoinAwardsDataResponseImplCopyWithImpl<_$CoinAwardsDataResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinAwardsDataResponseImplToJson(this);
  }
}

abstract class _CoinAwardsDataResponse implements CoinAwardsDataResponse {
  const factory _CoinAwardsDataResponse({
    @_StringConverter() final String code,
    final String status,
    final String message,
    final String user_total_coins,
    final List<CoinAwardsData> data,
  }) = _$CoinAwardsDataResponseImpl;

  factory _CoinAwardsDataResponse.fromJson(Map<String, dynamic> json) =
      _$CoinAwardsDataResponseImpl.fromJson;

  @override
  @_StringConverter()
  String get code; // ← API sends int
  @override
  String get status;
  @override
  String get message;
  @override
  String get user_total_coins;
  @override
  List<CoinAwardsData> get data;

  /// Create a copy of CoinAwardsDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinAwardsDataResponseImplCopyWith<_$CoinAwardsDataResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CoinAwardsData _$CoinAwardsDataFromJson(Map<String, dynamic> json) {
  return _CoinAwardsData.fromJson(json);
}

/// @nodoc
mixin _$CoinAwardsData {
  String get award_id => throw _privateConstructorUsedError;
  String get award_name => throw _privateConstructorUsedError;
  String get coin_status => throw _privateConstructorUsedError;
  String get award_coins => throw _privateConstructorUsedError;
  String get award_description => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String get redeemed => throw _privateConstructorUsedError;
  String get remaining => throw _privateConstructorUsedError;

  /// Serializes this CoinAwardsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinAwardsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinAwardsDataCopyWith<CoinAwardsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinAwardsDataCopyWith<$Res> {
  factory $CoinAwardsDataCopyWith(
    CoinAwardsData value,
    $Res Function(CoinAwardsData) then,
  ) = _$CoinAwardsDataCopyWithImpl<$Res, CoinAwardsData>;
  @useResult
  $Res call({
    String award_id,
    String award_name,
    String coin_status,
    String award_coins,
    String award_description,
    String created_at,
    String redeemed,
    String remaining,
  });
}

/// @nodoc
class _$CoinAwardsDataCopyWithImpl<$Res, $Val extends CoinAwardsData>
    implements $CoinAwardsDataCopyWith<$Res> {
  _$CoinAwardsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinAwardsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? award_id = null,
    Object? award_name = null,
    Object? coin_status = null,
    Object? award_coins = null,
    Object? award_description = null,
    Object? created_at = null,
    Object? redeemed = null,
    Object? remaining = null,
  }) {
    return _then(
      _value.copyWith(
            award_id: null == award_id
                ? _value.award_id
                : award_id // ignore: cast_nullable_to_non_nullable
                      as String,
            award_name: null == award_name
                ? _value.award_name
                : award_name // ignore: cast_nullable_to_non_nullable
                      as String,
            coin_status: null == coin_status
                ? _value.coin_status
                : coin_status // ignore: cast_nullable_to_non_nullable
                      as String,
            award_coins: null == award_coins
                ? _value.award_coins
                : award_coins // ignore: cast_nullable_to_non_nullable
                      as String,
            award_description: null == award_description
                ? _value.award_description
                : award_description // ignore: cast_nullable_to_non_nullable
                      as String,
            created_at: null == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String,
            redeemed: null == redeemed
                ? _value.redeemed
                : redeemed // ignore: cast_nullable_to_non_nullable
                      as String,
            remaining: null == remaining
                ? _value.remaining
                : remaining // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinAwardsDataImplCopyWith<$Res>
    implements $CoinAwardsDataCopyWith<$Res> {
  factory _$$CoinAwardsDataImplCopyWith(
    _$CoinAwardsDataImpl value,
    $Res Function(_$CoinAwardsDataImpl) then,
  ) = __$$CoinAwardsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String award_id,
    String award_name,
    String coin_status,
    String award_coins,
    String award_description,
    String created_at,
    String redeemed,
    String remaining,
  });
}

/// @nodoc
class __$$CoinAwardsDataImplCopyWithImpl<$Res>
    extends _$CoinAwardsDataCopyWithImpl<$Res, _$CoinAwardsDataImpl>
    implements _$$CoinAwardsDataImplCopyWith<$Res> {
  __$$CoinAwardsDataImplCopyWithImpl(
    _$CoinAwardsDataImpl _value,
    $Res Function(_$CoinAwardsDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinAwardsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? award_id = null,
    Object? award_name = null,
    Object? coin_status = null,
    Object? award_coins = null,
    Object? award_description = null,
    Object? created_at = null,
    Object? redeemed = null,
    Object? remaining = null,
  }) {
    return _then(
      _$CoinAwardsDataImpl(
        award_id: null == award_id
            ? _value.award_id
            : award_id // ignore: cast_nullable_to_non_nullable
                  as String,
        award_name: null == award_name
            ? _value.award_name
            : award_name // ignore: cast_nullable_to_non_nullable
                  as String,
        coin_status: null == coin_status
            ? _value.coin_status
            : coin_status // ignore: cast_nullable_to_non_nullable
                  as String,
        award_coins: null == award_coins
            ? _value.award_coins
            : award_coins // ignore: cast_nullable_to_non_nullable
                  as String,
        award_description: null == award_description
            ? _value.award_description
            : award_description // ignore: cast_nullable_to_non_nullable
                  as String,
        created_at: null == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String,
        redeemed: null == redeemed
            ? _value.redeemed
            : redeemed // ignore: cast_nullable_to_non_nullable
                  as String,
        remaining: null == remaining
            ? _value.remaining
            : remaining // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinAwardsDataImpl implements _CoinAwardsData {
  const _$CoinAwardsDataImpl({
    this.award_id = '',
    this.award_name = '',
    this.coin_status = '',
    this.award_coins = '',
    this.award_description = '',
    this.created_at = '',
    this.redeemed = '',
    this.remaining = '',
  });

  factory _$CoinAwardsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinAwardsDataImplFromJson(json);

  @override
  @JsonKey()
  final String award_id;
  @override
  @JsonKey()
  final String award_name;
  @override
  @JsonKey()
  final String coin_status;
  @override
  @JsonKey()
  final String award_coins;
  @override
  @JsonKey()
  final String award_description;
  @override
  @JsonKey()
  final String created_at;
  @override
  @JsonKey()
  final String redeemed;
  @override
  @JsonKey()
  final String remaining;

  @override
  String toString() {
    return 'CoinAwardsData(award_id: $award_id, award_name: $award_name, coin_status: $coin_status, award_coins: $award_coins, award_description: $award_description, created_at: $created_at, redeemed: $redeemed, remaining: $remaining)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinAwardsDataImpl &&
            (identical(other.award_id, award_id) ||
                other.award_id == award_id) &&
            (identical(other.award_name, award_name) ||
                other.award_name == award_name) &&
            (identical(other.coin_status, coin_status) ||
                other.coin_status == coin_status) &&
            (identical(other.award_coins, award_coins) ||
                other.award_coins == award_coins) &&
            (identical(other.award_description, award_description) ||
                other.award_description == award_description) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.redeemed, redeemed) ||
                other.redeemed == redeemed) &&
            (identical(other.remaining, remaining) ||
                other.remaining == remaining));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    award_id,
    award_name,
    coin_status,
    award_coins,
    award_description,
    created_at,
    redeemed,
    remaining,
  );

  /// Create a copy of CoinAwardsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinAwardsDataImplCopyWith<_$CoinAwardsDataImpl> get copyWith =>
      __$$CoinAwardsDataImplCopyWithImpl<_$CoinAwardsDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinAwardsDataImplToJson(this);
  }
}

abstract class _CoinAwardsData implements CoinAwardsData {
  const factory _CoinAwardsData({
    final String award_id,
    final String award_name,
    final String coin_status,
    final String award_coins,
    final String award_description,
    final String created_at,
    final String redeemed,
    final String remaining,
  }) = _$CoinAwardsDataImpl;

  factory _CoinAwardsData.fromJson(Map<String, dynamic> json) =
      _$CoinAwardsDataImpl.fromJson;

  @override
  String get award_id;
  @override
  String get award_name;
  @override
  String get coin_status;
  @override
  String get award_coins;
  @override
  String get award_description;
  @override
  String get created_at;
  @override
  String get redeemed;
  @override
  String get remaining;

  /// Create a copy of CoinAwardsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinAwardsDataImplCopyWith<_$CoinAwardsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoinDetailsResponse _$CoinDetailsResponseFromJson(Map<String, dynamic> json) {
  return _CoinDetailsResponse.fromJson(json);
}

/// @nodoc
mixin _$CoinDetailsResponse {
  @_StringConverter()
  String get code => throw _privateConstructorUsedError; // ← API sends int
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get total_coins => throw _privateConstructorUsedError;
  List<CoinsData> get data => throw _privateConstructorUsedError;

  /// Serializes this CoinDetailsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinDetailsResponseCopyWith<CoinDetailsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinDetailsResponseCopyWith<$Res> {
  factory $CoinDetailsResponseCopyWith(
    CoinDetailsResponse value,
    $Res Function(CoinDetailsResponse) then,
  ) = _$CoinDetailsResponseCopyWithImpl<$Res, CoinDetailsResponse>;
  @useResult
  $Res call({
    @_StringConverter() String code,
    String status,
    String message,
    String total_coins,
    List<CoinsData> data,
  });
}

/// @nodoc
class _$CoinDetailsResponseCopyWithImpl<$Res, $Val extends CoinDetailsResponse>
    implements $CoinDetailsResponseCopyWith<$Res> {
  _$CoinDetailsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? total_coins = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            total_coins: null == total_coins
                ? _value.total_coins
                : total_coins // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<CoinsData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinDetailsResponseImplCopyWith<$Res>
    implements $CoinDetailsResponseCopyWith<$Res> {
  factory _$$CoinDetailsResponseImplCopyWith(
    _$CoinDetailsResponseImpl value,
    $Res Function(_$CoinDetailsResponseImpl) then,
  ) = __$$CoinDetailsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String code,
    String status,
    String message,
    String total_coins,
    List<CoinsData> data,
  });
}

/// @nodoc
class __$$CoinDetailsResponseImplCopyWithImpl<$Res>
    extends _$CoinDetailsResponseCopyWithImpl<$Res, _$CoinDetailsResponseImpl>
    implements _$$CoinDetailsResponseImplCopyWith<$Res> {
  __$$CoinDetailsResponseImplCopyWithImpl(
    _$CoinDetailsResponseImpl _value,
    $Res Function(_$CoinDetailsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? total_coins = null,
    Object? data = null,
  }) {
    return _then(
      _$CoinDetailsResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        total_coins: null == total_coins
            ? _value.total_coins
            : total_coins // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<CoinsData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinDetailsResponseImpl implements _CoinDetailsResponse {
  const _$CoinDetailsResponseImpl({
    @_StringConverter() this.code = '',
    this.status = '',
    this.message = '',
    this.total_coins = '',
    final List<CoinsData> data = const [],
  }) : _data = data;

  factory _$CoinDetailsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinDetailsResponseImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String code;
  // ← API sends int
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String total_coins;
  final List<CoinsData> _data;
  @override
  @JsonKey()
  List<CoinsData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CoinDetailsResponse(code: $code, status: $status, message: $message, total_coins: $total_coins, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinDetailsResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.total_coins, total_coins) ||
                other.total_coins == total_coins) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    total_coins,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of CoinDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinDetailsResponseImplCopyWith<_$CoinDetailsResponseImpl> get copyWith =>
      __$$CoinDetailsResponseImplCopyWithImpl<_$CoinDetailsResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinDetailsResponseImplToJson(this);
  }
}

abstract class _CoinDetailsResponse implements CoinDetailsResponse {
  const factory _CoinDetailsResponse({
    @_StringConverter() final String code,
    final String status,
    final String message,
    final String total_coins,
    final List<CoinsData> data,
  }) = _$CoinDetailsResponseImpl;

  factory _CoinDetailsResponse.fromJson(Map<String, dynamic> json) =
      _$CoinDetailsResponseImpl.fromJson;

  @override
  @_StringConverter()
  String get code; // ← API sends int
  @override
  String get status;
  @override
  String get message;
  @override
  String get total_coins;
  @override
  List<CoinsData> get data;

  /// Create a copy of CoinDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinDetailsResponseImplCopyWith<_$CoinDetailsResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoinsData _$CoinsDataFromJson(Map<String, dynamic> json) {
  return _CoinsData.fromJson(json);
}

/// @nodoc
mixin _$CoinsData {
  String get task => throw _privateConstructorUsedError;
  String get user_coins => throw _privateConstructorUsedError;
  @_StringConverter()
  String get coin_value => throw _privateConstructorUsedError; // ← may be int
  String get description => throw _privateConstructorUsedError;

  /// Serializes this CoinsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoinsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoinsDataCopyWith<CoinsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoinsDataCopyWith<$Res> {
  factory $CoinsDataCopyWith(CoinsData value, $Res Function(CoinsData) then) =
      _$CoinsDataCopyWithImpl<$Res, CoinsData>;
  @useResult
  $Res call({
    String task,
    String user_coins,
    @_StringConverter() String coin_value,
    String description,
  });
}

/// @nodoc
class _$CoinsDataCopyWithImpl<$Res, $Val extends CoinsData>
    implements $CoinsDataCopyWith<$Res> {
  _$CoinsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoinsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
    Object? user_coins = null,
    Object? coin_value = null,
    Object? description = null,
  }) {
    return _then(
      _value.copyWith(
            task: null == task
                ? _value.task
                : task // ignore: cast_nullable_to_non_nullable
                      as String,
            user_coins: null == user_coins
                ? _value.user_coins
                : user_coins // ignore: cast_nullable_to_non_nullable
                      as String,
            coin_value: null == coin_value
                ? _value.coin_value
                : coin_value // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoinsDataImplCopyWith<$Res>
    implements $CoinsDataCopyWith<$Res> {
  factory _$$CoinsDataImplCopyWith(
    _$CoinsDataImpl value,
    $Res Function(_$CoinsDataImpl) then,
  ) = __$$CoinsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String task,
    String user_coins,
    @_StringConverter() String coin_value,
    String description,
  });
}

/// @nodoc
class __$$CoinsDataImplCopyWithImpl<$Res>
    extends _$CoinsDataCopyWithImpl<$Res, _$CoinsDataImpl>
    implements _$$CoinsDataImplCopyWith<$Res> {
  __$$CoinsDataImplCopyWithImpl(
    _$CoinsDataImpl _value,
    $Res Function(_$CoinsDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoinsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
    Object? user_coins = null,
    Object? coin_value = null,
    Object? description = null,
  }) {
    return _then(
      _$CoinsDataImpl(
        task: null == task
            ? _value.task
            : task // ignore: cast_nullable_to_non_nullable
                  as String,
        user_coins: null == user_coins
            ? _value.user_coins
            : user_coins // ignore: cast_nullable_to_non_nullable
                  as String,
        coin_value: null == coin_value
            ? _value.coin_value
            : coin_value // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoinsDataImpl implements _CoinsData {
  const _$CoinsDataImpl({
    this.task = '',
    this.user_coins = '',
    @_StringConverter() this.coin_value = '',
    this.description = '',
  });

  factory _$CoinsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoinsDataImplFromJson(json);

  @override
  @JsonKey()
  final String task;
  @override
  @JsonKey()
  final String user_coins;
  @override
  @JsonKey()
  @_StringConverter()
  final String coin_value;
  // ← may be int
  @override
  @JsonKey()
  final String description;

  @override
  String toString() {
    return 'CoinsData(task: $task, user_coins: $user_coins, coin_value: $coin_value, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoinsDataImpl &&
            (identical(other.task, task) || other.task == task) &&
            (identical(other.user_coins, user_coins) ||
                other.user_coins == user_coins) &&
            (identical(other.coin_value, coin_value) ||
                other.coin_value == coin_value) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, task, user_coins, coin_value, description);

  /// Create a copy of CoinsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoinsDataImplCopyWith<_$CoinsDataImpl> get copyWith =>
      __$$CoinsDataImplCopyWithImpl<_$CoinsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CoinsDataImplToJson(this);
  }
}

abstract class _CoinsData implements CoinsData {
  const factory _CoinsData({
    final String task,
    final String user_coins,
    @_StringConverter() final String coin_value,
    final String description,
  }) = _$CoinsDataImpl;

  factory _CoinsData.fromJson(Map<String, dynamic> json) =
      _$CoinsDataImpl.fromJson;

  @override
  String get task;
  @override
  String get user_coins;
  @override
  @_StringConverter()
  String get coin_value; // ← may be int
  @override
  String get description;

  /// Create a copy of CoinsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoinsDataImplCopyWith<_$CoinsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RedeemHistoryResponse _$RedeemHistoryResponseFromJson(
  Map<String, dynamic> json,
) {
  return _RedeemHistoryResponse.fromJson(json);
}

/// @nodoc
mixin _$RedeemHistoryResponse {
  @_StringConverter()
  String get code => throw _privateConstructorUsedError; // ← API sends int
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get coin_balance => throw _privateConstructorUsedError;
  List<RedeemHistoryData> get data => throw _privateConstructorUsedError;

  /// Serializes this RedeemHistoryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RedeemHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RedeemHistoryResponseCopyWith<RedeemHistoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RedeemHistoryResponseCopyWith<$Res> {
  factory $RedeemHistoryResponseCopyWith(
    RedeemHistoryResponse value,
    $Res Function(RedeemHistoryResponse) then,
  ) = _$RedeemHistoryResponseCopyWithImpl<$Res, RedeemHistoryResponse>;
  @useResult
  $Res call({
    @_StringConverter() String code,
    String status,
    String message,
    String coin_balance,
    List<RedeemHistoryData> data,
  });
}

/// @nodoc
class _$RedeemHistoryResponseCopyWithImpl<
  $Res,
  $Val extends RedeemHistoryResponse
>
    implements $RedeemHistoryResponseCopyWith<$Res> {
  _$RedeemHistoryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RedeemHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? coin_balance = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            coin_balance: null == coin_balance
                ? _value.coin_balance
                : coin_balance // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<RedeemHistoryData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RedeemHistoryResponseImplCopyWith<$Res>
    implements $RedeemHistoryResponseCopyWith<$Res> {
  factory _$$RedeemHistoryResponseImplCopyWith(
    _$RedeemHistoryResponseImpl value,
    $Res Function(_$RedeemHistoryResponseImpl) then,
  ) = __$$RedeemHistoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String code,
    String status,
    String message,
    String coin_balance,
    List<RedeemHistoryData> data,
  });
}

/// @nodoc
class __$$RedeemHistoryResponseImplCopyWithImpl<$Res>
    extends
        _$RedeemHistoryResponseCopyWithImpl<$Res, _$RedeemHistoryResponseImpl>
    implements _$$RedeemHistoryResponseImplCopyWith<$Res> {
  __$$RedeemHistoryResponseImplCopyWithImpl(
    _$RedeemHistoryResponseImpl _value,
    $Res Function(_$RedeemHistoryResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RedeemHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? coin_balance = null,
    Object? data = null,
  }) {
    return _then(
      _$RedeemHistoryResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        coin_balance: null == coin_balance
            ? _value.coin_balance
            : coin_balance // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<RedeemHistoryData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RedeemHistoryResponseImpl implements _RedeemHistoryResponse {
  const _$RedeemHistoryResponseImpl({
    @_StringConverter() this.code = '',
    this.status = '',
    this.message = '',
    this.coin_balance = '',
    final List<RedeemHistoryData> data = const [],
  }) : _data = data;

  factory _$RedeemHistoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RedeemHistoryResponseImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String code;
  // ← API sends int
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String coin_balance;
  final List<RedeemHistoryData> _data;
  @override
  @JsonKey()
  List<RedeemHistoryData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'RedeemHistoryResponse(code: $code, status: $status, message: $message, coin_balance: $coin_balance, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RedeemHistoryResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.coin_balance, coin_balance) ||
                other.coin_balance == coin_balance) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    coin_balance,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of RedeemHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RedeemHistoryResponseImplCopyWith<_$RedeemHistoryResponseImpl>
  get copyWith =>
      __$$RedeemHistoryResponseImplCopyWithImpl<_$RedeemHistoryResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RedeemHistoryResponseImplToJson(this);
  }
}

abstract class _RedeemHistoryResponse implements RedeemHistoryResponse {
  const factory _RedeemHistoryResponse({
    @_StringConverter() final String code,
    final String status,
    final String message,
    final String coin_balance,
    final List<RedeemHistoryData> data,
  }) = _$RedeemHistoryResponseImpl;

  factory _RedeemHistoryResponse.fromJson(Map<String, dynamic> json) =
      _$RedeemHistoryResponseImpl.fromJson;

  @override
  @_StringConverter()
  String get code; // ← API sends int
  @override
  String get status;
  @override
  String get message;
  @override
  String get coin_balance;
  @override
  List<RedeemHistoryData> get data;

  /// Create a copy of RedeemHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RedeemHistoryResponseImplCopyWith<_$RedeemHistoryResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

RedeemHistoryData _$RedeemHistoryDataFromJson(Map<String, dynamic> json) {
  return _RedeemHistoryData.fromJson(json);
}

/// @nodoc
mixin _$RedeemHistoryData {
  String get redeem_id => throw _privateConstructorUsedError;
  String get award_id => throw _privateConstructorUsedError;
  String get award_name => throw _privateConstructorUsedError;
  String get award_description => throw _privateConstructorUsedError;
  String get redeem_coins => throw _privateConstructorUsedError;
  String get redeem_date => throw _privateConstructorUsedError;

  /// Serializes this RedeemHistoryData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RedeemHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RedeemHistoryDataCopyWith<RedeemHistoryData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RedeemHistoryDataCopyWith<$Res> {
  factory $RedeemHistoryDataCopyWith(
    RedeemHistoryData value,
    $Res Function(RedeemHistoryData) then,
  ) = _$RedeemHistoryDataCopyWithImpl<$Res, RedeemHistoryData>;
  @useResult
  $Res call({
    String redeem_id,
    String award_id,
    String award_name,
    String award_description,
    String redeem_coins,
    String redeem_date,
  });
}

/// @nodoc
class _$RedeemHistoryDataCopyWithImpl<$Res, $Val extends RedeemHistoryData>
    implements $RedeemHistoryDataCopyWith<$Res> {
  _$RedeemHistoryDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RedeemHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? redeem_id = null,
    Object? award_id = null,
    Object? award_name = null,
    Object? award_description = null,
    Object? redeem_coins = null,
    Object? redeem_date = null,
  }) {
    return _then(
      _value.copyWith(
            redeem_id: null == redeem_id
                ? _value.redeem_id
                : redeem_id // ignore: cast_nullable_to_non_nullable
                      as String,
            award_id: null == award_id
                ? _value.award_id
                : award_id // ignore: cast_nullable_to_non_nullable
                      as String,
            award_name: null == award_name
                ? _value.award_name
                : award_name // ignore: cast_nullable_to_non_nullable
                      as String,
            award_description: null == award_description
                ? _value.award_description
                : award_description // ignore: cast_nullable_to_non_nullable
                      as String,
            redeem_coins: null == redeem_coins
                ? _value.redeem_coins
                : redeem_coins // ignore: cast_nullable_to_non_nullable
                      as String,
            redeem_date: null == redeem_date
                ? _value.redeem_date
                : redeem_date // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RedeemHistoryDataImplCopyWith<$Res>
    implements $RedeemHistoryDataCopyWith<$Res> {
  factory _$$RedeemHistoryDataImplCopyWith(
    _$RedeemHistoryDataImpl value,
    $Res Function(_$RedeemHistoryDataImpl) then,
  ) = __$$RedeemHistoryDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String redeem_id,
    String award_id,
    String award_name,
    String award_description,
    String redeem_coins,
    String redeem_date,
  });
}

/// @nodoc
class __$$RedeemHistoryDataImplCopyWithImpl<$Res>
    extends _$RedeemHistoryDataCopyWithImpl<$Res, _$RedeemHistoryDataImpl>
    implements _$$RedeemHistoryDataImplCopyWith<$Res> {
  __$$RedeemHistoryDataImplCopyWithImpl(
    _$RedeemHistoryDataImpl _value,
    $Res Function(_$RedeemHistoryDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RedeemHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? redeem_id = null,
    Object? award_id = null,
    Object? award_name = null,
    Object? award_description = null,
    Object? redeem_coins = null,
    Object? redeem_date = null,
  }) {
    return _then(
      _$RedeemHistoryDataImpl(
        redeem_id: null == redeem_id
            ? _value.redeem_id
            : redeem_id // ignore: cast_nullable_to_non_nullable
                  as String,
        award_id: null == award_id
            ? _value.award_id
            : award_id // ignore: cast_nullable_to_non_nullable
                  as String,
        award_name: null == award_name
            ? _value.award_name
            : award_name // ignore: cast_nullable_to_non_nullable
                  as String,
        award_description: null == award_description
            ? _value.award_description
            : award_description // ignore: cast_nullable_to_non_nullable
                  as String,
        redeem_coins: null == redeem_coins
            ? _value.redeem_coins
            : redeem_coins // ignore: cast_nullable_to_non_nullable
                  as String,
        redeem_date: null == redeem_date
            ? _value.redeem_date
            : redeem_date // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RedeemHistoryDataImpl implements _RedeemHistoryData {
  const _$RedeemHistoryDataImpl({
    this.redeem_id = '',
    this.award_id = '',
    this.award_name = '',
    this.award_description = '',
    this.redeem_coins = '',
    this.redeem_date = '',
  });

  factory _$RedeemHistoryDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$RedeemHistoryDataImplFromJson(json);

  @override
  @JsonKey()
  final String redeem_id;
  @override
  @JsonKey()
  final String award_id;
  @override
  @JsonKey()
  final String award_name;
  @override
  @JsonKey()
  final String award_description;
  @override
  @JsonKey()
  final String redeem_coins;
  @override
  @JsonKey()
  final String redeem_date;

  @override
  String toString() {
    return 'RedeemHistoryData(redeem_id: $redeem_id, award_id: $award_id, award_name: $award_name, award_description: $award_description, redeem_coins: $redeem_coins, redeem_date: $redeem_date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RedeemHistoryDataImpl &&
            (identical(other.redeem_id, redeem_id) ||
                other.redeem_id == redeem_id) &&
            (identical(other.award_id, award_id) ||
                other.award_id == award_id) &&
            (identical(other.award_name, award_name) ||
                other.award_name == award_name) &&
            (identical(other.award_description, award_description) ||
                other.award_description == award_description) &&
            (identical(other.redeem_coins, redeem_coins) ||
                other.redeem_coins == redeem_coins) &&
            (identical(other.redeem_date, redeem_date) ||
                other.redeem_date == redeem_date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    redeem_id,
    award_id,
    award_name,
    award_description,
    redeem_coins,
    redeem_date,
  );

  /// Create a copy of RedeemHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RedeemHistoryDataImplCopyWith<_$RedeemHistoryDataImpl> get copyWith =>
      __$$RedeemHistoryDataImplCopyWithImpl<_$RedeemHistoryDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RedeemHistoryDataImplToJson(this);
  }
}

abstract class _RedeemHistoryData implements RedeemHistoryData {
  const factory _RedeemHistoryData({
    final String redeem_id,
    final String award_id,
    final String award_name,
    final String award_description,
    final String redeem_coins,
    final String redeem_date,
  }) = _$RedeemHistoryDataImpl;

  factory _RedeemHistoryData.fromJson(Map<String, dynamic> json) =
      _$RedeemHistoryDataImpl.fromJson;

  @override
  String get redeem_id;
  @override
  String get award_id;
  @override
  String get award_name;
  @override
  String get award_description;
  @override
  String get redeem_coins;
  @override
  String get redeem_date;

  /// Create a copy of RedeemHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RedeemHistoryDataImplCopyWith<_$RedeemHistoryDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

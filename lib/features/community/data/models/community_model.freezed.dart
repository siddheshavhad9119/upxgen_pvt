// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CommunityResponse _$CommunityResponseFromJson(Map<String, dynamic> json) {
  return _CommunityResponse.fromJson(json);
}

/// @nodoc
mixin _$CommunityResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message =>
      throw _privateConstructorUsedError; // join_community / cancel_community  → returns items under "community_data"
  // join_community_list                → returns items under "data"
  @JsonKey(name: 'community_data')
  List<CommunityData> get communityData => throw _privateConstructorUsedError;
  List<CommunityData> get data => throw _privateConstructorUsedError;

  /// Serializes this CommunityResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CommunityResponseCopyWith<CommunityResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityResponseCopyWith<$Res> {
  factory $CommunityResponseCopyWith(
    CommunityResponse value,
    $Res Function(CommunityResponse) then,
  ) = _$CommunityResponseCopyWithImpl<$Res, CommunityResponse>;
  @useResult
  $Res call({
    int code,
    String status,
    String message,
    @JsonKey(name: 'community_data') List<CommunityData> communityData,
    List<CommunityData> data,
  });
}

/// @nodoc
class _$CommunityResponseCopyWithImpl<$Res, $Val extends CommunityResponse>
    implements $CommunityResponseCopyWith<$Res> {
  _$CommunityResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? communityData = null,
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
            communityData: null == communityData
                ? _value.communityData
                : communityData // ignore: cast_nullable_to_non_nullable
                      as List<CommunityData>,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<CommunityData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CommunityResponseImplCopyWith<$Res>
    implements $CommunityResponseCopyWith<$Res> {
  factory _$$CommunityResponseImplCopyWith(
    _$CommunityResponseImpl value,
    $Res Function(_$CommunityResponseImpl) then,
  ) = __$$CommunityResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int code,
    String status,
    String message,
    @JsonKey(name: 'community_data') List<CommunityData> communityData,
    List<CommunityData> data,
  });
}

/// @nodoc
class __$$CommunityResponseImplCopyWithImpl<$Res>
    extends _$CommunityResponseCopyWithImpl<$Res, _$CommunityResponseImpl>
    implements _$$CommunityResponseImplCopyWith<$Res> {
  __$$CommunityResponseImplCopyWithImpl(
    _$CommunityResponseImpl _value,
    $Res Function(_$CommunityResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? communityData = null,
    Object? data = null,
  }) {
    return _then(
      _$CommunityResponseImpl(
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
        communityData: null == communityData
            ? _value._communityData
            : communityData // ignore: cast_nullable_to_non_nullable
                  as List<CommunityData>,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<CommunityData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityResponseImpl implements _CommunityResponse {
  const _$CommunityResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    @JsonKey(name: 'community_data')
    final List<CommunityData> communityData = const [],
    final List<CommunityData> data = const [],
  }) : _communityData = communityData,
       _data = data;

  factory _$CommunityResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityResponseImplFromJson(json);

  @override
  final int code;
  @override
  final String status;
  @override
  final String message;
  // join_community / cancel_community  → returns items under "community_data"
  // join_community_list                → returns items under "data"
  final List<CommunityData> _communityData;
  // join_community / cancel_community  → returns items under "community_data"
  // join_community_list                → returns items under "data"
  @override
  @JsonKey(name: 'community_data')
  List<CommunityData> get communityData {
    if (_communityData is EqualUnmodifiableListView) return _communityData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_communityData);
  }

  final List<CommunityData> _data;
  @override
  @JsonKey()
  List<CommunityData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CommunityResponse(code: $code, status: $status, message: $message, communityData: $communityData, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(
              other._communityData,
              _communityData,
            ) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    const DeepCollectionEquality().hash(_communityData),
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of CommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityResponseImplCopyWith<_$CommunityResponseImpl> get copyWith =>
      __$$CommunityResponseImplCopyWithImpl<_$CommunityResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityResponseImplToJson(this);
  }
}

abstract class _CommunityResponse implements CommunityResponse {
  const factory _CommunityResponse({
    required final int code,
    required final String status,
    required final String message,
    @JsonKey(name: 'community_data') final List<CommunityData> communityData,
    final List<CommunityData> data,
  }) = _$CommunityResponseImpl;

  factory _CommunityResponse.fromJson(Map<String, dynamic> json) =
      _$CommunityResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message; // join_community / cancel_community  → returns items under "community_data"
  // join_community_list                → returns items under "data"
  @override
  @JsonKey(name: 'community_data')
  List<CommunityData> get communityData;
  @override
  List<CommunityData> get data;

  /// Create a copy of CommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommunityResponseImplCopyWith<_$CommunityResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CommunityData _$CommunityDataFromJson(Map<String, dynamic> json) {
  return _CommunityData.fromJson(json);
}

/// @nodoc
mixin _$CommunityData {
  // list API → "id" | join/cancel API → "community_id" (ignored; falls back to '')
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id => throw _privateConstructorUsedError; // Only present in list response — safe default '' for join/cancel response
  @JsonKey(fromJson: _strFromJson)
  String get title => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get image => throw _privateConstructorUsedError; // ⚠️  Explicit name required — fixes field_rename:none projects where
  //     generated code would look for "joinCount" / "isCommunityJoin"
  //     instead of "join_count" / "is_community_join"
  @JsonKey(name: 'join_count', fromJson: _intFromJson)
  int get joinCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_community_join', fromJson: _intFromJson)
  int get isCommunityJoin => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active', fromJson: _strFromJson)
  String get isActive => throw _privateConstructorUsedError;

  /// Serializes this CommunityData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CommunityData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CommunityDataCopyWith<CommunityData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityDataCopyWith<$Res> {
  factory $CommunityDataCopyWith(
    CommunityData value,
    $Res Function(CommunityData) then,
  ) = _$CommunityDataCopyWithImpl<$Res, CommunityData>;
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(fromJson: _strFromJson) String title,
    @JsonKey(fromJson: _strFromJson) String description,
    @JsonKey(fromJson: _strFromJson) String image,
    @JsonKey(name: 'join_count', fromJson: _intFromJson) int joinCount,
    @JsonKey(name: 'is_community_join', fromJson: _intFromJson)
    int isCommunityJoin,
    @JsonKey(name: 'is_active', fromJson: _strFromJson) String isActive,
  });
}

/// @nodoc
class _$CommunityDataCopyWithImpl<$Res, $Val extends CommunityData>
    implements $CommunityDataCopyWith<$Res> {
  _$CommunityDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CommunityData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? image = null,
    Object? joinCount = null,
    Object? isCommunityJoin = null,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            joinCount: null == joinCount
                ? _value.joinCount
                : joinCount // ignore: cast_nullable_to_non_nullable
                      as int,
            isCommunityJoin: null == isCommunityJoin
                ? _value.isCommunityJoin
                : isCommunityJoin // ignore: cast_nullable_to_non_nullable
                      as int,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CommunityDataImplCopyWith<$Res>
    implements $CommunityDataCopyWith<$Res> {
  factory _$$CommunityDataImplCopyWith(
    _$CommunityDataImpl value,
    $Res Function(_$CommunityDataImpl) then,
  ) = __$$CommunityDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(fromJson: _strFromJson) String title,
    @JsonKey(fromJson: _strFromJson) String description,
    @JsonKey(fromJson: _strFromJson) String image,
    @JsonKey(name: 'join_count', fromJson: _intFromJson) int joinCount,
    @JsonKey(name: 'is_community_join', fromJson: _intFromJson)
    int isCommunityJoin,
    @JsonKey(name: 'is_active', fromJson: _strFromJson) String isActive,
  });
}

/// @nodoc
class __$$CommunityDataImplCopyWithImpl<$Res>
    extends _$CommunityDataCopyWithImpl<$Res, _$CommunityDataImpl>
    implements _$$CommunityDataImplCopyWith<$Res> {
  __$$CommunityDataImplCopyWithImpl(
    _$CommunityDataImpl _value,
    $Res Function(_$CommunityDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CommunityData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? image = null,
    Object? joinCount = null,
    Object? isCommunityJoin = null,
    Object? isActive = null,
  }) {
    return _then(
      _$CommunityDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        joinCount: null == joinCount
            ? _value.joinCount
            : joinCount // ignore: cast_nullable_to_non_nullable
                  as int,
        isCommunityJoin: null == isCommunityJoin
            ? _value.isCommunityJoin
            : isCommunityJoin // ignore: cast_nullable_to_non_nullable
                  as int,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityDataImpl implements _CommunityData {
  const _$CommunityDataImpl({
    @JsonKey(name: 'id', fromJson: _strFromJson) this.id = '',
    @JsonKey(fromJson: _strFromJson) this.title = '',
    @JsonKey(fromJson: _strFromJson) this.description = '',
    @JsonKey(fromJson: _strFromJson) this.image = '',
    @JsonKey(name: 'join_count', fromJson: _intFromJson) this.joinCount = 0,
    @JsonKey(name: 'is_community_join', fromJson: _intFromJson)
    this.isCommunityJoin = 0,
    @JsonKey(name: 'is_active', fromJson: _strFromJson) this.isActive = '',
  });

  factory _$CommunityDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityDataImplFromJson(json);

  // list API → "id" | join/cancel API → "community_id" (ignored; falls back to '')
  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String id;
  // Only present in list response — safe default '' for join/cancel response
  @override
  @JsonKey(fromJson: _strFromJson)
  final String title;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String description;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String image;
  // ⚠️  Explicit name required — fixes field_rename:none projects where
  //     generated code would look for "joinCount" / "isCommunityJoin"
  //     instead of "join_count" / "is_community_join"
  @override
  @JsonKey(name: 'join_count', fromJson: _intFromJson)
  final int joinCount;
  @override
  @JsonKey(name: 'is_community_join', fromJson: _intFromJson)
  final int isCommunityJoin;
  @override
  @JsonKey(name: 'is_active', fromJson: _strFromJson)
  final String isActive;

  @override
  String toString() {
    return 'CommunityData(id: $id, title: $title, description: $description, image: $image, joinCount: $joinCount, isCommunityJoin: $isCommunityJoin, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.joinCount, joinCount) ||
                other.joinCount == joinCount) &&
            (identical(other.isCommunityJoin, isCommunityJoin) ||
                other.isCommunityJoin == isCommunityJoin) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    image,
    joinCount,
    isCommunityJoin,
    isActive,
  );

  /// Create a copy of CommunityData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityDataImplCopyWith<_$CommunityDataImpl> get copyWith =>
      __$$CommunityDataImplCopyWithImpl<_$CommunityDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityDataImplToJson(this);
  }
}

abstract class _CommunityData implements CommunityData {
  const factory _CommunityData({
    @JsonKey(name: 'id', fromJson: _strFromJson) final String id,
    @JsonKey(fromJson: _strFromJson) final String title,
    @JsonKey(fromJson: _strFromJson) final String description,
    @JsonKey(fromJson: _strFromJson) final String image,
    @JsonKey(name: 'join_count', fromJson: _intFromJson) final int joinCount,
    @JsonKey(name: 'is_community_join', fromJson: _intFromJson)
    final int isCommunityJoin,
    @JsonKey(name: 'is_active', fromJson: _strFromJson) final String isActive,
  }) = _$CommunityDataImpl;

  factory _CommunityData.fromJson(Map<String, dynamic> json) =
      _$CommunityDataImpl.fromJson;

  // list API → "id" | join/cancel API → "community_id" (ignored; falls back to '')
  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id; // Only present in list response — safe default '' for join/cancel response
  @override
  @JsonKey(fromJson: _strFromJson)
  String get title;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get description;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get image; // ⚠️  Explicit name required — fixes field_rename:none projects where
  //     generated code would look for "joinCount" / "isCommunityJoin"
  //     instead of "join_count" / "is_community_join"
  @override
  @JsonKey(name: 'join_count', fromJson: _intFromJson)
  int get joinCount;
  @override
  @JsonKey(name: 'is_community_join', fromJson: _intFromJson)
  int get isCommunityJoin;
  @override
  @JsonKey(name: 'is_active', fromJson: _strFromJson)
  String get isActive;

  /// Create a copy of CommunityData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommunityDataImplCopyWith<_$CommunityDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubCommunityResponse _$SubCommunityResponseFromJson(Map<String, dynamic> json) {
  return _SubCommunityResponse.fromJson(json);
}

/// @nodoc
mixin _$SubCommunityResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<SubCommunityData> get data => throw _privateConstructorUsedError;

  /// Serializes this SubCommunityResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubCommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubCommunityResponseCopyWith<SubCommunityResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubCommunityResponseCopyWith<$Res> {
  factory $SubCommunityResponseCopyWith(
    SubCommunityResponse value,
    $Res Function(SubCommunityResponse) then,
  ) = _$SubCommunityResponseCopyWithImpl<$Res, SubCommunityResponse>;
  @useResult
  $Res call({
    int code,
    String status,
    String message,
    List<SubCommunityData> data,
  });
}

/// @nodoc
class _$SubCommunityResponseCopyWithImpl<
  $Res,
  $Val extends SubCommunityResponse
>
    implements $SubCommunityResponseCopyWith<$Res> {
  _$SubCommunityResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubCommunityResponse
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
                      as List<SubCommunityData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubCommunityResponseImplCopyWith<$Res>
    implements $SubCommunityResponseCopyWith<$Res> {
  factory _$$SubCommunityResponseImplCopyWith(
    _$SubCommunityResponseImpl value,
    $Res Function(_$SubCommunityResponseImpl) then,
  ) = __$$SubCommunityResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int code,
    String status,
    String message,
    List<SubCommunityData> data,
  });
}

/// @nodoc
class __$$SubCommunityResponseImplCopyWithImpl<$Res>
    extends _$SubCommunityResponseCopyWithImpl<$Res, _$SubCommunityResponseImpl>
    implements _$$SubCommunityResponseImplCopyWith<$Res> {
  __$$SubCommunityResponseImplCopyWithImpl(
    _$SubCommunityResponseImpl _value,
    $Res Function(_$SubCommunityResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubCommunityResponse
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
      _$SubCommunityResponseImpl(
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
                  as List<SubCommunityData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCommunityResponseImpl implements _SubCommunityResponse {
  const _$SubCommunityResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    final List<SubCommunityData> data = const [],
  }) : _data = data;

  factory _$SubCommunityResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCommunityResponseImplFromJson(json);

  @override
  final int code;
  @override
  final String status;
  @override
  final String message;
  final List<SubCommunityData> _data;
  @override
  @JsonKey()
  List<SubCommunityData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'SubCommunityResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCommunityResponseImpl &&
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

  /// Create a copy of SubCommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubCommunityResponseImplCopyWith<_$SubCommunityResponseImpl>
  get copyWith =>
      __$$SubCommunityResponseImplCopyWithImpl<_$SubCommunityResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SubCommunityResponseImplToJson(this);
  }
}

abstract class _SubCommunityResponse implements SubCommunityResponse {
  const factory _SubCommunityResponse({
    required final int code,
    required final String status,
    required final String message,
    final List<SubCommunityData> data,
  }) = _$SubCommunityResponseImpl;

  factory _SubCommunityResponse.fromJson(Map<String, dynamic> json) =
      _$SubCommunityResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<SubCommunityData> get data;

  /// Create a copy of SubCommunityResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCommunityResponseImplCopyWith<_$SubCommunityResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubCommunityData _$SubCommunityDataFromJson(Map<String, dynamic> json) {
  return _SubCommunityData.fromJson(json);
}

/// @nodoc
mixin _$SubCommunityData {
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get image => throw _privateConstructorUsedError;
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get title => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active', fromJson: _strFromJson)
  String get isActive => throw _privateConstructorUsedError;

  /// Serializes this SubCommunityData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubCommunityData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubCommunityDataCopyWith<SubCommunityData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubCommunityDataCopyWith<$Res> {
  factory $SubCommunityDataCopyWith(
    SubCommunityData value,
    $Res Function(SubCommunityData) then,
  ) = _$SubCommunityDataCopyWithImpl<$Res, SubCommunityData>;
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(fromJson: _strFromJson) String image,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(fromJson: _strFromJson) String title,
    @JsonKey(fromJson: _strFromJson) String description,
    @JsonKey(name: 'is_active', fromJson: _strFromJson) String isActive,
  });
}

/// @nodoc
class _$SubCommunityDataCopyWithImpl<$Res, $Val extends SubCommunityData>
    implements $SubCommunityDataCopyWith<$Res> {
  _$SubCommunityDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubCommunityData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? communityId = null,
    Object? title = null,
    Object? description = null,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            communityId: null == communityId
                ? _value.communityId
                : communityId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubCommunityDataImplCopyWith<$Res>
    implements $SubCommunityDataCopyWith<$Res> {
  factory _$$SubCommunityDataImplCopyWith(
    _$SubCommunityDataImpl value,
    $Res Function(_$SubCommunityDataImpl) then,
  ) = __$$SubCommunityDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(fromJson: _strFromJson) String image,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(fromJson: _strFromJson) String title,
    @JsonKey(fromJson: _strFromJson) String description,
    @JsonKey(name: 'is_active', fromJson: _strFromJson) String isActive,
  });
}

/// @nodoc
class __$$SubCommunityDataImplCopyWithImpl<$Res>
    extends _$SubCommunityDataCopyWithImpl<$Res, _$SubCommunityDataImpl>
    implements _$$SubCommunityDataImplCopyWith<$Res> {
  __$$SubCommunityDataImplCopyWithImpl(
    _$SubCommunityDataImpl _value,
    $Res Function(_$SubCommunityDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubCommunityData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? communityId = null,
    Object? title = null,
    Object? description = null,
    Object? isActive = null,
  }) {
    return _then(
      _$SubCommunityDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        communityId: null == communityId
            ? _value.communityId
            : communityId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCommunityDataImpl implements _SubCommunityData {
  const _$SubCommunityDataImpl({
    @JsonKey(name: 'id', fromJson: _strFromJson) this.id = '',
    @JsonKey(fromJson: _strFromJson) this.image = '',
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    this.communityId = '',
    @JsonKey(fromJson: _strFromJson) this.title = '',
    @JsonKey(fromJson: _strFromJson) this.description = '',
    @JsonKey(name: 'is_active', fromJson: _strFromJson) this.isActive = '',
  });

  factory _$SubCommunityDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCommunityDataImplFromJson(json);

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String id;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String image;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  final String communityId;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String title;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String description;
  @override
  @JsonKey(name: 'is_active', fromJson: _strFromJson)
  final String isActive;

  @override
  String toString() {
    return 'SubCommunityData(id: $id, image: $image, communityId: $communityId, title: $title, description: $description, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCommunityDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    image,
    communityId,
    title,
    description,
    isActive,
  );

  /// Create a copy of SubCommunityData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubCommunityDataImplCopyWith<_$SubCommunityDataImpl> get copyWith =>
      __$$SubCommunityDataImplCopyWithImpl<_$SubCommunityDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SubCommunityDataImplToJson(this);
  }
}

abstract class _SubCommunityData implements SubCommunityData {
  const factory _SubCommunityData({
    @JsonKey(name: 'id', fromJson: _strFromJson) final String id,
    @JsonKey(fromJson: _strFromJson) final String image,
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    final String communityId,
    @JsonKey(fromJson: _strFromJson) final String title,
    @JsonKey(fromJson: _strFromJson) final String description,
    @JsonKey(name: 'is_active', fromJson: _strFromJson) final String isActive,
  }) = _$SubCommunityDataImpl;

  factory _SubCommunityData.fromJson(Map<String, dynamic> json) =
      _$SubCommunityDataImpl.fromJson;

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get image;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get title;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get description;
  @override
  @JsonKey(name: 'is_active', fromJson: _strFromJson)
  String get isActive;

  /// Create a copy of SubCommunityData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCommunityDataImplCopyWith<_$SubCommunityDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuestionResponse _$QuestionResponseFromJson(Map<String, dynamic> json) {
  return _QuestionResponse.fromJson(json);
}

/// @nodoc
mixin _$QuestionResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<QuestionData> get data => throw _privateConstructorUsedError;

  /// Serializes this QuestionResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionResponseCopyWith<QuestionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionResponseCopyWith<$Res> {
  factory $QuestionResponseCopyWith(
    QuestionResponse value,
    $Res Function(QuestionResponse) then,
  ) = _$QuestionResponseCopyWithImpl<$Res, QuestionResponse>;
  @useResult
  $Res call({int code, String status, String message, List<QuestionData> data});
}

/// @nodoc
class _$QuestionResponseCopyWithImpl<$Res, $Val extends QuestionResponse>
    implements $QuestionResponseCopyWith<$Res> {
  _$QuestionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionResponse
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
                      as List<QuestionData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuestionResponseImplCopyWith<$Res>
    implements $QuestionResponseCopyWith<$Res> {
  factory _$$QuestionResponseImplCopyWith(
    _$QuestionResponseImpl value,
    $Res Function(_$QuestionResponseImpl) then,
  ) = __$$QuestionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, String message, List<QuestionData> data});
}

/// @nodoc
class __$$QuestionResponseImplCopyWithImpl<$Res>
    extends _$QuestionResponseCopyWithImpl<$Res, _$QuestionResponseImpl>
    implements _$$QuestionResponseImplCopyWith<$Res> {
  __$$QuestionResponseImplCopyWithImpl(
    _$QuestionResponseImpl _value,
    $Res Function(_$QuestionResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionResponse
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
      _$QuestionResponseImpl(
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
                  as List<QuestionData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionResponseImpl implements _QuestionResponse {
  const _$QuestionResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    final List<QuestionData> data = const [],
  }) : _data = data;

  factory _$QuestionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionResponseImplFromJson(json);

  @override
  final int code;
  @override
  final String status;
  @override
  final String message;
  final List<QuestionData> _data;
  @override
  @JsonKey()
  List<QuestionData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'QuestionResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionResponseImpl &&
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

  /// Create a copy of QuestionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionResponseImplCopyWith<_$QuestionResponseImpl> get copyWith =>
      __$$QuestionResponseImplCopyWithImpl<_$QuestionResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionResponseImplToJson(this);
  }
}

abstract class _QuestionResponse implements QuestionResponse {
  const factory _QuestionResponse({
    required final int code,
    required final String status,
    required final String message,
    final List<QuestionData> data,
  }) = _$QuestionResponseImpl;

  factory _QuestionResponse.fromJson(Map<String, dynamic> json) =
      _$QuestionResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<QuestionData> get data;

  /// Create a copy of QuestionResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionResponseImplCopyWith<_$QuestionResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuestionData _$QuestionDataFromJson(Map<String, dynamic> json) {
  return _QuestionData.fromJson(json);
}

/// @nodoc
mixin _$QuestionData {
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  String get subCommunityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'sub_community_image', fromJson: _strFromJson)
  String get subCommunityImage => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get question => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'answer_count', fromJson: _intFromJson)
  int get answerCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'like_count', fromJson: _intFromJson)
  int get likeCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_like', fromJson: _strFromJson)
  String get isLike => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_answer', fromJson: _strFromJson)
  String get lastAnswer => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'question_added_time', fromJson: _strFromJson)
  String get questionAddedTime => throw _privateConstructorUsedError;

  /// Serializes this QuestionData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionDataCopyWith<QuestionData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionDataCopyWith<$Res> {
  factory $QuestionDataCopyWith(
    QuestionData value,
    $Res Function(QuestionData) then,
  ) = _$QuestionDataCopyWithImpl<$Res, QuestionData>;
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    String subCommunityId,
    @JsonKey(name: 'sub_community_image', fromJson: _strFromJson)
    String subCommunityImage,
    @JsonKey(fromJson: _strFromJson) String question,
    @JsonKey(fromJson: _strFromJson) String description,
    @JsonKey(name: 'answer_count', fromJson: _intFromJson) int answerCount,
    @JsonKey(name: 'like_count', fromJson: _intFromJson) int likeCount,
    @JsonKey(name: 'is_like', fromJson: _strFromJson) String isLike,
    @JsonKey(name: 'last_answer', fromJson: _strFromJson) String lastAnswer,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    @JsonKey(fromJson: _strFromJson) String designation,
    @JsonKey(name: 'question_added_time', fromJson: _strFromJson)
    String questionAddedTime,
  });
}

/// @nodoc
class _$QuestionDataCopyWithImpl<$Res, $Val extends QuestionData>
    implements $QuestionDataCopyWith<$Res> {
  _$QuestionDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? communityId = null,
    Object? subCommunityId = null,
    Object? subCommunityImage = null,
    Object? question = null,
    Object? description = null,
    Object? answerCount = null,
    Object? likeCount = null,
    Object? isLike = null,
    Object? lastAnswer = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? designation = null,
    Object? questionAddedTime = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            communityId: null == communityId
                ? _value.communityId
                : communityId // ignore: cast_nullable_to_non_nullable
                      as String,
            subCommunityId: null == subCommunityId
                ? _value.subCommunityId
                : subCommunityId // ignore: cast_nullable_to_non_nullable
                      as String,
            subCommunityImage: null == subCommunityImage
                ? _value.subCommunityImage
                : subCommunityImage // ignore: cast_nullable_to_non_nullable
                      as String,
            question: null == question
                ? _value.question
                : question // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            answerCount: null == answerCount
                ? _value.answerCount
                : answerCount // ignore: cast_nullable_to_non_nullable
                      as int,
            likeCount: null == likeCount
                ? _value.likeCount
                : likeCount // ignore: cast_nullable_to_non_nullable
                      as int,
            isLike: null == isLike
                ? _value.isLike
                : isLike // ignore: cast_nullable_to_non_nullable
                      as String,
            lastAnswer: null == lastAnswer
                ? _value.lastAnswer
                : lastAnswer // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userImage: null == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            questionAddedTime: null == questionAddedTime
                ? _value.questionAddedTime
                : questionAddedTime // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuestionDataImplCopyWith<$Res>
    implements $QuestionDataCopyWith<$Res> {
  factory _$$QuestionDataImplCopyWith(
    _$QuestionDataImpl value,
    $Res Function(_$QuestionDataImpl) then,
  ) = __$$QuestionDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    String subCommunityId,
    @JsonKey(name: 'sub_community_image', fromJson: _strFromJson)
    String subCommunityImage,
    @JsonKey(fromJson: _strFromJson) String question,
    @JsonKey(fromJson: _strFromJson) String description,
    @JsonKey(name: 'answer_count', fromJson: _intFromJson) int answerCount,
    @JsonKey(name: 'like_count', fromJson: _intFromJson) int likeCount,
    @JsonKey(name: 'is_like', fromJson: _strFromJson) String isLike,
    @JsonKey(name: 'last_answer', fromJson: _strFromJson) String lastAnswer,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    @JsonKey(fromJson: _strFromJson) String designation,
    @JsonKey(name: 'question_added_time', fromJson: _strFromJson)
    String questionAddedTime,
  });
}

/// @nodoc
class __$$QuestionDataImplCopyWithImpl<$Res>
    extends _$QuestionDataCopyWithImpl<$Res, _$QuestionDataImpl>
    implements _$$QuestionDataImplCopyWith<$Res> {
  __$$QuestionDataImplCopyWithImpl(
    _$QuestionDataImpl _value,
    $Res Function(_$QuestionDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? communityId = null,
    Object? subCommunityId = null,
    Object? subCommunityImage = null,
    Object? question = null,
    Object? description = null,
    Object? answerCount = null,
    Object? likeCount = null,
    Object? isLike = null,
    Object? lastAnswer = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? designation = null,
    Object? questionAddedTime = null,
  }) {
    return _then(
      _$QuestionDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        communityId: null == communityId
            ? _value.communityId
            : communityId // ignore: cast_nullable_to_non_nullable
                  as String,
        subCommunityId: null == subCommunityId
            ? _value.subCommunityId
            : subCommunityId // ignore: cast_nullable_to_non_nullable
                  as String,
        subCommunityImage: null == subCommunityImage
            ? _value.subCommunityImage
            : subCommunityImage // ignore: cast_nullable_to_non_nullable
                  as String,
        question: null == question
            ? _value.question
            : question // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        answerCount: null == answerCount
            ? _value.answerCount
            : answerCount // ignore: cast_nullable_to_non_nullable
                  as int,
        likeCount: null == likeCount
            ? _value.likeCount
            : likeCount // ignore: cast_nullable_to_non_nullable
                  as int,
        isLike: null == isLike
            ? _value.isLike
            : isLike // ignore: cast_nullable_to_non_nullable
                  as String,
        lastAnswer: null == lastAnswer
            ? _value.lastAnswer
            : lastAnswer // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userImage: null == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        questionAddedTime: null == questionAddedTime
            ? _value.questionAddedTime
            : questionAddedTime // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionDataImpl implements _QuestionData {
  const _$QuestionDataImpl({
    @JsonKey(name: 'id', fromJson: _strFromJson) this.id = '',
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    this.communityId = '',
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    this.subCommunityId = '',
    @JsonKey(name: 'sub_community_image', fromJson: _strFromJson)
    this.subCommunityImage = '',
    @JsonKey(fromJson: _strFromJson) this.question = '',
    @JsonKey(fromJson: _strFromJson) this.description = '',
    @JsonKey(name: 'answer_count', fromJson: _intFromJson) this.answerCount = 0,
    @JsonKey(name: 'like_count', fromJson: _intFromJson) this.likeCount = 0,
    @JsonKey(name: 'is_like', fromJson: _strFromJson) this.isLike = '0',
    @JsonKey(name: 'last_answer', fromJson: _strFromJson) this.lastAnswer = '',
    @JsonKey(name: 'user_id', fromJson: _strFromJson) this.userId = '',
    @JsonKey(name: 'user_name', fromJson: _strFromJson) this.userName = '',
    @JsonKey(name: 'user_image', fromJson: _strFromJson) this.userImage = '',
    @JsonKey(fromJson: _strFromJson) this.designation = '',
    @JsonKey(name: 'question_added_time', fromJson: _strFromJson)
    this.questionAddedTime = '',
  });

  factory _$QuestionDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionDataImplFromJson(json);

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String id;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  final String communityId;
  @override
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  final String subCommunityId;
  @override
  @JsonKey(name: 'sub_community_image', fromJson: _strFromJson)
  final String subCommunityImage;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String question;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String description;
  @override
  @JsonKey(name: 'answer_count', fromJson: _intFromJson)
  final int answerCount;
  @override
  @JsonKey(name: 'like_count', fromJson: _intFromJson)
  final int likeCount;
  @override
  @JsonKey(name: 'is_like', fromJson: _strFromJson)
  final String isLike;
  @override
  @JsonKey(name: 'last_answer', fromJson: _strFromJson)
  final String lastAnswer;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  final String userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  final String userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  final String userImage;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String designation;
  @override
  @JsonKey(name: 'question_added_time', fromJson: _strFromJson)
  final String questionAddedTime;

  @override
  String toString() {
    return 'QuestionData(id: $id, communityId: $communityId, subCommunityId: $subCommunityId, subCommunityImage: $subCommunityImage, question: $question, description: $description, answerCount: $answerCount, likeCount: $likeCount, isLike: $isLike, lastAnswer: $lastAnswer, userId: $userId, userName: $userName, userImage: $userImage, designation: $designation, questionAddedTime: $questionAddedTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId) &&
            (identical(other.subCommunityId, subCommunityId) ||
                other.subCommunityId == subCommunityId) &&
            (identical(other.subCommunityImage, subCommunityImage) ||
                other.subCommunityImage == subCommunityImage) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.answerCount, answerCount) ||
                other.answerCount == answerCount) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.isLike, isLike) || other.isLike == isLike) &&
            (identical(other.lastAnswer, lastAnswer) ||
                other.lastAnswer == lastAnswer) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.questionAddedTime, questionAddedTime) ||
                other.questionAddedTime == questionAddedTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    communityId,
    subCommunityId,
    subCommunityImage,
    question,
    description,
    answerCount,
    likeCount,
    isLike,
    lastAnswer,
    userId,
    userName,
    userImage,
    designation,
    questionAddedTime,
  );

  /// Create a copy of QuestionData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionDataImplCopyWith<_$QuestionDataImpl> get copyWith =>
      __$$QuestionDataImplCopyWithImpl<_$QuestionDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionDataImplToJson(this);
  }
}

abstract class _QuestionData implements QuestionData {
  const factory _QuestionData({
    @JsonKey(name: 'id', fromJson: _strFromJson) final String id,
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    final String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    final String subCommunityId,
    @JsonKey(name: 'sub_community_image', fromJson: _strFromJson)
    final String subCommunityImage,
    @JsonKey(fromJson: _strFromJson) final String question,
    @JsonKey(fromJson: _strFromJson) final String description,
    @JsonKey(name: 'answer_count', fromJson: _intFromJson)
    final int answerCount,
    @JsonKey(name: 'like_count', fromJson: _intFromJson) final int likeCount,
    @JsonKey(name: 'is_like', fromJson: _strFromJson) final String isLike,
    @JsonKey(name: 'last_answer', fromJson: _strFromJson)
    final String lastAnswer,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) final String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) final String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) final String userImage,
    @JsonKey(fromJson: _strFromJson) final String designation,
    @JsonKey(name: 'question_added_time', fromJson: _strFromJson)
    final String questionAddedTime,
  }) = _$QuestionDataImpl;

  factory _QuestionData.fromJson(Map<String, dynamic> json) =
      _$QuestionDataImpl.fromJson;

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId;
  @override
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  String get subCommunityId;
  @override
  @JsonKey(name: 'sub_community_image', fromJson: _strFromJson)
  String get subCommunityImage;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get question;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get description;
  @override
  @JsonKey(name: 'answer_count', fromJson: _intFromJson)
  int get answerCount;
  @override
  @JsonKey(name: 'like_count', fromJson: _intFromJson)
  int get likeCount;
  @override
  @JsonKey(name: 'is_like', fromJson: _strFromJson)
  String get isLike;
  @override
  @JsonKey(name: 'last_answer', fromJson: _strFromJson)
  String get lastAnswer;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get designation;
  @override
  @JsonKey(name: 'question_added_time', fromJson: _strFromJson)
  String get questionAddedTime;

  /// Create a copy of QuestionData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionDataImplCopyWith<_$QuestionDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnswerResponse _$AnswerResponseFromJson(Map<String, dynamic> json) {
  return _AnswerResponse.fromJson(json);
}

/// @nodoc
mixin _$AnswerResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<AnswerData> get data => throw _privateConstructorUsedError;

  /// Serializes this AnswerResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnswerResponseCopyWith<AnswerResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnswerResponseCopyWith<$Res> {
  factory $AnswerResponseCopyWith(
    AnswerResponse value,
    $Res Function(AnswerResponse) then,
  ) = _$AnswerResponseCopyWithImpl<$Res, AnswerResponse>;
  @useResult
  $Res call({int code, String status, String message, List<AnswerData> data});
}

/// @nodoc
class _$AnswerResponseCopyWithImpl<$Res, $Val extends AnswerResponse>
    implements $AnswerResponseCopyWith<$Res> {
  _$AnswerResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnswerResponse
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
                      as List<AnswerData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AnswerResponseImplCopyWith<$Res>
    implements $AnswerResponseCopyWith<$Res> {
  factory _$$AnswerResponseImplCopyWith(
    _$AnswerResponseImpl value,
    $Res Function(_$AnswerResponseImpl) then,
  ) = __$$AnswerResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, String message, List<AnswerData> data});
}

/// @nodoc
class __$$AnswerResponseImplCopyWithImpl<$Res>
    extends _$AnswerResponseCopyWithImpl<$Res, _$AnswerResponseImpl>
    implements _$$AnswerResponseImplCopyWith<$Res> {
  __$$AnswerResponseImplCopyWithImpl(
    _$AnswerResponseImpl _value,
    $Res Function(_$AnswerResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnswerResponse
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
      _$AnswerResponseImpl(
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
                  as List<AnswerData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnswerResponseImpl implements _AnswerResponse {
  const _$AnswerResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    final List<AnswerData> data = const [],
  }) : _data = data;

  factory _$AnswerResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnswerResponseImplFromJson(json);

  @override
  final int code;
  @override
  final String status;
  @override
  final String message;
  final List<AnswerData> _data;
  @override
  @JsonKey()
  List<AnswerData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'AnswerResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnswerResponseImpl &&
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

  /// Create a copy of AnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnswerResponseImplCopyWith<_$AnswerResponseImpl> get copyWith =>
      __$$AnswerResponseImplCopyWithImpl<_$AnswerResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnswerResponseImplToJson(this);
  }
}

abstract class _AnswerResponse implements AnswerResponse {
  const factory _AnswerResponse({
    required final int code,
    required final String status,
    required final String message,
    final List<AnswerData> data,
  }) = _$AnswerResponseImpl;

  factory _AnswerResponse.fromJson(Map<String, dynamic> json) =
      _$AnswerResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<AnswerData> get data;

  /// Create a copy of AnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnswerResponseImplCopyWith<_$AnswerResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnswerData _$AnswerDataFromJson(Map<String, dynamic> json) {
  return _AnswerData.fromJson(json);
}

/// @nodoc
mixin _$AnswerData {
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'question_id', fromJson: _strFromJson)
  String get questionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  String get subCommunityId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get content => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'answer_added_time', fromJson: _strFromJson)
  String get answerAddedTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'comment_count', fromJson: _strFromJson)
  String get commentCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage => throw _privateConstructorUsedError;
  bool get isExpanded => throw _privateConstructorUsedError;

  /// Serializes this AnswerData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnswerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnswerDataCopyWith<AnswerData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnswerDataCopyWith<$Res> {
  factory $AnswerDataCopyWith(
    AnswerData value,
    $Res Function(AnswerData) then,
  ) = _$AnswerDataCopyWithImpl<$Res, AnswerData>;
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'question_id', fromJson: _strFromJson) String questionId,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    String subCommunityId,
    @JsonKey(fromJson: _strFromJson) String content,
    @JsonKey(fromJson: _strFromJson) String designation,
    @JsonKey(name: 'answer_added_time', fromJson: _strFromJson)
    String answerAddedTime,
    @JsonKey(name: 'comment_count', fromJson: _strFromJson) String commentCount,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    bool isExpanded,
  });
}

/// @nodoc
class _$AnswerDataCopyWithImpl<$Res, $Val extends AnswerData>
    implements $AnswerDataCopyWith<$Res> {
  _$AnswerDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnswerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionId = null,
    Object? communityId = null,
    Object? subCommunityId = null,
    Object? content = null,
    Object? designation = null,
    Object? answerAddedTime = null,
    Object? commentCount = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? isExpanded = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            questionId: null == questionId
                ? _value.questionId
                : questionId // ignore: cast_nullable_to_non_nullable
                      as String,
            communityId: null == communityId
                ? _value.communityId
                : communityId // ignore: cast_nullable_to_non_nullable
                      as String,
            subCommunityId: null == subCommunityId
                ? _value.subCommunityId
                : subCommunityId // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            answerAddedTime: null == answerAddedTime
                ? _value.answerAddedTime
                : answerAddedTime // ignore: cast_nullable_to_non_nullable
                      as String,
            commentCount: null == commentCount
                ? _value.commentCount
                : commentCount // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userImage: null == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String,
            isExpanded: null == isExpanded
                ? _value.isExpanded
                : isExpanded // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AnswerDataImplCopyWith<$Res>
    implements $AnswerDataCopyWith<$Res> {
  factory _$$AnswerDataImplCopyWith(
    _$AnswerDataImpl value,
    $Res Function(_$AnswerDataImpl) then,
  ) = __$$AnswerDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'question_id', fromJson: _strFromJson) String questionId,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    String subCommunityId,
    @JsonKey(fromJson: _strFromJson) String content,
    @JsonKey(fromJson: _strFromJson) String designation,
    @JsonKey(name: 'answer_added_time', fromJson: _strFromJson)
    String answerAddedTime,
    @JsonKey(name: 'comment_count', fromJson: _strFromJson) String commentCount,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    bool isExpanded,
  });
}

/// @nodoc
class __$$AnswerDataImplCopyWithImpl<$Res>
    extends _$AnswerDataCopyWithImpl<$Res, _$AnswerDataImpl>
    implements _$$AnswerDataImplCopyWith<$Res> {
  __$$AnswerDataImplCopyWithImpl(
    _$AnswerDataImpl _value,
    $Res Function(_$AnswerDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnswerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionId = null,
    Object? communityId = null,
    Object? subCommunityId = null,
    Object? content = null,
    Object? designation = null,
    Object? answerAddedTime = null,
    Object? commentCount = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? isExpanded = null,
  }) {
    return _then(
      _$AnswerDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        questionId: null == questionId
            ? _value.questionId
            : questionId // ignore: cast_nullable_to_non_nullable
                  as String,
        communityId: null == communityId
            ? _value.communityId
            : communityId // ignore: cast_nullable_to_non_nullable
                  as String,
        subCommunityId: null == subCommunityId
            ? _value.subCommunityId
            : subCommunityId // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        answerAddedTime: null == answerAddedTime
            ? _value.answerAddedTime
            : answerAddedTime // ignore: cast_nullable_to_non_nullable
                  as String,
        commentCount: null == commentCount
            ? _value.commentCount
            : commentCount // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userImage: null == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String,
        isExpanded: null == isExpanded
            ? _value.isExpanded
            : isExpanded // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnswerDataImpl implements _AnswerData {
  const _$AnswerDataImpl({
    @JsonKey(name: 'id', fromJson: _strFromJson) this.id = '',
    @JsonKey(name: 'question_id', fromJson: _strFromJson) this.questionId = '',
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    this.communityId = '',
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    this.subCommunityId = '',
    @JsonKey(fromJson: _strFromJson) this.content = '',
    @JsonKey(fromJson: _strFromJson) this.designation = '',
    @JsonKey(name: 'answer_added_time', fromJson: _strFromJson)
    this.answerAddedTime = '',
    @JsonKey(name: 'comment_count', fromJson: _strFromJson)
    this.commentCount = '0',
    @JsonKey(name: 'user_id', fromJson: _strFromJson) this.userId = '',
    @JsonKey(name: 'user_name', fromJson: _strFromJson) this.userName = '',
    @JsonKey(name: 'user_image', fromJson: _strFromJson) this.userImage = '',
    this.isExpanded = false,
  });

  factory _$AnswerDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnswerDataImplFromJson(json);

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String id;
  @override
  @JsonKey(name: 'question_id', fromJson: _strFromJson)
  final String questionId;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  final String communityId;
  @override
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  final String subCommunityId;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String content;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String designation;
  @override
  @JsonKey(name: 'answer_added_time', fromJson: _strFromJson)
  final String answerAddedTime;
  @override
  @JsonKey(name: 'comment_count', fromJson: _strFromJson)
  final String commentCount;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  final String userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  final String userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  final String userImage;
  @override
  @JsonKey()
  final bool isExpanded;

  @override
  String toString() {
    return 'AnswerData(id: $id, questionId: $questionId, communityId: $communityId, subCommunityId: $subCommunityId, content: $content, designation: $designation, answerAddedTime: $answerAddedTime, commentCount: $commentCount, userId: $userId, userName: $userName, userImage: $userImage, isExpanded: $isExpanded)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnswerDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId) &&
            (identical(other.subCommunityId, subCommunityId) ||
                other.subCommunityId == subCommunityId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.answerAddedTime, answerAddedTime) ||
                other.answerAddedTime == answerAddedTime) &&
            (identical(other.commentCount, commentCount) ||
                other.commentCount == commentCount) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.isExpanded, isExpanded) ||
                other.isExpanded == isExpanded));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    questionId,
    communityId,
    subCommunityId,
    content,
    designation,
    answerAddedTime,
    commentCount,
    userId,
    userName,
    userImage,
    isExpanded,
  );

  /// Create a copy of AnswerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnswerDataImplCopyWith<_$AnswerDataImpl> get copyWith =>
      __$$AnswerDataImplCopyWithImpl<_$AnswerDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnswerDataImplToJson(this);
  }
}

abstract class _AnswerData implements AnswerData {
  const factory _AnswerData({
    @JsonKey(name: 'id', fromJson: _strFromJson) final String id,
    @JsonKey(name: 'question_id', fromJson: _strFromJson)
    final String questionId,
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    final String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    final String subCommunityId,
    @JsonKey(fromJson: _strFromJson) final String content,
    @JsonKey(fromJson: _strFromJson) final String designation,
    @JsonKey(name: 'answer_added_time', fromJson: _strFromJson)
    final String answerAddedTime,
    @JsonKey(name: 'comment_count', fromJson: _strFromJson)
    final String commentCount,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) final String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) final String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) final String userImage,
    final bool isExpanded,
  }) = _$AnswerDataImpl;

  factory _AnswerData.fromJson(Map<String, dynamic> json) =
      _$AnswerDataImpl.fromJson;

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id;
  @override
  @JsonKey(name: 'question_id', fromJson: _strFromJson)
  String get questionId;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId;
  @override
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  String get subCommunityId;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get content;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get designation;
  @override
  @JsonKey(name: 'answer_added_time', fromJson: _strFromJson)
  String get answerAddedTime;
  @override
  @JsonKey(name: 'comment_count', fromJson: _strFromJson)
  String get commentCount;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage;
  @override
  bool get isExpanded;

  /// Create a copy of AnswerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnswerDataImplCopyWith<_$AnswerDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QCommentResponse _$QCommentResponseFromJson(Map<String, dynamic> json) {
  return _QCommentResponse.fromJson(json);
}

/// @nodoc
mixin _$QCommentResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<QComment> get data => throw _privateConstructorUsedError;

  /// Serializes this QCommentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QCommentResponseCopyWith<QCommentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QCommentResponseCopyWith<$Res> {
  factory $QCommentResponseCopyWith(
    QCommentResponse value,
    $Res Function(QCommentResponse) then,
  ) = _$QCommentResponseCopyWithImpl<$Res, QCommentResponse>;
  @useResult
  $Res call({int code, String status, String message, List<QComment> data});
}

/// @nodoc
class _$QCommentResponseCopyWithImpl<$Res, $Val extends QCommentResponse>
    implements $QCommentResponseCopyWith<$Res> {
  _$QCommentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QCommentResponse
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
                      as List<QComment>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QCommentResponseImplCopyWith<$Res>
    implements $QCommentResponseCopyWith<$Res> {
  factory _$$QCommentResponseImplCopyWith(
    _$QCommentResponseImpl value,
    $Res Function(_$QCommentResponseImpl) then,
  ) = __$$QCommentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, String message, List<QComment> data});
}

/// @nodoc
class __$$QCommentResponseImplCopyWithImpl<$Res>
    extends _$QCommentResponseCopyWithImpl<$Res, _$QCommentResponseImpl>
    implements _$$QCommentResponseImplCopyWith<$Res> {
  __$$QCommentResponseImplCopyWithImpl(
    _$QCommentResponseImpl _value,
    $Res Function(_$QCommentResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QCommentResponse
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
      _$QCommentResponseImpl(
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
                  as List<QComment>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QCommentResponseImpl implements _QCommentResponse {
  const _$QCommentResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    final List<QComment> data = const [],
  }) : _data = data;

  factory _$QCommentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$QCommentResponseImplFromJson(json);

  @override
  final int code;
  @override
  final String status;
  @override
  final String message;
  final List<QComment> _data;
  @override
  @JsonKey()
  List<QComment> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'QCommentResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QCommentResponseImpl &&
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

  /// Create a copy of QCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QCommentResponseImplCopyWith<_$QCommentResponseImpl> get copyWith =>
      __$$QCommentResponseImplCopyWithImpl<_$QCommentResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QCommentResponseImplToJson(this);
  }
}

abstract class _QCommentResponse implements QCommentResponse {
  const factory _QCommentResponse({
    required final int code,
    required final String status,
    required final String message,
    final List<QComment> data,
  }) = _$QCommentResponseImpl;

  factory _QCommentResponse.fromJson(Map<String, dynamic> json) =
      _$QCommentResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<QComment> get data;

  /// Create a copy of QCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QCommentResponseImplCopyWith<_$QCommentResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QComment _$QCommentFromJson(Map<String, dynamic> json) {
  return _QComment.fromJson(json);
}

/// @nodoc
mixin _$QComment {
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'question_id', fromJson: _strFromJson)
  String get questionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'answer_id', fromJson: _strFromJson)
  String get answerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  String get subCommunityId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get question => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get answer => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'like_count', fromJson: _strFromJson)
  String get likeCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'reply_count', fromJson: _strFromJson)
  String get replyCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'comment_time', fromJson: _strFromJson)
  String get commentTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_like')
  bool get isLike => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_image', fromJson: _strFromJson)
  String get profileImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at', fromJson: _strFromJson)
  String get createdAt => throw _privateConstructorUsedError;
  List<QCommentReply> get replies => throw _privateConstructorUsedError;

  /// Serializes this QComment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QComment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QCommentCopyWith<QComment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QCommentCopyWith<$Res> {
  factory $QCommentCopyWith(QComment value, $Res Function(QComment) then) =
      _$QCommentCopyWithImpl<$Res, QComment>;
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'question_id', fromJson: _strFromJson) String questionId,
    @JsonKey(name: 'answer_id', fromJson: _strFromJson) String answerId,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    String subCommunityId,
    @JsonKey(fromJson: _strFromJson) String question,
    @JsonKey(fromJson: _strFromJson) String answer,
    @JsonKey(fromJson: _strFromJson) String content,
    @JsonKey(name: 'like_count', fromJson: _strFromJson) String likeCount,
    @JsonKey(name: 'reply_count', fromJson: _strFromJson) String replyCount,
    @JsonKey(name: 'comment_time', fromJson: _strFromJson) String commentTime,
    @JsonKey(name: 'is_like') bool isLike,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    @JsonKey(name: 'profile_image', fromJson: _strFromJson) String profileImage,
    @JsonKey(name: 'created_at', fromJson: _strFromJson) String createdAt,
    List<QCommentReply> replies,
  });
}

/// @nodoc
class _$QCommentCopyWithImpl<$Res, $Val extends QComment>
    implements $QCommentCopyWith<$Res> {
  _$QCommentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QComment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionId = null,
    Object? answerId = null,
    Object? communityId = null,
    Object? subCommunityId = null,
    Object? question = null,
    Object? answer = null,
    Object? content = null,
    Object? likeCount = null,
    Object? replyCount = null,
    Object? commentTime = null,
    Object? isLike = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? profileImage = null,
    Object? createdAt = null,
    Object? replies = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            questionId: null == questionId
                ? _value.questionId
                : questionId // ignore: cast_nullable_to_non_nullable
                      as String,
            answerId: null == answerId
                ? _value.answerId
                : answerId // ignore: cast_nullable_to_non_nullable
                      as String,
            communityId: null == communityId
                ? _value.communityId
                : communityId // ignore: cast_nullable_to_non_nullable
                      as String,
            subCommunityId: null == subCommunityId
                ? _value.subCommunityId
                : subCommunityId // ignore: cast_nullable_to_non_nullable
                      as String,
            question: null == question
                ? _value.question
                : question // ignore: cast_nullable_to_non_nullable
                      as String,
            answer: null == answer
                ? _value.answer
                : answer // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            likeCount: null == likeCount
                ? _value.likeCount
                : likeCount // ignore: cast_nullable_to_non_nullable
                      as String,
            replyCount: null == replyCount
                ? _value.replyCount
                : replyCount // ignore: cast_nullable_to_non_nullable
                      as String,
            commentTime: null == commentTime
                ? _value.commentTime
                : commentTime // ignore: cast_nullable_to_non_nullable
                      as String,
            isLike: null == isLike
                ? _value.isLike
                : isLike // ignore: cast_nullable_to_non_nullable
                      as bool,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userImage: null == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String,
            profileImage: null == profileImage
                ? _value.profileImage
                : profileImage // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            replies: null == replies
                ? _value.replies
                : replies // ignore: cast_nullable_to_non_nullable
                      as List<QCommentReply>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QCommentImplCopyWith<$Res>
    implements $QCommentCopyWith<$Res> {
  factory _$$QCommentImplCopyWith(
    _$QCommentImpl value,
    $Res Function(_$QCommentImpl) then,
  ) = __$$QCommentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'question_id', fromJson: _strFromJson) String questionId,
    @JsonKey(name: 'answer_id', fromJson: _strFromJson) String answerId,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    String subCommunityId,
    @JsonKey(fromJson: _strFromJson) String question,
    @JsonKey(fromJson: _strFromJson) String answer,
    @JsonKey(fromJson: _strFromJson) String content,
    @JsonKey(name: 'like_count', fromJson: _strFromJson) String likeCount,
    @JsonKey(name: 'reply_count', fromJson: _strFromJson) String replyCount,
    @JsonKey(name: 'comment_time', fromJson: _strFromJson) String commentTime,
    @JsonKey(name: 'is_like') bool isLike,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    @JsonKey(name: 'profile_image', fromJson: _strFromJson) String profileImage,
    @JsonKey(name: 'created_at', fromJson: _strFromJson) String createdAt,
    List<QCommentReply> replies,
  });
}

/// @nodoc
class __$$QCommentImplCopyWithImpl<$Res>
    extends _$QCommentCopyWithImpl<$Res, _$QCommentImpl>
    implements _$$QCommentImplCopyWith<$Res> {
  __$$QCommentImplCopyWithImpl(
    _$QCommentImpl _value,
    $Res Function(_$QCommentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QComment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionId = null,
    Object? answerId = null,
    Object? communityId = null,
    Object? subCommunityId = null,
    Object? question = null,
    Object? answer = null,
    Object? content = null,
    Object? likeCount = null,
    Object? replyCount = null,
    Object? commentTime = null,
    Object? isLike = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? profileImage = null,
    Object? createdAt = null,
    Object? replies = null,
  }) {
    return _then(
      _$QCommentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        questionId: null == questionId
            ? _value.questionId
            : questionId // ignore: cast_nullable_to_non_nullable
                  as String,
        answerId: null == answerId
            ? _value.answerId
            : answerId // ignore: cast_nullable_to_non_nullable
                  as String,
        communityId: null == communityId
            ? _value.communityId
            : communityId // ignore: cast_nullable_to_non_nullable
                  as String,
        subCommunityId: null == subCommunityId
            ? _value.subCommunityId
            : subCommunityId // ignore: cast_nullable_to_non_nullable
                  as String,
        question: null == question
            ? _value.question
            : question // ignore: cast_nullable_to_non_nullable
                  as String,
        answer: null == answer
            ? _value.answer
            : answer // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        likeCount: null == likeCount
            ? _value.likeCount
            : likeCount // ignore: cast_nullable_to_non_nullable
                  as String,
        replyCount: null == replyCount
            ? _value.replyCount
            : replyCount // ignore: cast_nullable_to_non_nullable
                  as String,
        commentTime: null == commentTime
            ? _value.commentTime
            : commentTime // ignore: cast_nullable_to_non_nullable
                  as String,
        isLike: null == isLike
            ? _value.isLike
            : isLike // ignore: cast_nullable_to_non_nullable
                  as bool,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userImage: null == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String,
        profileImage: null == profileImage
            ? _value.profileImage
            : profileImage // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        replies: null == replies
            ? _value._replies
            : replies // ignore: cast_nullable_to_non_nullable
                  as List<QCommentReply>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QCommentImpl implements _QComment {
  const _$QCommentImpl({
    @JsonKey(name: 'id', fromJson: _strFromJson) this.id = '',
    @JsonKey(name: 'question_id', fromJson: _strFromJson) this.questionId = '',
    @JsonKey(name: 'answer_id', fromJson: _strFromJson) this.answerId = '',
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    this.communityId = '',
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    this.subCommunityId = '',
    @JsonKey(fromJson: _strFromJson) this.question = '',
    @JsonKey(fromJson: _strFromJson) this.answer = '',
    @JsonKey(fromJson: _strFromJson) this.content = '',
    @JsonKey(name: 'like_count', fromJson: _strFromJson) this.likeCount = '0',
    @JsonKey(name: 'reply_count', fromJson: _strFromJson) this.replyCount = '0',
    @JsonKey(name: 'comment_time', fromJson: _strFromJson)
    this.commentTime = '',
    @JsonKey(name: 'is_like') this.isLike = false,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) this.userId = '',
    @JsonKey(name: 'user_name', fromJson: _strFromJson) this.userName = '',
    @JsonKey(name: 'user_image', fromJson: _strFromJson) this.userImage = '',
    @JsonKey(name: 'profile_image', fromJson: _strFromJson)
    this.profileImage = '',
    @JsonKey(name: 'created_at', fromJson: _strFromJson) this.createdAt = '',
    final List<QCommentReply> replies = const [],
  }) : _replies = replies;

  factory _$QCommentImpl.fromJson(Map<String, dynamic> json) =>
      _$$QCommentImplFromJson(json);

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String id;
  @override
  @JsonKey(name: 'question_id', fromJson: _strFromJson)
  final String questionId;
  @override
  @JsonKey(name: 'answer_id', fromJson: _strFromJson)
  final String answerId;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  final String communityId;
  @override
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  final String subCommunityId;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String question;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String answer;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String content;
  @override
  @JsonKey(name: 'like_count', fromJson: _strFromJson)
  final String likeCount;
  @override
  @JsonKey(name: 'reply_count', fromJson: _strFromJson)
  final String replyCount;
  @override
  @JsonKey(name: 'comment_time', fromJson: _strFromJson)
  final String commentTime;
  @override
  @JsonKey(name: 'is_like')
  final bool isLike;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  final String userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  final String userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  final String userImage;
  @override
  @JsonKey(name: 'profile_image', fromJson: _strFromJson)
  final String profileImage;
  @override
  @JsonKey(name: 'created_at', fromJson: _strFromJson)
  final String createdAt;
  final List<QCommentReply> _replies;
  @override
  @JsonKey()
  List<QCommentReply> get replies {
    if (_replies is EqualUnmodifiableListView) return _replies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_replies);
  }

  @override
  String toString() {
    return 'QComment(id: $id, questionId: $questionId, answerId: $answerId, communityId: $communityId, subCommunityId: $subCommunityId, question: $question, answer: $answer, content: $content, likeCount: $likeCount, replyCount: $replyCount, commentTime: $commentTime, isLike: $isLike, userId: $userId, userName: $userName, userImage: $userImage, profileImage: $profileImage, createdAt: $createdAt, replies: $replies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QCommentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.answerId, answerId) ||
                other.answerId == answerId) &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId) &&
            (identical(other.subCommunityId, subCommunityId) ||
                other.subCommunityId == subCommunityId) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.answer, answer) || other.answer == answer) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.replyCount, replyCount) ||
                other.replyCount == replyCount) &&
            (identical(other.commentTime, commentTime) ||
                other.commentTime == commentTime) &&
            (identical(other.isLike, isLike) || other.isLike == isLike) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._replies, _replies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    questionId,
    answerId,
    communityId,
    subCommunityId,
    question,
    answer,
    content,
    likeCount,
    replyCount,
    commentTime,
    isLike,
    userId,
    userName,
    userImage,
    profileImage,
    createdAt,
    const DeepCollectionEquality().hash(_replies),
  );

  /// Create a copy of QComment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QCommentImplCopyWith<_$QCommentImpl> get copyWith =>
      __$$QCommentImplCopyWithImpl<_$QCommentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QCommentImplToJson(this);
  }
}

abstract class _QComment implements QComment {
  const factory _QComment({
    @JsonKey(name: 'id', fromJson: _strFromJson) final String id,
    @JsonKey(name: 'question_id', fromJson: _strFromJson)
    final String questionId,
    @JsonKey(name: 'answer_id', fromJson: _strFromJson) final String answerId,
    @JsonKey(name: 'community_id', fromJson: _strFromJson)
    final String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
    final String subCommunityId,
    @JsonKey(fromJson: _strFromJson) final String question,
    @JsonKey(fromJson: _strFromJson) final String answer,
    @JsonKey(fromJson: _strFromJson) final String content,
    @JsonKey(name: 'like_count', fromJson: _strFromJson) final String likeCount,
    @JsonKey(name: 'reply_count', fromJson: _strFromJson)
    final String replyCount,
    @JsonKey(name: 'comment_time', fromJson: _strFromJson)
    final String commentTime,
    @JsonKey(name: 'is_like') final bool isLike,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) final String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) final String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) final String userImage,
    @JsonKey(name: 'profile_image', fromJson: _strFromJson)
    final String profileImage,
    @JsonKey(name: 'created_at', fromJson: _strFromJson) final String createdAt,
    final List<QCommentReply> replies,
  }) = _$QCommentImpl;

  factory _QComment.fromJson(Map<String, dynamic> json) =
      _$QCommentImpl.fromJson;

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id;
  @override
  @JsonKey(name: 'question_id', fromJson: _strFromJson)
  String get questionId;
  @override
  @JsonKey(name: 'answer_id', fromJson: _strFromJson)
  String get answerId;
  @override
  @JsonKey(name: 'community_id', fromJson: _strFromJson)
  String get communityId;
  @override
  @JsonKey(name: 'sub_community_id', fromJson: _strFromJson)
  String get subCommunityId;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get question;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get answer;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get content;
  @override
  @JsonKey(name: 'like_count', fromJson: _strFromJson)
  String get likeCount;
  @override
  @JsonKey(name: 'reply_count', fromJson: _strFromJson)
  String get replyCount;
  @override
  @JsonKey(name: 'comment_time', fromJson: _strFromJson)
  String get commentTime;
  @override
  @JsonKey(name: 'is_like')
  bool get isLike;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage;
  @override
  @JsonKey(name: 'profile_image', fromJson: _strFromJson)
  String get profileImage;
  @override
  @JsonKey(name: 'created_at', fromJson: _strFromJson)
  String get createdAt;
  @override
  List<QCommentReply> get replies;

  /// Create a copy of QComment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QCommentImplCopyWith<_$QCommentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QCommentReply _$QCommentReplyFromJson(Map<String, dynamic> json) {
  return _QCommentReply.fromJson(json);
}

/// @nodoc
mixin _$QCommentReply {
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'parent_id', fromJson: _strFromJson)
  String get parentId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'reply_time', fromJson: _strFromJson)
  String get replyTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at', fromJson: _strFromJson)
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this QCommentReply to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QCommentReply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QCommentReplyCopyWith<QCommentReply> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QCommentReplyCopyWith<$Res> {
  factory $QCommentReplyCopyWith(
    QCommentReply value,
    $Res Function(QCommentReply) then,
  ) = _$QCommentReplyCopyWithImpl<$Res, QCommentReply>;
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'parent_id', fromJson: _strFromJson) String parentId,
    @JsonKey(fromJson: _strFromJson) String content,
    @JsonKey(name: 'reply_time', fromJson: _strFromJson) String replyTime,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    @JsonKey(name: 'created_at', fromJson: _strFromJson) String createdAt,
  });
}

/// @nodoc
class _$QCommentReplyCopyWithImpl<$Res, $Val extends QCommentReply>
    implements $QCommentReplyCopyWith<$Res> {
  _$QCommentReplyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QCommentReply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parentId = null,
    Object? content = null,
    Object? replyTime = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            parentId: null == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            replyTime: null == replyTime
                ? _value.replyTime
                : replyTime // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userImage: null == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QCommentReplyImplCopyWith<$Res>
    implements $QCommentReplyCopyWith<$Res> {
  factory _$$QCommentReplyImplCopyWith(
    _$QCommentReplyImpl value,
    $Res Function(_$QCommentReplyImpl) then,
  ) = __$$QCommentReplyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id', fromJson: _strFromJson) String id,
    @JsonKey(name: 'parent_id', fromJson: _strFromJson) String parentId,
    @JsonKey(fromJson: _strFromJson) String content,
    @JsonKey(name: 'reply_time', fromJson: _strFromJson) String replyTime,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) String userImage,
    @JsonKey(name: 'created_at', fromJson: _strFromJson) String createdAt,
  });
}

/// @nodoc
class __$$QCommentReplyImplCopyWithImpl<$Res>
    extends _$QCommentReplyCopyWithImpl<$Res, _$QCommentReplyImpl>
    implements _$$QCommentReplyImplCopyWith<$Res> {
  __$$QCommentReplyImplCopyWithImpl(
    _$QCommentReplyImpl _value,
    $Res Function(_$QCommentReplyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QCommentReply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parentId = null,
    Object? content = null,
    Object? replyTime = null,
    Object? userId = null,
    Object? userName = null,
    Object? userImage = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$QCommentReplyImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: null == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        replyTime: null == replyTime
            ? _value.replyTime
            : replyTime // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userImage: null == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QCommentReplyImpl implements _QCommentReply {
  const _$QCommentReplyImpl({
    @JsonKey(name: 'id', fromJson: _strFromJson) this.id = '',
    @JsonKey(name: 'parent_id', fromJson: _strFromJson) this.parentId = '',
    @JsonKey(fromJson: _strFromJson) this.content = '',
    @JsonKey(name: 'reply_time', fromJson: _strFromJson) this.replyTime = '',
    @JsonKey(name: 'user_id', fromJson: _strFromJson) this.userId = '',
    @JsonKey(name: 'user_name', fromJson: _strFromJson) this.userName = '',
    @JsonKey(name: 'user_image', fromJson: _strFromJson) this.userImage = '',
    @JsonKey(name: 'created_at', fromJson: _strFromJson) this.createdAt = '',
  });

  factory _$QCommentReplyImpl.fromJson(Map<String, dynamic> json) =>
      _$$QCommentReplyImplFromJson(json);

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String id;
  @override
  @JsonKey(name: 'parent_id', fromJson: _strFromJson)
  final String parentId;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String content;
  @override
  @JsonKey(name: 'reply_time', fromJson: _strFromJson)
  final String replyTime;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  final String userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  final String userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  final String userImage;
  @override
  @JsonKey(name: 'created_at', fromJson: _strFromJson)
  final String createdAt;

  @override
  String toString() {
    return 'QCommentReply(id: $id, parentId: $parentId, content: $content, replyTime: $replyTime, userId: $userId, userName: $userName, userImage: $userImage, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QCommentReplyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.replyTime, replyTime) ||
                other.replyTime == replyTime) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    parentId,
    content,
    replyTime,
    userId,
    userName,
    userImage,
    createdAt,
  );

  /// Create a copy of QCommentReply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QCommentReplyImplCopyWith<_$QCommentReplyImpl> get copyWith =>
      __$$QCommentReplyImplCopyWithImpl<_$QCommentReplyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QCommentReplyImplToJson(this);
  }
}

abstract class _QCommentReply implements QCommentReply {
  const factory _QCommentReply({
    @JsonKey(name: 'id', fromJson: _strFromJson) final String id,
    @JsonKey(name: 'parent_id', fromJson: _strFromJson) final String parentId,
    @JsonKey(fromJson: _strFromJson) final String content,
    @JsonKey(name: 'reply_time', fromJson: _strFromJson) final String replyTime,
    @JsonKey(name: 'user_id', fromJson: _strFromJson) final String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) final String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) final String userImage,
    @JsonKey(name: 'created_at', fromJson: _strFromJson) final String createdAt,
  }) = _$QCommentReplyImpl;

  factory _QCommentReply.fromJson(Map<String, dynamic> json) =
      _$QCommentReplyImpl.fromJson;

  @override
  @JsonKey(name: 'id', fromJson: _strFromJson)
  String get id;
  @override
  @JsonKey(name: 'parent_id', fromJson: _strFromJson)
  String get parentId;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get content;
  @override
  @JsonKey(name: 'reply_time', fromJson: _strFromJson)
  String get replyTime;
  @override
  @JsonKey(name: 'user_id', fromJson: _strFromJson)
  String get userId;
  @override
  @JsonKey(name: 'user_name', fromJson: _strFromJson)
  String get userName;
  @override
  @JsonKey(name: 'user_image', fromJson: _strFromJson)
  String get userImage;
  @override
  @JsonKey(name: 'created_at', fromJson: _strFromJson)
  String get createdAt;

  /// Create a copy of QCommentReply
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QCommentReplyImplCopyWith<_$QCommentReplyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_list_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChallengeListResponse _$ChallengeListResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ChallengeListResponse.fromJson(json);
}

/// @nodoc
mixin _$ChallengeListResponse {
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<ChallengeListData> get data => throw _privateConstructorUsedError;

  /// Serializes this ChallengeListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeListResponseCopyWith<ChallengeListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeListResponseCopyWith<$Res> {
  factory $ChallengeListResponseCopyWith(
    ChallengeListResponse value,
    $Res Function(ChallengeListResponse) then,
  ) = _$ChallengeListResponseCopyWithImpl<$Res, ChallengeListResponse>;
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<ChallengeListData> data,
  });
}

/// @nodoc
class _$ChallengeListResponseCopyWithImpl<
  $Res,
  $Val extends ChallengeListResponse
>
    implements $ChallengeListResponseCopyWith<$Res> {
  _$ChallengeListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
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
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeListData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeListResponseImplCopyWith<$Res>
    implements $ChallengeListResponseCopyWith<$Res> {
  factory _$$ChallengeListResponseImplCopyWith(
    _$ChallengeListResponseImpl value,
    $Res Function(_$ChallengeListResponseImpl) then,
  ) = __$$ChallengeListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<ChallengeListData> data,
  });
}

/// @nodoc
class __$$ChallengeListResponseImplCopyWithImpl<$Res>
    extends
        _$ChallengeListResponseCopyWithImpl<$Res, _$ChallengeListResponseImpl>
    implements _$$ChallengeListResponseImplCopyWith<$Res> {
  __$$ChallengeListResponseImplCopyWithImpl(
    _$ChallengeListResponseImpl _value,
    $Res Function(_$ChallengeListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _$ChallengeListResponseImpl(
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
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeListData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeListResponseImpl implements _ChallengeListResponse {
  const _$ChallengeListResponseImpl({
    this.code,
    this.status,
    this.message,
    final List<ChallengeListData> data = const [],
  }) : _data = data;

  factory _$ChallengeListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeListResponseImplFromJson(json);

  @override
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<ChallengeListData> _data;
  @override
  @JsonKey()
  List<ChallengeListData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ChallengeListResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeListResponseImpl &&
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

  /// Create a copy of ChallengeListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeListResponseImplCopyWith<_$ChallengeListResponseImpl>
  get copyWith =>
      __$$ChallengeListResponseImplCopyWithImpl<_$ChallengeListResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeListResponseImplToJson(this);
  }
}

abstract class _ChallengeListResponse implements ChallengeListResponse {
  const factory _ChallengeListResponse({
    final int? code,
    final String? status,
    final String? message,
    final List<ChallengeListData> data,
  }) = _$ChallengeListResponseImpl;

  factory _ChallengeListResponse.fromJson(Map<String, dynamic> json) =
      _$ChallengeListResponseImpl.fromJson;

  @override
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<ChallengeListData> get data;

  /// Create a copy of ChallengeListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeListResponseImplCopyWith<_$ChallengeListResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ChallengeListData _$ChallengeListDataFromJson(Map<String, dynamic> json) {
  return _ChallengeListData.fromJson(json);
}

/// @nodoc
mixin _$ChallengeListData {
  @JsonKey(name: 'type_id', fromJson: _parseSafeString)
  String? get typeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_name')
  String? get typeName => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  List<ChallengeItem> get challenges => throw _privateConstructorUsedError;

  /// Serializes this ChallengeListData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeListData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeListDataCopyWith<ChallengeListData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeListDataCopyWith<$Res> {
  factory $ChallengeListDataCopyWith(
    ChallengeListData value,
    $Res Function(ChallengeListData) then,
  ) = _$ChallengeListDataCopyWithImpl<$Res, ChallengeListData>;
  @useResult
  $Res call({
    @JsonKey(name: 'type_id', fromJson: _parseSafeString) String? typeId,
    @JsonKey(name: 'type_name') String? typeName,
    String? image,
    List<ChallengeItem> challenges,
  });
}

/// @nodoc
class _$ChallengeListDataCopyWithImpl<$Res, $Val extends ChallengeListData>
    implements $ChallengeListDataCopyWith<$Res> {
  _$ChallengeListDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeListData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? typeId = freezed,
    Object? typeName = freezed,
    Object? image = freezed,
    Object? challenges = null,
  }) {
    return _then(
      _value.copyWith(
            typeId: freezed == typeId
                ? _value.typeId
                : typeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            typeName: freezed == typeName
                ? _value.typeName
                : typeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            challenges: null == challenges
                ? _value.challenges
                : challenges // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeListDataImplCopyWith<$Res>
    implements $ChallengeListDataCopyWith<$Res> {
  factory _$$ChallengeListDataImplCopyWith(
    _$ChallengeListDataImpl value,
    $Res Function(_$ChallengeListDataImpl) then,
  ) = __$$ChallengeListDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'type_id', fromJson: _parseSafeString) String? typeId,
    @JsonKey(name: 'type_name') String? typeName,
    String? image,
    List<ChallengeItem> challenges,
  });
}

/// @nodoc
class __$$ChallengeListDataImplCopyWithImpl<$Res>
    extends _$ChallengeListDataCopyWithImpl<$Res, _$ChallengeListDataImpl>
    implements _$$ChallengeListDataImplCopyWith<$Res> {
  __$$ChallengeListDataImplCopyWithImpl(
    _$ChallengeListDataImpl _value,
    $Res Function(_$ChallengeListDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeListData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? typeId = freezed,
    Object? typeName = freezed,
    Object? image = freezed,
    Object? challenges = null,
  }) {
    return _then(
      _$ChallengeListDataImpl(
        typeId: freezed == typeId
            ? _value.typeId
            : typeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        typeName: freezed == typeName
            ? _value.typeName
            : typeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        challenges: null == challenges
            ? _value._challenges
            : challenges // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeItem>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeListDataImpl implements _ChallengeListData {
  const _$ChallengeListDataImpl({
    @JsonKey(name: 'type_id', fromJson: _parseSafeString) this.typeId,
    @JsonKey(name: 'type_name') this.typeName,
    this.image,
    final List<ChallengeItem> challenges = const [],
  }) : _challenges = challenges;

  factory _$ChallengeListDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeListDataImplFromJson(json);

  @override
  @JsonKey(name: 'type_id', fromJson: _parseSafeString)
  final String? typeId;
  @override
  @JsonKey(name: 'type_name')
  final String? typeName;
  @override
  final String? image;
  final List<ChallengeItem> _challenges;
  @override
  @JsonKey()
  List<ChallengeItem> get challenges {
    if (_challenges is EqualUnmodifiableListView) return _challenges;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_challenges);
  }

  @override
  String toString() {
    return 'ChallengeListData(typeId: $typeId, typeName: $typeName, image: $image, challenges: $challenges)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeListDataImpl &&
            (identical(other.typeId, typeId) || other.typeId == typeId) &&
            (identical(other.typeName, typeName) ||
                other.typeName == typeName) &&
            (identical(other.image, image) || other.image == image) &&
            const DeepCollectionEquality().equals(
              other._challenges,
              _challenges,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    typeId,
    typeName,
    image,
    const DeepCollectionEquality().hash(_challenges),
  );

  /// Create a copy of ChallengeListData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeListDataImplCopyWith<_$ChallengeListDataImpl> get copyWith =>
      __$$ChallengeListDataImplCopyWithImpl<_$ChallengeListDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeListDataImplToJson(this);
  }
}

abstract class _ChallengeListData implements ChallengeListData {
  const factory _ChallengeListData({
    @JsonKey(name: 'type_id', fromJson: _parseSafeString) final String? typeId,
    @JsonKey(name: 'type_name') final String? typeName,
    final String? image,
    final List<ChallengeItem> challenges,
  }) = _$ChallengeListDataImpl;

  factory _ChallengeListData.fromJson(Map<String, dynamic> json) =
      _$ChallengeListDataImpl.fromJson;

  @override
  @JsonKey(name: 'type_id', fromJson: _parseSafeString)
  String? get typeId;
  @override
  @JsonKey(name: 'type_name')
  String? get typeName;
  @override
  String? get image;
  @override
  List<ChallengeItem> get challenges;

  /// Create a copy of ChallengeListData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeListDataImplCopyWith<_$ChallengeListDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChallengeItem _$ChallengeItemFromJson(Map<String, dynamic> json) {
  return _ChallengeItem.fromJson(json);
}

/// @nodoc
mixin _$ChallengeItem {
  @JsonKey(fromJson: _parseSafeString)
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image')
  String? get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  String? get averageRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString)
  String? get challengeTypeId => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'edit_status')
  bool? get editStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  String? get reward => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  String? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String? get endDate => throw _privateConstructorUsedError;
  String? get duration => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString)
  String? get appliedUsersCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'live_status')
  String? get liveStatus => throw _privateConstructorUsedError;
  List<ChallengeDocument> get documents => throw _privateConstructorUsedError;

  /// Serializes this ChallengeItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeItemCopyWith<ChallengeItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeItemCopyWith<$Res> {
  factory $ChallengeItemCopyWith(
    ChallengeItem value,
    $Res Function(ChallengeItem) then,
  ) = _$ChallengeItemCopyWithImpl<$Res, ChallengeItem>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    String? averageRating,
    @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString)
    String? challengeTypeId,
    String? title,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'edit_status') bool? editStatus,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? duration,
    String? status,
    @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString)
    String? appliedUsersCount,
    @JsonKey(name: 'live_status') String? liveStatus,
    List<ChallengeDocument> documents,
  });
}

/// @nodoc
class _$ChallengeItemCopyWithImpl<$Res, $Val extends ChallengeItem>
    implements $ChallengeItemCopyWith<$Res> {
  _$ChallengeItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userImage = freezed,
    Object? averageRating = freezed,
    Object? challengeTypeId = freezed,
    Object? title = freezed,
    Object? appliedStatus = freezed,
    Object? editStatus = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? duration = freezed,
    Object? status = freezed,
    Object? appliedUsersCount = freezed,
    Object? liveStatus = freezed,
    Object? documents = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            userImage: freezed == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: freezed == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeTypeId: freezed == challengeTypeId
                ? _value.challengeTypeId
                : challengeTypeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            editStatus: freezed == editStatus
                ? _value.editStatus
                : editStatus // ignore: cast_nullable_to_non_nullable
                      as bool?,
            proposedProblemStatement: freezed == proposedProblemStatement
                ? _value.proposedProblemStatement
                : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            reward: freezed == reward
                ? _value.reward
                : reward // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            duration: freezed == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedUsersCount: freezed == appliedUsersCount
                ? _value.appliedUsersCount
                : appliedUsersCount // ignore: cast_nullable_to_non_nullable
                      as String?,
            liveStatus: freezed == liveStatus
                ? _value.liveStatus
                : liveStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeDocument>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeItemImplCopyWith<$Res>
    implements $ChallengeItemCopyWith<$Res> {
  factory _$$ChallengeItemImplCopyWith(
    _$ChallengeItemImpl value,
    $Res Function(_$ChallengeItemImpl) then,
  ) = __$$ChallengeItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    String? averageRating,
    @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString)
    String? challengeTypeId,
    String? title,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'edit_status') bool? editStatus,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? duration,
    String? status,
    @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString)
    String? appliedUsersCount,
    @JsonKey(name: 'live_status') String? liveStatus,
    List<ChallengeDocument> documents,
  });
}

/// @nodoc
class __$$ChallengeItemImplCopyWithImpl<$Res>
    extends _$ChallengeItemCopyWithImpl<$Res, _$ChallengeItemImpl>
    implements _$$ChallengeItemImplCopyWith<$Res> {
  __$$ChallengeItemImplCopyWithImpl(
    _$ChallengeItemImpl _value,
    $Res Function(_$ChallengeItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userImage = freezed,
    Object? averageRating = freezed,
    Object? challengeTypeId = freezed,
    Object? title = freezed,
    Object? appliedStatus = freezed,
    Object? editStatus = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? duration = freezed,
    Object? status = freezed,
    Object? appliedUsersCount = freezed,
    Object? liveStatus = freezed,
    Object? documents = null,
  }) {
    return _then(
      _$ChallengeItemImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        userImage: freezed == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: freezed == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeTypeId: freezed == challengeTypeId
            ? _value.challengeTypeId
            : challengeTypeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        editStatus: freezed == editStatus
            ? _value.editStatus
            : editStatus // ignore: cast_nullable_to_non_nullable
                  as bool?,
        proposedProblemStatement: freezed == proposedProblemStatement
            ? _value.proposedProblemStatement
            : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        reward: freezed == reward
            ? _value.reward
            : reward // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        duration: freezed == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedUsersCount: freezed == appliedUsersCount
            ? _value.appliedUsersCount
            : appliedUsersCount // ignore: cast_nullable_to_non_nullable
                  as String?,
        liveStatus: freezed == liveStatus
            ? _value.liveStatus
            : liveStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeDocument>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeItemImpl implements _ChallengeItem {
  const _$ChallengeItemImpl({
    @JsonKey(fromJson: _parseSafeString) this.id,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) this.userId,
    @JsonKey(name: 'user_name') this.userName,
    @JsonKey(name: 'user_image') this.userImage,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    this.averageRating,
    @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString)
    this.challengeTypeId,
    this.title,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    @JsonKey(name: 'edit_status') this.editStatus,
    @JsonKey(name: 'proposed_problem_statement') this.proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    this.reward,
    @JsonKey(name: 'start_date') this.startDate,
    @JsonKey(name: 'end_date') this.endDate,
    this.duration,
    this.status,
    @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString)
    this.appliedUsersCount,
    @JsonKey(name: 'live_status') this.liveStatus,
    final List<ChallengeDocument> documents = const [],
  }) : _documents = documents;

  factory _$ChallengeItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeItemImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? id;
  @override
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  final String? userId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'user_image')
  final String? userImage;
  @override
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  final String? averageRating;
  @override
  @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString)
  final String? challengeTypeId;
  @override
  final String? title;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  @override
  @JsonKey(name: 'edit_status')
  final bool? editStatus;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  final String? proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  final String? reward;
  @override
  @JsonKey(name: 'start_date')
  final String? startDate;
  @override
  @JsonKey(name: 'end_date')
  final String? endDate;
  @override
  final String? duration;
  @override
  final String? status;
  @override
  @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString)
  final String? appliedUsersCount;
  @override
  @JsonKey(name: 'live_status')
  final String? liveStatus;
  final List<ChallengeDocument> _documents;
  @override
  @JsonKey()
  List<ChallengeDocument> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  @override
  String toString() {
    return 'ChallengeItem(id: $id, userId: $userId, userName: $userName, userImage: $userImage, averageRating: $averageRating, challengeTypeId: $challengeTypeId, title: $title, appliedStatus: $appliedStatus, editStatus: $editStatus, proposedProblemStatement: $proposedProblemStatement, proposedProblemDescription: $proposedProblemDescription, reward: $reward, startDate: $startDate, endDate: $endDate, duration: $duration, status: $status, appliedUsersCount: $appliedUsersCount, liveStatus: $liveStatus, documents: $documents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.challengeTypeId, challengeTypeId) ||
                other.challengeTypeId == challengeTypeId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(
                  other.proposedProblemStatement,
                  proposedProblemStatement,
                ) ||
                other.proposedProblemStatement == proposedProblemStatement) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.reward, reward) || other.reward == reward) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.appliedUsersCount, appliedUsersCount) ||
                other.appliedUsersCount == appliedUsersCount) &&
            (identical(other.liveStatus, liveStatus) ||
                other.liveStatus == liveStatus) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    userId,
    userName,
    userImage,
    averageRating,
    challengeTypeId,
    title,
    appliedStatus,
    editStatus,
    proposedProblemStatement,
    proposedProblemDescription,
    reward,
    startDate,
    endDate,
    duration,
    status,
    appliedUsersCount,
    liveStatus,
    const DeepCollectionEquality().hash(_documents),
  ]);

  /// Create a copy of ChallengeItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeItemImplCopyWith<_$ChallengeItemImpl> get copyWith =>
      __$$ChallengeItemImplCopyWithImpl<_$ChallengeItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeItemImplToJson(this);
  }
}

abstract class _ChallengeItem implements ChallengeItem {
  const factory _ChallengeItem({
    @JsonKey(fromJson: _parseSafeString) final String? id,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) final String? userId,
    @JsonKey(name: 'user_name') final String? userName,
    @JsonKey(name: 'user_image') final String? userImage,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    final String? averageRating,
    @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString)
    final String? challengeTypeId,
    final String? title,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    @JsonKey(name: 'edit_status') final bool? editStatus,
    @JsonKey(name: 'proposed_problem_statement')
    final String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    final String? reward,
    @JsonKey(name: 'start_date') final String? startDate,
    @JsonKey(name: 'end_date') final String? endDate,
    final String? duration,
    final String? status,
    @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString)
    final String? appliedUsersCount,
    @JsonKey(name: 'live_status') final String? liveStatus,
    final List<ChallengeDocument> documents,
  }) = _$ChallengeItemImpl;

  factory _ChallengeItem.fromJson(Map<String, dynamic> json) =
      _$ChallengeItemImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get id;
  @override
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  String? get userId;
  @override
  @JsonKey(name: 'user_name')
  String? get userName;
  @override
  @JsonKey(name: 'user_image')
  String? get userImage;
  @override
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  String? get averageRating;
  @override
  @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString)
  String? get challengeTypeId;
  @override
  String? get title;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  @JsonKey(name: 'edit_status')
  bool? get editStatus;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  String? get reward;
  @override
  @JsonKey(name: 'start_date')
  String? get startDate;
  @override
  @JsonKey(name: 'end_date')
  String? get endDate;
  @override
  String? get duration;
  @override
  String? get status;
  @override
  @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString)
  String? get appliedUsersCount;
  @override
  @JsonKey(name: 'live_status')
  String? get liveStatus;
  @override
  List<ChallengeDocument> get documents;

  /// Create a copy of ChallengeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeItemImplCopyWith<_$ChallengeItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChallengeDocument _$ChallengeDocumentFromJson(Map<String, dynamic> json) {
  return _ChallengeDocument.fromJson(json);
}

/// @nodoc
mixin _$ChallengeDocument {
  @JsonKey(name: 'file_name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_url')
  String? get url => throw _privateConstructorUsedError;

  /// Serializes this ChallengeDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeDocumentCopyWith<ChallengeDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeDocumentCopyWith<$Res> {
  factory $ChallengeDocumentCopyWith(
    ChallengeDocument value,
    $Res Function(ChallengeDocument) then,
  ) = _$ChallengeDocumentCopyWithImpl<$Res, ChallengeDocument>;
  @useResult
  $Res call({
    @JsonKey(name: 'file_name') String? name,
    @JsonKey(name: 'file_url') String? url,
  });
}

/// @nodoc
class _$ChallengeDocumentCopyWithImpl<$Res, $Val extends ChallengeDocument>
    implements $ChallengeDocumentCopyWith<$Res> {
  _$ChallengeDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = freezed, Object? url = freezed}) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeDocumentImplCopyWith<$Res>
    implements $ChallengeDocumentCopyWith<$Res> {
  factory _$$ChallengeDocumentImplCopyWith(
    _$ChallengeDocumentImpl value,
    $Res Function(_$ChallengeDocumentImpl) then,
  ) = __$$ChallengeDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'file_name') String? name,
    @JsonKey(name: 'file_url') String? url,
  });
}

/// @nodoc
class __$$ChallengeDocumentImplCopyWithImpl<$Res>
    extends _$ChallengeDocumentCopyWithImpl<$Res, _$ChallengeDocumentImpl>
    implements _$$ChallengeDocumentImplCopyWith<$Res> {
  __$$ChallengeDocumentImplCopyWithImpl(
    _$ChallengeDocumentImpl _value,
    $Res Function(_$ChallengeDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = freezed, Object? url = freezed}) {
    return _then(
      _$ChallengeDocumentImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeDocumentImpl implements _ChallengeDocument {
  const _$ChallengeDocumentImpl({
    @JsonKey(name: 'file_name') this.name,
    @JsonKey(name: 'file_url') this.url,
  });

  factory _$ChallengeDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeDocumentImplFromJson(json);

  @override
  @JsonKey(name: 'file_name')
  final String? name;
  @override
  @JsonKey(name: 'file_url')
  final String? url;

  @override
  String toString() {
    return 'ChallengeDocument(name: $name, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeDocumentImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, url);

  /// Create a copy of ChallengeDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeDocumentImplCopyWith<_$ChallengeDocumentImpl> get copyWith =>
      __$$ChallengeDocumentImplCopyWithImpl<_$ChallengeDocumentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeDocumentImplToJson(this);
  }
}

abstract class _ChallengeDocument implements ChallengeDocument {
  const factory _ChallengeDocument({
    @JsonKey(name: 'file_name') final String? name,
    @JsonKey(name: 'file_url') final String? url,
  }) = _$ChallengeDocumentImpl;

  factory _ChallengeDocument.fromJson(Map<String, dynamic> json) =
      _$ChallengeDocumentImpl.fromJson;

  @override
  @JsonKey(name: 'file_name')
  String? get name;
  @override
  @JsonKey(name: 'file_url')
  String? get url;

  /// Create a copy of ChallengeDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeDocumentImplCopyWith<_$ChallengeDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

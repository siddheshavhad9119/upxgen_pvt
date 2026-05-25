// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChallengeResponse _$ChallengeResponseFromJson(Map<String, dynamic> json) {
  return _ChallengeResponse.fromJson(json);
}

/// @nodoc
mixin _$ChallengeResponse {
  @JsonKey(fromJson: _parseSafeInt)
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<ChallengeData> get data => throw _privateConstructorUsedError;

  /// Serializes this ChallengeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeResponseCopyWith<ChallengeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeResponseCopyWith<$Res> {
  factory $ChallengeResponseCopyWith(
    ChallengeResponse value,
    $Res Function(ChallengeResponse) then,
  ) = _$ChallengeResponseCopyWithImpl<$Res, ChallengeResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    List<ChallengeData> data,
  });
}

/// @nodoc
class _$ChallengeResponseCopyWithImpl<$Res, $Val extends ChallengeResponse>
    implements $ChallengeResponseCopyWith<$Res> {
  _$ChallengeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeResponse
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
                      as List<ChallengeData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeResponseImplCopyWith<$Res>
    implements $ChallengeResponseCopyWith<$Res> {
  factory _$$ChallengeResponseImplCopyWith(
    _$ChallengeResponseImpl value,
    $Res Function(_$ChallengeResponseImpl) then,
  ) = __$$ChallengeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    List<ChallengeData> data,
  });
}

/// @nodoc
class __$$ChallengeResponseImplCopyWithImpl<$Res>
    extends _$ChallengeResponseCopyWithImpl<$Res, _$ChallengeResponseImpl>
    implements _$$ChallengeResponseImplCopyWith<$Res> {
  __$$ChallengeResponseImplCopyWithImpl(
    _$ChallengeResponseImpl _value,
    $Res Function(_$ChallengeResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeResponse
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
      _$ChallengeResponseImpl(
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
                  as List<ChallengeData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeResponseImpl implements _ChallengeResponse {
  const _$ChallengeResponseImpl({
    @JsonKey(fromJson: _parseSafeInt) this.code,
    this.status,
    this.message,
    final List<ChallengeData> data = const [],
  }) : _data = data;

  factory _$ChallengeResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<ChallengeData> _data;
  @override
  @JsonKey()
  List<ChallengeData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ChallengeResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeResponseImpl &&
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

  /// Create a copy of ChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeResponseImplCopyWith<_$ChallengeResponseImpl> get copyWith =>
      __$$ChallengeResponseImplCopyWithImpl<_$ChallengeResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeResponseImplToJson(this);
  }
}

abstract class _ChallengeResponse implements ChallengeResponse {
  const factory _ChallengeResponse({
    @JsonKey(fromJson: _parseSafeInt) final int? code,
    final String? status,
    final String? message,
    final List<ChallengeData> data,
  }) = _$ChallengeResponseImpl;

  factory _ChallengeResponse.fromJson(Map<String, dynamic> json) =
      _$ChallengeResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<ChallengeData> get data;

  /// Create a copy of ChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeResponseImplCopyWith<_$ChallengeResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChallengeData _$ChallengeDataFromJson(Map<String, dynamic> json) {
  return _ChallengeData.fromJson(json);
}

/// @nodoc
mixin _$ChallengeData {
  @JsonKey(fromJson: _parseSafeString)
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_name')
  String? get typeName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;

  /// Serializes this ChallengeData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeDataCopyWith<ChallengeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeDataCopyWith<$Res> {
  factory $ChallengeDataCopyWith(
    ChallengeData value,
    $Res Function(ChallengeData) then,
  ) = _$ChallengeDataCopyWithImpl<$Res, ChallengeData>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(name: 'type_name') String? typeName,
    String? description,
    String? image,
  });
}

/// @nodoc
class _$ChallengeDataCopyWithImpl<$Res, $Val extends ChallengeData>
    implements $ChallengeDataCopyWith<$Res> {
  _$ChallengeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? typeName = freezed,
    Object? description = freezed,
    Object? image = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            typeName: freezed == typeName
                ? _value.typeName
                : typeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeDataImplCopyWith<$Res>
    implements $ChallengeDataCopyWith<$Res> {
  factory _$$ChallengeDataImplCopyWith(
    _$ChallengeDataImpl value,
    $Res Function(_$ChallengeDataImpl) then,
  ) = __$$ChallengeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(name: 'type_name') String? typeName,
    String? description,
    String? image,
  });
}

/// @nodoc
class __$$ChallengeDataImplCopyWithImpl<$Res>
    extends _$ChallengeDataCopyWithImpl<$Res, _$ChallengeDataImpl>
    implements _$$ChallengeDataImplCopyWith<$Res> {
  __$$ChallengeDataImplCopyWithImpl(
    _$ChallengeDataImpl _value,
    $Res Function(_$ChallengeDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? typeName = freezed,
    Object? description = freezed,
    Object? image = freezed,
  }) {
    return _then(
      _$ChallengeDataImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        typeName: freezed == typeName
            ? _value.typeName
            : typeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeDataImpl implements _ChallengeData {
  const _$ChallengeDataImpl({
    @JsonKey(fromJson: _parseSafeString) this.id,
    @JsonKey(name: 'type_name') this.typeName,
    this.description,
    this.image,
  });

  factory _$ChallengeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeDataImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? id;
  @override
  @JsonKey(name: 'type_name')
  final String? typeName;
  @override
  final String? description;
  @override
  final String? image;

  @override
  String toString() {
    return 'ChallengeData(id: $id, typeName: $typeName, description: $description, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.typeName, typeName) ||
                other.typeName == typeName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.image, image) || other.image == image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, typeName, description, image);

  /// Create a copy of ChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeDataImplCopyWith<_$ChallengeDataImpl> get copyWith =>
      __$$ChallengeDataImplCopyWithImpl<_$ChallengeDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeDataImplToJson(this);
  }
}

abstract class _ChallengeData implements ChallengeData {
  const factory _ChallengeData({
    @JsonKey(fromJson: _parseSafeString) final String? id,
    @JsonKey(name: 'type_name') final String? typeName,
    final String? description,
    final String? image,
  }) = _$ChallengeDataImpl;

  factory _ChallengeData.fromJson(Map<String, dynamic> json) =
      _$ChallengeDataImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get id;
  @override
  @JsonKey(name: 'type_name')
  String? get typeName;
  @override
  String? get description;
  @override
  String? get image;

  /// Create a copy of ChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeDataImplCopyWith<_$ChallengeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChallengeRequest _$ChallengeRequestFromJson(Map<String, dynamic> json) {
  return _ChallengeRequest.fromJson(json);
}

/// @nodoc
mixin _$ChallengeRequest {
  String get userId => throw _privateConstructorUsedError;
  String get challengeTypeId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get proposedProblemStatement => throw _privateConstructorUsedError;
  String get proposedProblemDescription => throw _privateConstructorUsedError;
  String get reward => throw _privateConstructorUsedError;
  String get startDate => throw _privateConstructorUsedError;
  String get endDate => throw _privateConstructorUsedError;
  String get duration => throw _privateConstructorUsedError;
  List<DocumentRequest> get documents => throw _privateConstructorUsedError;

  /// Serializes this ChallengeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeRequestCopyWith<ChallengeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeRequestCopyWith<$Res> {
  factory $ChallengeRequestCopyWith(
    ChallengeRequest value,
    $Res Function(ChallengeRequest) then,
  ) = _$ChallengeRequestCopyWithImpl<$Res, ChallengeRequest>;
  @useResult
  $Res call({
    String userId,
    String challengeTypeId,
    String title,
    String proposedProblemStatement,
    String proposedProblemDescription,
    String reward,
    String startDate,
    String endDate,
    String duration,
    List<DocumentRequest> documents,
  });
}

/// @nodoc
class _$ChallengeRequestCopyWithImpl<$Res, $Val extends ChallengeRequest>
    implements $ChallengeRequestCopyWith<$Res> {
  _$ChallengeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? challengeTypeId = null,
    Object? title = null,
    Object? proposedProblemStatement = null,
    Object? proposedProblemDescription = null,
    Object? reward = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? duration = null,
    Object? documents = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            challengeTypeId: null == challengeTypeId
                ? _value.challengeTypeId
                : challengeTypeId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            proposedProblemStatement: null == proposedProblemStatement
                ? _value.proposedProblemStatement
                : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                      as String,
            proposedProblemDescription: null == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String,
            reward: null == reward
                ? _value.reward
                : reward // ignore: cast_nullable_to_non_nullable
                      as String,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as String,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as String,
            duration: null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as String,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<DocumentRequest>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeRequestImplCopyWith<$Res>
    implements $ChallengeRequestCopyWith<$Res> {
  factory _$$ChallengeRequestImplCopyWith(
    _$ChallengeRequestImpl value,
    $Res Function(_$ChallengeRequestImpl) then,
  ) = __$$ChallengeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    String challengeTypeId,
    String title,
    String proposedProblemStatement,
    String proposedProblemDescription,
    String reward,
    String startDate,
    String endDate,
    String duration,
    List<DocumentRequest> documents,
  });
}

/// @nodoc
class __$$ChallengeRequestImplCopyWithImpl<$Res>
    extends _$ChallengeRequestCopyWithImpl<$Res, _$ChallengeRequestImpl>
    implements _$$ChallengeRequestImplCopyWith<$Res> {
  __$$ChallengeRequestImplCopyWithImpl(
    _$ChallengeRequestImpl _value,
    $Res Function(_$ChallengeRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? challengeTypeId = null,
    Object? title = null,
    Object? proposedProblemStatement = null,
    Object? proposedProblemDescription = null,
    Object? reward = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? duration = null,
    Object? documents = null,
  }) {
    return _then(
      _$ChallengeRequestImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        challengeTypeId: null == challengeTypeId
            ? _value.challengeTypeId
            : challengeTypeId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        proposedProblemStatement: null == proposedProblemStatement
            ? _value.proposedProblemStatement
            : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                  as String,
        proposedProblemDescription: null == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String,
        reward: null == reward
            ? _value.reward
            : reward // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as String,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as String,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<DocumentRequest>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeRequestImpl implements _ChallengeRequest {
  const _$ChallengeRequestImpl({
    required this.userId,
    required this.challengeTypeId,
    required this.title,
    required this.proposedProblemStatement,
    required this.proposedProblemDescription,
    required this.reward,
    required this.startDate,
    required this.endDate,
    required this.duration,
    final List<DocumentRequest> documents = const [],
  }) : _documents = documents;

  factory _$ChallengeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeRequestImplFromJson(json);

  @override
  final String userId;
  @override
  final String challengeTypeId;
  @override
  final String title;
  @override
  final String proposedProblemStatement;
  @override
  final String proposedProblemDescription;
  @override
  final String reward;
  @override
  final String startDate;
  @override
  final String endDate;
  @override
  final String duration;
  final List<DocumentRequest> _documents;
  @override
  @JsonKey()
  List<DocumentRequest> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  @override
  String toString() {
    return 'ChallengeRequest(userId: $userId, challengeTypeId: $challengeTypeId, title: $title, proposedProblemStatement: $proposedProblemStatement, proposedProblemDescription: $proposedProblemDescription, reward: $reward, startDate: $startDate, endDate: $endDate, duration: $duration, documents: $documents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeRequestImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.challengeTypeId, challengeTypeId) ||
                other.challengeTypeId == challengeTypeId) &&
            (identical(other.title, title) || other.title == title) &&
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
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    challengeTypeId,
    title,
    proposedProblemStatement,
    proposedProblemDescription,
    reward,
    startDate,
    endDate,
    duration,
    const DeepCollectionEquality().hash(_documents),
  );

  /// Create a copy of ChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeRequestImplCopyWith<_$ChallengeRequestImpl> get copyWith =>
      __$$ChallengeRequestImplCopyWithImpl<_$ChallengeRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeRequestImplToJson(this);
  }
}

abstract class _ChallengeRequest implements ChallengeRequest {
  const factory _ChallengeRequest({
    required final String userId,
    required final String challengeTypeId,
    required final String title,
    required final String proposedProblemStatement,
    required final String proposedProblemDescription,
    required final String reward,
    required final String startDate,
    required final String endDate,
    required final String duration,
    final List<DocumentRequest> documents,
  }) = _$ChallengeRequestImpl;

  factory _ChallengeRequest.fromJson(Map<String, dynamic> json) =
      _$ChallengeRequestImpl.fromJson;

  @override
  String get userId;
  @override
  String get challengeTypeId;
  @override
  String get title;
  @override
  String get proposedProblemStatement;
  @override
  String get proposedProblemDescription;
  @override
  String get reward;
  @override
  String get startDate;
  @override
  String get endDate;
  @override
  String get duration;
  @override
  List<DocumentRequest> get documents;

  /// Create a copy of ChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeRequestImplCopyWith<_$ChallengeRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EditChallengeRequest _$EditChallengeRequestFromJson(Map<String, dynamic> json) {
  return _EditChallengeRequest.fromJson(json);
}

/// @nodoc
mixin _$EditChallengeRequest {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get challengeTypeId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get proposedProblemStatement => throw _privateConstructorUsedError;
  String get proposedProblemDescription => throw _privateConstructorUsedError;
  String get reward => throw _privateConstructorUsedError;
  String get startDate => throw _privateConstructorUsedError;
  String get endDate => throw _privateConstructorUsedError;
  String get duration => throw _privateConstructorUsedError;
  List<DocumentRequest> get documents => throw _privateConstructorUsedError;

  /// Serializes this EditChallengeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EditChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EditChallengeRequestCopyWith<EditChallengeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditChallengeRequestCopyWith<$Res> {
  factory $EditChallengeRequestCopyWith(
    EditChallengeRequest value,
    $Res Function(EditChallengeRequest) then,
  ) = _$EditChallengeRequestCopyWithImpl<$Res, EditChallengeRequest>;
  @useResult
  $Res call({
    String id,
    String userId,
    String challengeTypeId,
    String title,
    String proposedProblemStatement,
    String proposedProblemDescription,
    String reward,
    String startDate,
    String endDate,
    String duration,
    List<DocumentRequest> documents,
  });
}

/// @nodoc
class _$EditChallengeRequestCopyWithImpl<
  $Res,
  $Val extends EditChallengeRequest
>
    implements $EditChallengeRequestCopyWith<$Res> {
  _$EditChallengeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EditChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? challengeTypeId = null,
    Object? title = null,
    Object? proposedProblemStatement = null,
    Object? proposedProblemDescription = null,
    Object? reward = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? duration = null,
    Object? documents = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            challengeTypeId: null == challengeTypeId
                ? _value.challengeTypeId
                : challengeTypeId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            proposedProblemStatement: null == proposedProblemStatement
                ? _value.proposedProblemStatement
                : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                      as String,
            proposedProblemDescription: null == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String,
            reward: null == reward
                ? _value.reward
                : reward // ignore: cast_nullable_to_non_nullable
                      as String,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as String,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as String,
            duration: null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as String,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<DocumentRequest>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EditChallengeRequestImplCopyWith<$Res>
    implements $EditChallengeRequestCopyWith<$Res> {
  factory _$$EditChallengeRequestImplCopyWith(
    _$EditChallengeRequestImpl value,
    $Res Function(_$EditChallengeRequestImpl) then,
  ) = __$$EditChallengeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String challengeTypeId,
    String title,
    String proposedProblemStatement,
    String proposedProblemDescription,
    String reward,
    String startDate,
    String endDate,
    String duration,
    List<DocumentRequest> documents,
  });
}

/// @nodoc
class __$$EditChallengeRequestImplCopyWithImpl<$Res>
    extends _$EditChallengeRequestCopyWithImpl<$Res, _$EditChallengeRequestImpl>
    implements _$$EditChallengeRequestImplCopyWith<$Res> {
  __$$EditChallengeRequestImplCopyWithImpl(
    _$EditChallengeRequestImpl _value,
    $Res Function(_$EditChallengeRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EditChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? challengeTypeId = null,
    Object? title = null,
    Object? proposedProblemStatement = null,
    Object? proposedProblemDescription = null,
    Object? reward = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? duration = null,
    Object? documents = null,
  }) {
    return _then(
      _$EditChallengeRequestImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        challengeTypeId: null == challengeTypeId
            ? _value.challengeTypeId
            : challengeTypeId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        proposedProblemStatement: null == proposedProblemStatement
            ? _value.proposedProblemStatement
            : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                  as String,
        proposedProblemDescription: null == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String,
        reward: null == reward
            ? _value.reward
            : reward // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as String,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as String,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<DocumentRequest>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EditChallengeRequestImpl implements _EditChallengeRequest {
  const _$EditChallengeRequestImpl({
    required this.id,
    required this.userId,
    required this.challengeTypeId,
    required this.title,
    required this.proposedProblemStatement,
    required this.proposedProblemDescription,
    required this.reward,
    required this.startDate,
    required this.endDate,
    required this.duration,
    final List<DocumentRequest> documents = const [],
  }) : _documents = documents;

  factory _$EditChallengeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$EditChallengeRequestImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String challengeTypeId;
  @override
  final String title;
  @override
  final String proposedProblemStatement;
  @override
  final String proposedProblemDescription;
  @override
  final String reward;
  @override
  final String startDate;
  @override
  final String endDate;
  @override
  final String duration;
  final List<DocumentRequest> _documents;
  @override
  @JsonKey()
  List<DocumentRequest> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  @override
  String toString() {
    return 'EditChallengeRequest(id: $id, userId: $userId, challengeTypeId: $challengeTypeId, title: $title, proposedProblemStatement: $proposedProblemStatement, proposedProblemDescription: $proposedProblemDescription, reward: $reward, startDate: $startDate, endDate: $endDate, duration: $duration, documents: $documents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditChallengeRequestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.challengeTypeId, challengeTypeId) ||
                other.challengeTypeId == challengeTypeId) &&
            (identical(other.title, title) || other.title == title) &&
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
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    challengeTypeId,
    title,
    proposedProblemStatement,
    proposedProblemDescription,
    reward,
    startDate,
    endDate,
    duration,
    const DeepCollectionEquality().hash(_documents),
  );

  /// Create a copy of EditChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EditChallengeRequestImplCopyWith<_$EditChallengeRequestImpl>
  get copyWith =>
      __$$EditChallengeRequestImplCopyWithImpl<_$EditChallengeRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EditChallengeRequestImplToJson(this);
  }
}

abstract class _EditChallengeRequest implements EditChallengeRequest {
  const factory _EditChallengeRequest({
    required final String id,
    required final String userId,
    required final String challengeTypeId,
    required final String title,
    required final String proposedProblemStatement,
    required final String proposedProblemDescription,
    required final String reward,
    required final String startDate,
    required final String endDate,
    required final String duration,
    final List<DocumentRequest> documents,
  }) = _$EditChallengeRequestImpl;

  factory _EditChallengeRequest.fromJson(Map<String, dynamic> json) =
      _$EditChallengeRequestImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get challengeTypeId;
  @override
  String get title;
  @override
  String get proposedProblemStatement;
  @override
  String get proposedProblemDescription;
  @override
  String get reward;
  @override
  String get startDate;
  @override
  String get endDate;
  @override
  String get duration;
  @override
  List<DocumentRequest> get documents;

  /// Create a copy of EditChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EditChallengeRequestImplCopyWith<_$EditChallengeRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ApplyChallengeRequest _$ApplyChallengeRequestFromJson(
  Map<String, dynamic> json,
) {
  return _ApplyChallengeRequest.fromJson(json);
}

/// @nodoc
mixin _$ApplyChallengeRequest {
  String get userId => throw _privateConstructorUsedError;
  String get challengeId => throw _privateConstructorUsedError;
  String get proposedProblemSolution => throw _privateConstructorUsedError;
  String get proposedProblemDescription => throw _privateConstructorUsedError;
  List<DocumentRequest> get documents => throw _privateConstructorUsedError;

  /// Serializes this ApplyChallengeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplyChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplyChallengeRequestCopyWith<ApplyChallengeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplyChallengeRequestCopyWith<$Res> {
  factory $ApplyChallengeRequestCopyWith(
    ApplyChallengeRequest value,
    $Res Function(ApplyChallengeRequest) then,
  ) = _$ApplyChallengeRequestCopyWithImpl<$Res, ApplyChallengeRequest>;
  @useResult
  $Res call({
    String userId,
    String challengeId,
    String proposedProblemSolution,
    String proposedProblemDescription,
    List<DocumentRequest> documents,
  });
}

/// @nodoc
class _$ApplyChallengeRequestCopyWithImpl<
  $Res,
  $Val extends ApplyChallengeRequest
>
    implements $ApplyChallengeRequestCopyWith<$Res> {
  _$ApplyChallengeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplyChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? challengeId = null,
    Object? proposedProblemSolution = null,
    Object? proposedProblemDescription = null,
    Object? documents = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            challengeId: null == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String,
            proposedProblemSolution: null == proposedProblemSolution
                ? _value.proposedProblemSolution
                : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                      as String,
            proposedProblemDescription: null == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<DocumentRequest>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplyChallengeRequestImplCopyWith<$Res>
    implements $ApplyChallengeRequestCopyWith<$Res> {
  factory _$$ApplyChallengeRequestImplCopyWith(
    _$ApplyChallengeRequestImpl value,
    $Res Function(_$ApplyChallengeRequestImpl) then,
  ) = __$$ApplyChallengeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    String challengeId,
    String proposedProblemSolution,
    String proposedProblemDescription,
    List<DocumentRequest> documents,
  });
}

/// @nodoc
class __$$ApplyChallengeRequestImplCopyWithImpl<$Res>
    extends
        _$ApplyChallengeRequestCopyWithImpl<$Res, _$ApplyChallengeRequestImpl>
    implements _$$ApplyChallengeRequestImplCopyWith<$Res> {
  __$$ApplyChallengeRequestImplCopyWithImpl(
    _$ApplyChallengeRequestImpl _value,
    $Res Function(_$ApplyChallengeRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplyChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? challengeId = null,
    Object? proposedProblemSolution = null,
    Object? proposedProblemDescription = null,
    Object? documents = null,
  }) {
    return _then(
      _$ApplyChallengeRequestImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        challengeId: null == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String,
        proposedProblemSolution: null == proposedProblemSolution
            ? _value.proposedProblemSolution
            : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                  as String,
        proposedProblemDescription: null == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<DocumentRequest>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplyChallengeRequestImpl implements _ApplyChallengeRequest {
  const _$ApplyChallengeRequestImpl({
    required this.userId,
    required this.challengeId,
    required this.proposedProblemSolution,
    required this.proposedProblemDescription,
    final List<DocumentRequest> documents = const [],
  }) : _documents = documents;

  factory _$ApplyChallengeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyChallengeRequestImplFromJson(json);

  @override
  final String userId;
  @override
  final String challengeId;
  @override
  final String proposedProblemSolution;
  @override
  final String proposedProblemDescription;
  final List<DocumentRequest> _documents;
  @override
  @JsonKey()
  List<DocumentRequest> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  @override
  String toString() {
    return 'ApplyChallengeRequest(userId: $userId, challengeId: $challengeId, proposedProblemSolution: $proposedProblemSolution, proposedProblemDescription: $proposedProblemDescription, documents: $documents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyChallengeRequestImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(
                  other.proposedProblemSolution,
                  proposedProblemSolution,
                ) ||
                other.proposedProblemSolution == proposedProblemSolution) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    challengeId,
    proposedProblemSolution,
    proposedProblemDescription,
    const DeepCollectionEquality().hash(_documents),
  );

  /// Create a copy of ApplyChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyChallengeRequestImplCopyWith<_$ApplyChallengeRequestImpl>
  get copyWith =>
      __$$ApplyChallengeRequestImplCopyWithImpl<_$ApplyChallengeRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplyChallengeRequestImplToJson(this);
  }
}

abstract class _ApplyChallengeRequest implements ApplyChallengeRequest {
  const factory _ApplyChallengeRequest({
    required final String userId,
    required final String challengeId,
    required final String proposedProblemSolution,
    required final String proposedProblemDescription,
    final List<DocumentRequest> documents,
  }) = _$ApplyChallengeRequestImpl;

  factory _ApplyChallengeRequest.fromJson(Map<String, dynamic> json) =
      _$ApplyChallengeRequestImpl.fromJson;

  @override
  String get userId;
  @override
  String get challengeId;
  @override
  String get proposedProblemSolution;
  @override
  String get proposedProblemDescription;
  @override
  List<DocumentRequest> get documents;

  /// Create a copy of ApplyChallengeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplyChallengeRequestImplCopyWith<_$ApplyChallengeRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

DocumentRequest _$DocumentRequestFromJson(Map<String, dynamic> json) {
  return _DocumentRequest.fromJson(json);
}

/// @nodoc
mixin _$DocumentRequest {
  String get fileName => throw _privateConstructorUsedError;
  String get base64File => throw _privateConstructorUsedError;

  /// Serializes this DocumentRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentRequestCopyWith<DocumentRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentRequestCopyWith<$Res> {
  factory $DocumentRequestCopyWith(
    DocumentRequest value,
    $Res Function(DocumentRequest) then,
  ) = _$DocumentRequestCopyWithImpl<$Res, DocumentRequest>;
  @useResult
  $Res call({String fileName, String base64File});
}

/// @nodoc
class _$DocumentRequestCopyWithImpl<$Res, $Val extends DocumentRequest>
    implements $DocumentRequestCopyWith<$Res> {
  _$DocumentRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? fileName = null, Object? base64File = null}) {
    return _then(
      _value.copyWith(
            fileName: null == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String,
            base64File: null == base64File
                ? _value.base64File
                : base64File // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DocumentRequestImplCopyWith<$Res>
    implements $DocumentRequestCopyWith<$Res> {
  factory _$$DocumentRequestImplCopyWith(
    _$DocumentRequestImpl value,
    $Res Function(_$DocumentRequestImpl) then,
  ) = __$$DocumentRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String fileName, String base64File});
}

/// @nodoc
class __$$DocumentRequestImplCopyWithImpl<$Res>
    extends _$DocumentRequestCopyWithImpl<$Res, _$DocumentRequestImpl>
    implements _$$DocumentRequestImplCopyWith<$Res> {
  __$$DocumentRequestImplCopyWithImpl(
    _$DocumentRequestImpl _value,
    $Res Function(_$DocumentRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DocumentRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? fileName = null, Object? base64File = null}) {
    return _then(
      _$DocumentRequestImpl(
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        base64File: null == base64File
            ? _value.base64File
            : base64File // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentRequestImpl implements _DocumentRequest {
  const _$DocumentRequestImpl({
    required this.fileName,
    required this.base64File,
  });

  factory _$DocumentRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentRequestImplFromJson(json);

  @override
  final String fileName;
  @override
  final String base64File;

  @override
  String toString() {
    return 'DocumentRequest(fileName: $fileName, base64File: $base64File)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentRequestImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.base64File, base64File) ||
                other.base64File == base64File));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fileName, base64File);

  /// Create a copy of DocumentRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentRequestImplCopyWith<_$DocumentRequestImpl> get copyWith =>
      __$$DocumentRequestImplCopyWithImpl<_$DocumentRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentRequestImplToJson(this);
  }
}

abstract class _DocumentRequest implements DocumentRequest {
  const factory _DocumentRequest({
    required final String fileName,
    required final String base64File,
  }) = _$DocumentRequestImpl;

  factory _DocumentRequest.fromJson(Map<String, dynamic> json) =
      _$DocumentRequestImpl.fromJson;

  @override
  String get fileName;
  @override
  String get base64File;

  /// Create a copy of DocumentRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentRequestImplCopyWith<_$DocumentRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocalDocument _$LocalDocumentFromJson(Map<String, dynamic> json) {
  return _LocalDocument.fromJson(json);
}

/// @nodoc
mixin _$LocalDocument {
  String get fileName => throw _privateConstructorUsedError;
  String get base64File => throw _privateConstructorUsedError;
  String get mimeType => throw _privateConstructorUsedError;

  /// Serializes this LocalDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocalDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocalDocumentCopyWith<LocalDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalDocumentCopyWith<$Res> {
  factory $LocalDocumentCopyWith(
    LocalDocument value,
    $Res Function(LocalDocument) then,
  ) = _$LocalDocumentCopyWithImpl<$Res, LocalDocument>;
  @useResult
  $Res call({String fileName, String base64File, String mimeType});
}

/// @nodoc
class _$LocalDocumentCopyWithImpl<$Res, $Val extends LocalDocument>
    implements $LocalDocumentCopyWith<$Res> {
  _$LocalDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocalDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? base64File = null,
    Object? mimeType = null,
  }) {
    return _then(
      _value.copyWith(
            fileName: null == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String,
            base64File: null == base64File
                ? _value.base64File
                : base64File // ignore: cast_nullable_to_non_nullable
                      as String,
            mimeType: null == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocalDocumentImplCopyWith<$Res>
    implements $LocalDocumentCopyWith<$Res> {
  factory _$$LocalDocumentImplCopyWith(
    _$LocalDocumentImpl value,
    $Res Function(_$LocalDocumentImpl) then,
  ) = __$$LocalDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String fileName, String base64File, String mimeType});
}

/// @nodoc
class __$$LocalDocumentImplCopyWithImpl<$Res>
    extends _$LocalDocumentCopyWithImpl<$Res, _$LocalDocumentImpl>
    implements _$$LocalDocumentImplCopyWith<$Res> {
  __$$LocalDocumentImplCopyWithImpl(
    _$LocalDocumentImpl _value,
    $Res Function(_$LocalDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocalDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? base64File = null,
    Object? mimeType = null,
  }) {
    return _then(
      _$LocalDocumentImpl(
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        base64File: null == base64File
            ? _value.base64File
            : base64File // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocalDocumentImpl implements _LocalDocument {
  const _$LocalDocumentImpl({
    required this.fileName,
    required this.base64File,
    required this.mimeType,
  });

  factory _$LocalDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalDocumentImplFromJson(json);

  @override
  final String fileName;
  @override
  final String base64File;
  @override
  final String mimeType;

  @override
  String toString() {
    return 'LocalDocument(fileName: $fileName, base64File: $base64File, mimeType: $mimeType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalDocumentImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.base64File, base64File) ||
                other.base64File == base64File) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fileName, base64File, mimeType);

  /// Create a copy of LocalDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalDocumentImplCopyWith<_$LocalDocumentImpl> get copyWith =>
      __$$LocalDocumentImplCopyWithImpl<_$LocalDocumentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalDocumentImplToJson(this);
  }
}

abstract class _LocalDocument implements LocalDocument {
  const factory _LocalDocument({
    required final String fileName,
    required final String base64File,
    required final String mimeType,
  }) = _$LocalDocumentImpl;

  factory _LocalDocument.fromJson(Map<String, dynamic> json) =
      _$LocalDocumentImpl.fromJson;

  @override
  String get fileName;
  @override
  String get base64File;
  @override
  String get mimeType;

  /// Create a copy of LocalDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocalDocumentImplCopyWith<_$LocalDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

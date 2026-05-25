// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_details_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChallengeDetailsResponse _$ChallengeDetailsResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ChallengeDetailsResponse.fromJson(json);
}

/// @nodoc
mixin _$ChallengeDetailsResponse {
  @JsonKey(fromJson: _parseSafeInt)
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<ChallengeDetailsData> get data => throw _privateConstructorUsedError;

  /// Serializes this ChallengeDetailsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeDetailsResponseCopyWith<ChallengeDetailsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeDetailsResponseCopyWith<$Res> {
  factory $ChallengeDetailsResponseCopyWith(
    ChallengeDetailsResponse value,
    $Res Function(ChallengeDetailsResponse) then,
  ) = _$ChallengeDetailsResponseCopyWithImpl<$Res, ChallengeDetailsResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    List<ChallengeDetailsData> data,
  });
}

/// @nodoc
class _$ChallengeDetailsResponseCopyWithImpl<
  $Res,
  $Val extends ChallengeDetailsResponse
>
    implements $ChallengeDetailsResponseCopyWith<$Res> {
  _$ChallengeDetailsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeDetailsResponse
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
                      as List<ChallengeDetailsData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeDetailsResponseImplCopyWith<$Res>
    implements $ChallengeDetailsResponseCopyWith<$Res> {
  factory _$$ChallengeDetailsResponseImplCopyWith(
    _$ChallengeDetailsResponseImpl value,
    $Res Function(_$ChallengeDetailsResponseImpl) then,
  ) = __$$ChallengeDetailsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    List<ChallengeDetailsData> data,
  });
}

/// @nodoc
class __$$ChallengeDetailsResponseImplCopyWithImpl<$Res>
    extends
        _$ChallengeDetailsResponseCopyWithImpl<
          $Res,
          _$ChallengeDetailsResponseImpl
        >
    implements _$$ChallengeDetailsResponseImplCopyWith<$Res> {
  __$$ChallengeDetailsResponseImplCopyWithImpl(
    _$ChallengeDetailsResponseImpl _value,
    $Res Function(_$ChallengeDetailsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeDetailsResponse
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
      _$ChallengeDetailsResponseImpl(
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
                  as List<ChallengeDetailsData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeDetailsResponseImpl implements _ChallengeDetailsResponse {
  const _$ChallengeDetailsResponseImpl({
    @JsonKey(fromJson: _parseSafeInt) this.code,
    this.status,
    this.message,
    final List<ChallengeDetailsData> data = const [],
  }) : _data = data;

  factory _$ChallengeDetailsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeDetailsResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<ChallengeDetailsData> _data;
  @override
  @JsonKey()
  List<ChallengeDetailsData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ChallengeDetailsResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeDetailsResponseImpl &&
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

  /// Create a copy of ChallengeDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeDetailsResponseImplCopyWith<_$ChallengeDetailsResponseImpl>
  get copyWith =>
      __$$ChallengeDetailsResponseImplCopyWithImpl<
        _$ChallengeDetailsResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeDetailsResponseImplToJson(this);
  }
}

abstract class _ChallengeDetailsResponse implements ChallengeDetailsResponse {
  const factory _ChallengeDetailsResponse({
    @JsonKey(fromJson: _parseSafeInt) final int? code,
    final String? status,
    final String? message,
    final List<ChallengeDetailsData> data,
  }) = _$ChallengeDetailsResponseImpl;

  factory _ChallengeDetailsResponse.fromJson(Map<String, dynamic> json) =
      _$ChallengeDetailsResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<ChallengeDetailsData> get data;

  /// Create a copy of ChallengeDetailsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeDetailsResponseImplCopyWith<_$ChallengeDetailsResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ChallengeDetailsData _$ChallengeDetailsDataFromJson(Map<String, dynamic> json) {
  return _ChallengeDetailsData.fromJson(json);
}

/// @nodoc
mixin _$ChallengeDetailsData {
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_type')
  ChallengeType? get challengeType => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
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
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  List<ChallengeDocumentDetail> get documents =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_users')
  List<AppliedUser> get appliedUsers => throw _privateConstructorUsedError;
  @JsonKey(name: 'posted_by')
  List<PostedBy> get postedBy => throw _privateConstructorUsedError;

  /// Serializes this ChallengeDetailsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeDetailsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeDetailsDataCopyWith<ChallengeDetailsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeDetailsDataCopyWith<$Res> {
  factory $ChallengeDetailsDataCopyWith(
    ChallengeDetailsData value,
    $Res Function(ChallengeDetailsData) then,
  ) = _$ChallengeDetailsDataCopyWithImpl<$Res, ChallengeDetailsData>;
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    String? challengeId,
    @JsonKey(name: 'challenge_type') ChallengeType? challengeType,
    String? title,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? duration,
    String? status,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    List<ChallengeDocumentDetail> documents,
    @JsonKey(name: 'applied_users') List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') List<PostedBy> postedBy,
  });

  $ChallengeTypeCopyWith<$Res>? get challengeType;
}

/// @nodoc
class _$ChallengeDetailsDataCopyWithImpl<
  $Res,
  $Val extends ChallengeDetailsData
>
    implements $ChallengeDetailsDataCopyWith<$Res> {
  _$ChallengeDetailsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeDetailsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeType = freezed,
    Object? title = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? duration = freezed,
    Object? status = freezed,
    Object? appliedStatus = freezed,
    Object? documents = null,
    Object? appliedUsers = null,
    Object? postedBy = null,
  }) {
    return _then(
      _value.copyWith(
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeType: freezed == challengeType
                ? _value.challengeType
                : challengeType // ignore: cast_nullable_to_non_nullable
                      as ChallengeType?,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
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
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeDocumentDetail>,
            appliedUsers: null == appliedUsers
                ? _value.appliedUsers
                : appliedUsers // ignore: cast_nullable_to_non_nullable
                      as List<AppliedUser>,
            postedBy: null == postedBy
                ? _value.postedBy
                : postedBy // ignore: cast_nullable_to_non_nullable
                      as List<PostedBy>,
          )
          as $Val,
    );
  }

  /// Create a copy of ChallengeDetailsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChallengeTypeCopyWith<$Res>? get challengeType {
    if (_value.challengeType == null) {
      return null;
    }

    return $ChallengeTypeCopyWith<$Res>(_value.challengeType!, (value) {
      return _then(_value.copyWith(challengeType: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChallengeDetailsDataImplCopyWith<$Res>
    implements $ChallengeDetailsDataCopyWith<$Res> {
  factory _$$ChallengeDetailsDataImplCopyWith(
    _$ChallengeDetailsDataImpl value,
    $Res Function(_$ChallengeDetailsDataImpl) then,
  ) = __$$ChallengeDetailsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    String? challengeId,
    @JsonKey(name: 'challenge_type') ChallengeType? challengeType,
    String? title,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? duration,
    String? status,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    List<ChallengeDocumentDetail> documents,
    @JsonKey(name: 'applied_users') List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') List<PostedBy> postedBy,
  });

  @override
  $ChallengeTypeCopyWith<$Res>? get challengeType;
}

/// @nodoc
class __$$ChallengeDetailsDataImplCopyWithImpl<$Res>
    extends _$ChallengeDetailsDataCopyWithImpl<$Res, _$ChallengeDetailsDataImpl>
    implements _$$ChallengeDetailsDataImplCopyWith<$Res> {
  __$$ChallengeDetailsDataImplCopyWithImpl(
    _$ChallengeDetailsDataImpl _value,
    $Res Function(_$ChallengeDetailsDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeDetailsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeType = freezed,
    Object? title = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? duration = freezed,
    Object? status = freezed,
    Object? appliedStatus = freezed,
    Object? documents = null,
    Object? appliedUsers = null,
    Object? postedBy = null,
  }) {
    return _then(
      _$ChallengeDetailsDataImpl(
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeType: freezed == challengeType
            ? _value.challengeType
            : challengeType // ignore: cast_nullable_to_non_nullable
                  as ChallengeType?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeDocumentDetail>,
        appliedUsers: null == appliedUsers
            ? _value._appliedUsers
            : appliedUsers // ignore: cast_nullable_to_non_nullable
                  as List<AppliedUser>,
        postedBy: null == postedBy
            ? _value._postedBy
            : postedBy // ignore: cast_nullable_to_non_nullable
                  as List<PostedBy>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeDetailsDataImpl implements _ChallengeDetailsData {
  const _$ChallengeDetailsDataImpl({
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString) this.challengeId,
    @JsonKey(name: 'challenge_type') this.challengeType,
    this.title,
    @JsonKey(name: 'proposed_problem_statement') this.proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    this.reward,
    @JsonKey(name: 'start_date') this.startDate,
    @JsonKey(name: 'end_date') this.endDate,
    this.duration,
    this.status,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    final List<ChallengeDocumentDetail> documents = const [],
    @JsonKey(name: 'applied_users')
    final List<AppliedUser> appliedUsers = const [],
    @JsonKey(name: 'posted_by') final List<PostedBy> postedBy = const [],
  }) : _documents = documents,
       _appliedUsers = appliedUsers,
       _postedBy = postedBy;

  factory _$ChallengeDetailsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeDetailsDataImplFromJson(json);

  @override
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  final String? challengeId;
  @override
  @JsonKey(name: 'challenge_type')
  final ChallengeType? challengeType;
  @override
  final String? title;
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
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  final List<ChallengeDocumentDetail> _documents;
  @override
  @JsonKey()
  List<ChallengeDocumentDetail> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  final List<AppliedUser> _appliedUsers;
  @override
  @JsonKey(name: 'applied_users')
  List<AppliedUser> get appliedUsers {
    if (_appliedUsers is EqualUnmodifiableListView) return _appliedUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appliedUsers);
  }

  final List<PostedBy> _postedBy;
  @override
  @JsonKey(name: 'posted_by')
  List<PostedBy> get postedBy {
    if (_postedBy is EqualUnmodifiableListView) return _postedBy;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_postedBy);
  }

  @override
  String toString() {
    return 'ChallengeDetailsData(challengeId: $challengeId, challengeType: $challengeType, title: $title, proposedProblemStatement: $proposedProblemStatement, proposedProblemDescription: $proposedProblemDescription, reward: $reward, startDate: $startDate, endDate: $endDate, duration: $duration, status: $status, appliedStatus: $appliedStatus, documents: $documents, appliedUsers: $appliedUsers, postedBy: $postedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeDetailsDataImpl &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.challengeType, challengeType) ||
                other.challengeType == challengeType) &&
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
            (identical(other.status, status) || other.status == status) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ) &&
            const DeepCollectionEquality().equals(
              other._appliedUsers,
              _appliedUsers,
            ) &&
            const DeepCollectionEquality().equals(other._postedBy, _postedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    challengeId,
    challengeType,
    title,
    proposedProblemStatement,
    proposedProblemDescription,
    reward,
    startDate,
    endDate,
    duration,
    status,
    appliedStatus,
    const DeepCollectionEquality().hash(_documents),
    const DeepCollectionEquality().hash(_appliedUsers),
    const DeepCollectionEquality().hash(_postedBy),
  );

  /// Create a copy of ChallengeDetailsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeDetailsDataImplCopyWith<_$ChallengeDetailsDataImpl>
  get copyWith =>
      __$$ChallengeDetailsDataImplCopyWithImpl<_$ChallengeDetailsDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeDetailsDataImplToJson(this);
  }
}

abstract class _ChallengeDetailsData implements ChallengeDetailsData {
  const factory _ChallengeDetailsData({
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    final String? challengeId,
    @JsonKey(name: 'challenge_type') final ChallengeType? challengeType,
    final String? title,
    @JsonKey(name: 'proposed_problem_statement')
    final String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    final String? reward,
    @JsonKey(name: 'start_date') final String? startDate,
    @JsonKey(name: 'end_date') final String? endDate,
    final String? duration,
    final String? status,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    final List<ChallengeDocumentDetail> documents,
    @JsonKey(name: 'applied_users') final List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') final List<PostedBy> postedBy,
  }) = _$ChallengeDetailsDataImpl;

  factory _ChallengeDetailsData.fromJson(Map<String, dynamic> json) =
      _$ChallengeDetailsDataImpl.fromJson;

  @override
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  String? get challengeId;
  @override
  @JsonKey(name: 'challenge_type')
  ChallengeType? get challengeType;
  @override
  String? get title;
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
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  List<ChallengeDocumentDetail> get documents;
  @override
  @JsonKey(name: 'applied_users')
  List<AppliedUser> get appliedUsers;
  @override
  @JsonKey(name: 'posted_by')
  List<PostedBy> get postedBy;

  /// Create a copy of ChallengeDetailsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeDetailsDataImplCopyWith<_$ChallengeDetailsDataImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ChallengeType _$ChallengeTypeFromJson(Map<String, dynamic> json) {
  return _ChallengeType.fromJson(json);
}

/// @nodoc
mixin _$ChallengeType {
  @JsonKey(fromJson: _parseSafeInt)
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;

  /// Serializes this ChallengeType to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeTypeCopyWith<ChallengeType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeTypeCopyWith<$Res> {
  factory $ChallengeTypeCopyWith(
    ChallengeType value,
    $Res Function(ChallengeType) then,
  ) = _$ChallengeTypeCopyWithImpl<$Res, ChallengeType>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? id,
    String? name,
    String? image,
  });
}

/// @nodoc
class _$ChallengeTypeCopyWithImpl<$Res, $Val extends ChallengeType>
    implements $ChallengeTypeCopyWith<$Res> {
  _$ChallengeTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? image = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ChallengeTypeImplCopyWith<$Res>
    implements $ChallengeTypeCopyWith<$Res> {
  factory _$$ChallengeTypeImplCopyWith(
    _$ChallengeTypeImpl value,
    $Res Function(_$ChallengeTypeImpl) then,
  ) = __$$ChallengeTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? id,
    String? name,
    String? image,
  });
}

/// @nodoc
class __$$ChallengeTypeImplCopyWithImpl<$Res>
    extends _$ChallengeTypeCopyWithImpl<$Res, _$ChallengeTypeImpl>
    implements _$$ChallengeTypeImplCopyWith<$Res> {
  __$$ChallengeTypeImplCopyWithImpl(
    _$ChallengeTypeImpl _value,
    $Res Function(_$ChallengeTypeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? image = freezed,
  }) {
    return _then(
      _$ChallengeTypeImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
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
class _$ChallengeTypeImpl implements _ChallengeType {
  const _$ChallengeTypeImpl({
    @JsonKey(fromJson: _parseSafeInt) this.id,
    this.name,
    this.image,
  });

  factory _$ChallengeTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeTypeImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? id;
  @override
  final String? name;
  @override
  final String? image;

  @override
  String toString() {
    return 'ChallengeType(id: $id, name: $name, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.image, image) || other.image == image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, image);

  /// Create a copy of ChallengeType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeTypeImplCopyWith<_$ChallengeTypeImpl> get copyWith =>
      __$$ChallengeTypeImplCopyWithImpl<_$ChallengeTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeTypeImplToJson(this);
  }
}

abstract class _ChallengeType implements ChallengeType {
  const factory _ChallengeType({
    @JsonKey(fromJson: _parseSafeInt) final int? id,
    final String? name,
    final String? image,
  }) = _$ChallengeTypeImpl;

  factory _ChallengeType.fromJson(Map<String, dynamic> json) =
      _$ChallengeTypeImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get id;
  @override
  String? get name;
  @override
  String? get image;

  /// Create a copy of ChallengeType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeTypeImplCopyWith<_$ChallengeTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChallengeDocumentDetail _$ChallengeDocumentDetailFromJson(
  Map<String, dynamic> json,
) {
  return _ChallengeDocumentDetail.fromJson(json);
}

/// @nodoc
mixin _$ChallengeDocumentDetail {
  @JsonKey(name: 'document_id', fromJson: _parseSafeString)
  String? get documentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_name')
  String? get fileName => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_url')
  String? get fileUrl => throw _privateConstructorUsedError;

  /// Serializes this ChallengeDocumentDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeDocumentDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeDocumentDetailCopyWith<ChallengeDocumentDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeDocumentDetailCopyWith<$Res> {
  factory $ChallengeDocumentDetailCopyWith(
    ChallengeDocumentDetail value,
    $Res Function(ChallengeDocumentDetail) then,
  ) = _$ChallengeDocumentDetailCopyWithImpl<$Res, ChallengeDocumentDetail>;
  @useResult
  $Res call({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString)
    String? documentId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class _$ChallengeDocumentDetailCopyWithImpl<
  $Res,
  $Val extends ChallengeDocumentDetail
>
    implements $ChallengeDocumentDetailCopyWith<$Res> {
  _$ChallengeDocumentDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeDocumentDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            documentId: freezed == documentId
                ? _value.documentId
                : documentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileName: freezed == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileUrl: freezed == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeDocumentDetailImplCopyWith<$Res>
    implements $ChallengeDocumentDetailCopyWith<$Res> {
  factory _$$ChallengeDocumentDetailImplCopyWith(
    _$ChallengeDocumentDetailImpl value,
    $Res Function(_$ChallengeDocumentDetailImpl) then,
  ) = __$$ChallengeDocumentDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString)
    String? documentId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class __$$ChallengeDocumentDetailImplCopyWithImpl<$Res>
    extends
        _$ChallengeDocumentDetailCopyWithImpl<
          $Res,
          _$ChallengeDocumentDetailImpl
        >
    implements _$$ChallengeDocumentDetailImplCopyWith<$Res> {
  __$$ChallengeDocumentDetailImplCopyWithImpl(
    _$ChallengeDocumentDetailImpl _value,
    $Res Function(_$ChallengeDocumentDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeDocumentDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _$ChallengeDocumentDetailImpl(
        documentId: freezed == documentId
            ? _value.documentId
            : documentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileName: freezed == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileUrl: freezed == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeDocumentDetailImpl implements _ChallengeDocumentDetail {
  const _$ChallengeDocumentDetailImpl({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString) this.documentId,
    @JsonKey(name: 'file_name') this.fileName,
    @JsonKey(name: 'file_url') this.fileUrl,
  });

  factory _$ChallengeDocumentDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeDocumentDetailImplFromJson(json);

  @override
  @JsonKey(name: 'document_id', fromJson: _parseSafeString)
  final String? documentId;
  @override
  @JsonKey(name: 'file_name')
  final String? fileName;
  @override
  @JsonKey(name: 'file_url')
  final String? fileUrl;

  @override
  String toString() {
    return 'ChallengeDocumentDetail(documentId: $documentId, fileName: $fileName, fileUrl: $fileUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeDocumentDetailImpl &&
            (identical(other.documentId, documentId) ||
                other.documentId == documentId) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, documentId, fileName, fileUrl);

  /// Create a copy of ChallengeDocumentDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeDocumentDetailImplCopyWith<_$ChallengeDocumentDetailImpl>
  get copyWith =>
      __$$ChallengeDocumentDetailImplCopyWithImpl<
        _$ChallengeDocumentDetailImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeDocumentDetailImplToJson(this);
  }
}

abstract class _ChallengeDocumentDetail implements ChallengeDocumentDetail {
  const factory _ChallengeDocumentDetail({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString)
    final String? documentId,
    @JsonKey(name: 'file_name') final String? fileName,
    @JsonKey(name: 'file_url') final String? fileUrl,
  }) = _$ChallengeDocumentDetailImpl;

  factory _ChallengeDocumentDetail.fromJson(Map<String, dynamic> json) =
      _$ChallengeDocumentDetailImpl.fromJson;

  @override
  @JsonKey(name: 'document_id', fromJson: _parseSafeString)
  String? get documentId;
  @override
  @JsonKey(name: 'file_name')
  String? get fileName;
  @override
  @JsonKey(name: 'file_url')
  String? get fileUrl;

  /// Create a copy of ChallengeDocumentDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeDocumentDetailImplCopyWith<_$ChallengeDocumentDetailImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AppliedUser _$AppliedUserFromJson(Map<String, dynamic> json) {
  return _AppliedUser.fromJson(json);
}

/// @nodoc
mixin _$AppliedUser {
  @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
  String? get applyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
  String? get applicantUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_email')
  String? get userEmail => throw _privateConstructorUsedError;
  String? get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_mobile', fromJson: _parseSafeString)
  String? get userMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image')
  String? get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_date')
  String? get applyDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'accepted_date')
  String? get acceptedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_documents')
  List<ApplicantDocument> get appliedDocuments =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_documents')
  List<ApplicantDocument> get applicantDocuments =>
      throw _privateConstructorUsedError;

  /// Serializes this AppliedUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppliedUserCopyWith<AppliedUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppliedUserCopyWith<$Res> {
  factory $AppliedUserCopyWith(
    AppliedUser value,
    $Res Function(AppliedUser) then,
  ) = _$AppliedUserCopyWithImpl<$Res, AppliedUser>;
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) String? applyId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    String? applicantUserId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    String? challengeId,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    String? designation,
    @JsonKey(name: 'user_mobile', fromJson: _parseSafeString)
    String? userMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'accepted_date') String? acceptedDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_documents')
    List<ApplicantDocument> appliedDocuments,
    @JsonKey(name: 'applicant_documents')
    List<ApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class _$AppliedUserCopyWithImpl<$Res, $Val extends AppliedUser>
    implements $AppliedUserCopyWith<$Res> {
  _$AppliedUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? applicantUserId = freezed,
    Object? challengeId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userEmail = freezed,
    Object? designation = freezed,
    Object? userMobile = freezed,
    Object? userImage = freezed,
    Object? applyDate = freezed,
    Object? appliedStatus = freezed,
    Object? acceptedDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedDocuments = null,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _value.copyWith(
            applyId: freezed == applyId
                ? _value.applyId
                : applyId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantUserId: freezed == applicantUserId
                ? _value.applicantUserId
                : applicantUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            userEmail: freezed == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            designation: freezed == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String?,
            userMobile: freezed == userMobile
                ? _value.userMobile
                : userMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            userImage: freezed == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDate: freezed == applyDate
                ? _value.applyDate
                : applyDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            acceptedDate: freezed == acceptedDate
                ? _value.acceptedDate
                : acceptedDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemSolution: freezed == proposedProblemSolution
                ? _value.proposedProblemSolution
                : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedDocuments: null == appliedDocuments
                ? _value.appliedDocuments
                : appliedDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ApplicantDocument>,
            applicantDocuments: null == applicantDocuments
                ? _value.applicantDocuments
                : applicantDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ApplicantDocument>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppliedUserImplCopyWith<$Res>
    implements $AppliedUserCopyWith<$Res> {
  factory _$$AppliedUserImplCopyWith(
    _$AppliedUserImpl value,
    $Res Function(_$AppliedUserImpl) then,
  ) = __$$AppliedUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) String? applyId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    String? applicantUserId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    String? challengeId,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    String? designation,
    @JsonKey(name: 'user_mobile', fromJson: _parseSafeString)
    String? userMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'accepted_date') String? acceptedDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_documents')
    List<ApplicantDocument> appliedDocuments,
    @JsonKey(name: 'applicant_documents')
    List<ApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class __$$AppliedUserImplCopyWithImpl<$Res>
    extends _$AppliedUserCopyWithImpl<$Res, _$AppliedUserImpl>
    implements _$$AppliedUserImplCopyWith<$Res> {
  __$$AppliedUserImplCopyWithImpl(
    _$AppliedUserImpl _value,
    $Res Function(_$AppliedUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? applicantUserId = freezed,
    Object? challengeId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userEmail = freezed,
    Object? designation = freezed,
    Object? userMobile = freezed,
    Object? userImage = freezed,
    Object? applyDate = freezed,
    Object? appliedStatus = freezed,
    Object? acceptedDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedDocuments = null,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _$AppliedUserImpl(
        applyId: freezed == applyId
            ? _value.applyId
            : applyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantUserId: freezed == applicantUserId
            ? _value.applicantUserId
            : applicantUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        userEmail: freezed == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        designation: freezed == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String?,
        userMobile: freezed == userMobile
            ? _value.userMobile
            : userMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        userImage: freezed == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDate: freezed == applyDate
            ? _value.applyDate
            : applyDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        acceptedDate: freezed == acceptedDate
            ? _value.acceptedDate
            : acceptedDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemSolution: freezed == proposedProblemSolution
            ? _value.proposedProblemSolution
            : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedDocuments: null == appliedDocuments
            ? _value._appliedDocuments
            : appliedDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ApplicantDocument>,
        applicantDocuments: null == applicantDocuments
            ? _value._applicantDocuments
            : applicantDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ApplicantDocument>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppliedUserImpl implements _AppliedUser {
  const _$AppliedUserImpl({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) this.applyId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    this.applicantUserId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString) this.challengeId,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) this.userId,
    @JsonKey(name: 'user_name') this.userName,
    @JsonKey(name: 'user_email') this.userEmail,
    this.designation,
    @JsonKey(name: 'user_mobile', fromJson: _parseSafeString) this.userMobile,
    @JsonKey(name: 'user_image') this.userImage,
    @JsonKey(name: 'apply_date') this.applyDate,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    @JsonKey(name: 'accepted_date') this.acceptedDate,
    @JsonKey(name: 'proposed_problem_solution') this.proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    @JsonKey(name: 'applied_documents')
    final List<ApplicantDocument> appliedDocuments = const [],
    @JsonKey(name: 'applicant_documents')
    final List<ApplicantDocument> applicantDocuments = const [],
  }) : _appliedDocuments = appliedDocuments,
       _applicantDocuments = applicantDocuments;

  factory _$AppliedUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppliedUserImplFromJson(json);

  @override
  @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
  final String? applyId;
  @override
  @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
  final String? applicantUserId;
  @override
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  final String? challengeId;
  @override
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  final String? userId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'user_email')
  final String? userEmail;
  @override
  final String? designation;
  @override
  @JsonKey(name: 'user_mobile', fromJson: _parseSafeString)
  final String? userMobile;
  @override
  @JsonKey(name: 'user_image')
  final String? userImage;
  @override
  @JsonKey(name: 'apply_date')
  final String? applyDate;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  @override
  @JsonKey(name: 'accepted_date')
  final String? acceptedDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  final String? proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  final List<ApplicantDocument> _appliedDocuments;
  @override
  @JsonKey(name: 'applied_documents')
  List<ApplicantDocument> get appliedDocuments {
    if (_appliedDocuments is EqualUnmodifiableListView)
      return _appliedDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appliedDocuments);
  }

  final List<ApplicantDocument> _applicantDocuments;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ApplicantDocument> get applicantDocuments {
    if (_applicantDocuments is EqualUnmodifiableListView)
      return _applicantDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicantDocuments);
  }

  @override
  String toString() {
    return 'AppliedUser(applyId: $applyId, applicantUserId: $applicantUserId, challengeId: $challengeId, userId: $userId, userName: $userName, userEmail: $userEmail, designation: $designation, userMobile: $userMobile, userImage: $userImage, applyDate: $applyDate, appliedStatus: $appliedStatus, acceptedDate: $acceptedDate, proposedProblemSolution: $proposedProblemSolution, proposedProblemDescription: $proposedProblemDescription, appliedDocuments: $appliedDocuments, applicantDocuments: $applicantDocuments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppliedUserImpl &&
            (identical(other.applyId, applyId) || other.applyId == applyId) &&
            (identical(other.applicantUserId, applicantUserId) ||
                other.applicantUserId == applicantUserId) &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.userMobile, userMobile) ||
                other.userMobile == userMobile) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.applyDate, applyDate) ||
                other.applyDate == applyDate) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            (identical(other.acceptedDate, acceptedDate) ||
                other.acceptedDate == acceptedDate) &&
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
              other._appliedDocuments,
              _appliedDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._applicantDocuments,
              _applicantDocuments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    applyId,
    applicantUserId,
    challengeId,
    userId,
    userName,
    userEmail,
    designation,
    userMobile,
    userImage,
    applyDate,
    appliedStatus,
    acceptedDate,
    proposedProblemSolution,
    proposedProblemDescription,
    const DeepCollectionEquality().hash(_appliedDocuments),
    const DeepCollectionEquality().hash(_applicantDocuments),
  );

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppliedUserImplCopyWith<_$AppliedUserImpl> get copyWith =>
      __$$AppliedUserImplCopyWithImpl<_$AppliedUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppliedUserImplToJson(this);
  }
}

abstract class _AppliedUser implements AppliedUser {
  const factory _AppliedUser({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
    final String? applyId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    final String? applicantUserId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    final String? challengeId,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) final String? userId,
    @JsonKey(name: 'user_name') final String? userName,
    @JsonKey(name: 'user_email') final String? userEmail,
    final String? designation,
    @JsonKey(name: 'user_mobile', fromJson: _parseSafeString)
    final String? userMobile,
    @JsonKey(name: 'user_image') final String? userImage,
    @JsonKey(name: 'apply_date') final String? applyDate,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    @JsonKey(name: 'accepted_date') final String? acceptedDate,
    @JsonKey(name: 'proposed_problem_solution')
    final String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    @JsonKey(name: 'applied_documents')
    final List<ApplicantDocument> appliedDocuments,
    @JsonKey(name: 'applicant_documents')
    final List<ApplicantDocument> applicantDocuments,
  }) = _$AppliedUserImpl;

  factory _AppliedUser.fromJson(Map<String, dynamic> json) =
      _$AppliedUserImpl.fromJson;

  @override
  @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
  String? get applyId;
  @override
  @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
  String? get applicantUserId;
  @override
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  String? get challengeId;
  @override
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  String? get userId;
  @override
  @JsonKey(name: 'user_name')
  String? get userName;
  @override
  @JsonKey(name: 'user_email')
  String? get userEmail;
  @override
  String? get designation;
  @override
  @JsonKey(name: 'user_mobile', fromJson: _parseSafeString)
  String? get userMobile;
  @override
  @JsonKey(name: 'user_image')
  String? get userImage;
  @override
  @JsonKey(name: 'apply_date')
  String? get applyDate;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  @JsonKey(name: 'accepted_date')
  String? get acceptedDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_documents')
  List<ApplicantDocument> get appliedDocuments;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ApplicantDocument> get applicantDocuments;

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppliedUserImplCopyWith<_$AppliedUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostedBy _$PostedByFromJson(Map<String, dynamic> json) {
  return _PostedBy.fromJson(json);
}

/// @nodoc
mixin _$PostedBy {
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  String? get userId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get mobile => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  String? get averageRating => throw _privateConstructorUsedError;

  /// Serializes this PostedBy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PostedBy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PostedByCopyWith<PostedBy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostedByCopyWith<$Res> {
  factory $PostedByCopyWith(PostedBy value, $Res Function(PostedBy) then) =
      _$PostedByCopyWithImpl<$Res, PostedBy>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    String? name,
    String? email,
    String? mobile,
    String? image,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    String? averageRating,
  });
}

/// @nodoc
class _$PostedByCopyWithImpl<$Res, $Val extends PostedBy>
    implements $PostedByCopyWith<$Res> {
  _$PostedByCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostedBy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? mobile = freezed,
    Object? image = freezed,
    Object? averageRating = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            mobile: freezed == mobile
                ? _value.mobile
                : mobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: freezed == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PostedByImplCopyWith<$Res>
    implements $PostedByCopyWith<$Res> {
  factory _$$PostedByImplCopyWith(
    _$PostedByImpl value,
    $Res Function(_$PostedByImpl) then,
  ) = __$$PostedByImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    String? name,
    String? email,
    String? mobile,
    String? image,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    String? averageRating,
  });
}

/// @nodoc
class __$$PostedByImplCopyWithImpl<$Res>
    extends _$PostedByCopyWithImpl<$Res, _$PostedByImpl>
    implements _$$PostedByImplCopyWith<$Res> {
  __$$PostedByImplCopyWithImpl(
    _$PostedByImpl _value,
    $Res Function(_$PostedByImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PostedBy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? mobile = freezed,
    Object? image = freezed,
    Object? averageRating = freezed,
  }) {
    return _then(
      _$PostedByImpl(
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        mobile: freezed == mobile
            ? _value.mobile
            : mobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: freezed == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PostedByImpl implements _PostedBy {
  const _$PostedByImpl({
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) this.userId,
    this.name,
    this.email,
    this.mobile,
    this.image,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    this.averageRating,
  });

  factory _$PostedByImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostedByImplFromJson(json);

  @override
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  final String? userId;
  @override
  final String? name;
  @override
  final String? email;
  @override
  final String? mobile;
  @override
  final String? image;
  @override
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  final String? averageRating;

  @override
  String toString() {
    return 'PostedBy(userId: $userId, name: $name, email: $email, mobile: $mobile, image: $image, averageRating: $averageRating)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostedByImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.mobile, mobile) || other.mobile == mobile) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    name,
    email,
    mobile,
    image,
    averageRating,
  );

  /// Create a copy of PostedBy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PostedByImplCopyWith<_$PostedByImpl> get copyWith =>
      __$$PostedByImplCopyWithImpl<_$PostedByImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostedByImplToJson(this);
  }
}

abstract class _PostedBy implements PostedBy {
  const factory _PostedBy({
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) final String? userId,
    final String? name,
    final String? email,
    final String? mobile,
    final String? image,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    final String? averageRating,
  }) = _$PostedByImpl;

  factory _PostedBy.fromJson(Map<String, dynamic> json) =
      _$PostedByImpl.fromJson;

  @override
  @JsonKey(name: 'user_id', fromJson: _parseSafeString)
  String? get userId;
  @override
  String? get name;
  @override
  String? get email;
  @override
  String? get mobile;
  @override
  String? get image;
  @override
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  String? get averageRating;

  /// Create a copy of PostedBy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PostedByImplCopyWith<_$PostedByImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplicantResponse _$ApplicantResponseFromJson(Map<String, dynamic> json) {
  return _ApplicantResponse.fromJson(json);
}

/// @nodoc
mixin _$ApplicantResponse {
  @JsonKey(fromJson: _parseSafeInt)
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<ApplicantData> get data => throw _privateConstructorUsedError;

  /// Serializes this ApplicantResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplicantResponseCopyWith<ApplicantResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantResponseCopyWith<$Res> {
  factory $ApplicantResponseCopyWith(
    ApplicantResponse value,
    $Res Function(ApplicantResponse) then,
  ) = _$ApplicantResponseCopyWithImpl<$Res, ApplicantResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    List<ApplicantData> data,
  });
}

/// @nodoc
class _$ApplicantResponseCopyWithImpl<$Res, $Val extends ApplicantResponse>
    implements $ApplicantResponseCopyWith<$Res> {
  _$ApplicantResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplicantResponse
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
                      as List<ApplicantData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplicantResponseImplCopyWith<$Res>
    implements $ApplicantResponseCopyWith<$Res> {
  factory _$$ApplicantResponseImplCopyWith(
    _$ApplicantResponseImpl value,
    $Res Function(_$ApplicantResponseImpl) then,
  ) = __$$ApplicantResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    List<ApplicantData> data,
  });
}

/// @nodoc
class __$$ApplicantResponseImplCopyWithImpl<$Res>
    extends _$ApplicantResponseCopyWithImpl<$Res, _$ApplicantResponseImpl>
    implements _$$ApplicantResponseImplCopyWith<$Res> {
  __$$ApplicantResponseImplCopyWithImpl(
    _$ApplicantResponseImpl _value,
    $Res Function(_$ApplicantResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplicantResponse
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
      _$ApplicantResponseImpl(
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
                  as List<ApplicantData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantResponseImpl implements _ApplicantResponse {
  const _$ApplicantResponseImpl({
    @JsonKey(fromJson: _parseSafeInt) this.code,
    this.status,
    this.message,
    final List<ApplicantData> data = const [],
  }) : _data = data;

  factory _$ApplicantResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<ApplicantData> _data;
  @override
  @JsonKey()
  List<ApplicantData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ApplicantResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantResponseImpl &&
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

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantResponseImplCopyWith<_$ApplicantResponseImpl> get copyWith =>
      __$$ApplicantResponseImplCopyWithImpl<_$ApplicantResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantResponseImplToJson(this);
  }
}

abstract class _ApplicantResponse implements ApplicantResponse {
  const factory _ApplicantResponse({
    @JsonKey(fromJson: _parseSafeInt) final int? code,
    final String? status,
    final String? message,
    final List<ApplicantData> data,
  }) = _$ApplicantResponseImpl;

  factory _ApplicantResponse.fromJson(Map<String, dynamic> json) =
      _$ApplicantResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<ApplicantData> get data;

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplicantResponseImplCopyWith<_$ApplicantResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplicantData _$ApplicantDataFromJson(Map<String, dynamic> json) {
  return _ApplicantData.fromJson(json);
}

/// @nodoc
mixin _$ApplicantData {
  @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
  String? get applyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
  String? get applicantUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_name')
  String? get applicantName => throw _privateConstructorUsedError;
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  String? get averageRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString)
  String? get applicantMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image')
  String? get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_profile_image')
  String? get applicantProfileImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_date')
  String? get applyDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_documents')
  List<ApplicantDocument> get applicantDocuments =>
      throw _privateConstructorUsedError;

  /// Serializes this ApplicantData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplicantDataCopyWith<ApplicantData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantDataCopyWith<$Res> {
  factory $ApplicantDataCopyWith(
    ApplicantData value,
    $Res Function(ApplicantData) then,
  ) = _$ApplicantDataCopyWithImpl<$Res, ApplicantData>;
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) String? applyId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    String? challengeId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    String? averageRating,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString)
    String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    List<ApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class _$ApplicantDataCopyWithImpl<$Res, $Val extends ApplicantData>
    implements $ApplicantDataCopyWith<$Res> {
  _$ApplicantDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? averageRating = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applicantProfileImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _value.copyWith(
            applyId: freezed == applyId
                ? _value.applyId
                : applyId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantUserId: freezed == applicantUserId
                ? _value.applicantUserId
                : applicantUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantName: freezed == applicantName
                ? _value.applicantName
                : applicantName // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: freezed == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantEmail: freezed == applicantEmail
                ? _value.applicantEmail
                : applicantEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantMobile: freezed == applicantMobile
                ? _value.applicantMobile
                : applicantMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            userImage: freezed == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantProfileImage: freezed == applicantProfileImage
                ? _value.applicantProfileImage
                : applicantProfileImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDate: freezed == applyDate
                ? _value.applyDate
                : applyDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemSolution: freezed == proposedProblemSolution
                ? _value.proposedProblemSolution
                : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantDocuments: null == applicantDocuments
                ? _value.applicantDocuments
                : applicantDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ApplicantDocument>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplicantDataImplCopyWith<$Res>
    implements $ApplicantDataCopyWith<$Res> {
  factory _$$ApplicantDataImplCopyWith(
    _$ApplicantDataImpl value,
    $Res Function(_$ApplicantDataImpl) then,
  ) = __$$ApplicantDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) String? applyId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    String? challengeId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    String? averageRating,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString)
    String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    List<ApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class __$$ApplicantDataImplCopyWithImpl<$Res>
    extends _$ApplicantDataCopyWithImpl<$Res, _$ApplicantDataImpl>
    implements _$$ApplicantDataImplCopyWith<$Res> {
  __$$ApplicantDataImplCopyWithImpl(
    _$ApplicantDataImpl _value,
    $Res Function(_$ApplicantDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? averageRating = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applicantProfileImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _$ApplicantDataImpl(
        applyId: freezed == applyId
            ? _value.applyId
            : applyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantUserId: freezed == applicantUserId
            ? _value.applicantUserId
            : applicantUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantName: freezed == applicantName
            ? _value.applicantName
            : applicantName // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: freezed == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantEmail: freezed == applicantEmail
            ? _value.applicantEmail
            : applicantEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantMobile: freezed == applicantMobile
            ? _value.applicantMobile
            : applicantMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        userImage: freezed == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantProfileImage: freezed == applicantProfileImage
            ? _value.applicantProfileImage
            : applicantProfileImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDate: freezed == applyDate
            ? _value.applyDate
            : applyDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemSolution: freezed == proposedProblemSolution
            ? _value.proposedProblemSolution
            : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantDocuments: null == applicantDocuments
            ? _value._applicantDocuments
            : applicantDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ApplicantDocument>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantDataImpl implements _ApplicantData {
  const _$ApplicantDataImpl({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) this.applyId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString) this.challengeId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    this.applicantUserId,
    @JsonKey(name: 'applicant_name') this.applicantName,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    this.averageRating,
    @JsonKey(name: 'applicant_email') this.applicantEmail,
    @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString)
    this.applicantMobile,
    @JsonKey(name: 'user_image') this.userImage,
    @JsonKey(name: 'applicant_profile_image') this.applicantProfileImage,
    @JsonKey(name: 'apply_date') this.applyDate,
    @JsonKey(name: 'proposed_problem_solution') this.proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    @JsonKey(name: 'applicant_documents')
    final List<ApplicantDocument> applicantDocuments = const [],
  }) : _applicantDocuments = applicantDocuments;

  factory _$ApplicantDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantDataImplFromJson(json);

  @override
  @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
  final String? applyId;
  @override
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  final String? challengeId;
  @override
  @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
  final String? applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  final String? applicantName;
  @override
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  final String? averageRating;
  @override
  @JsonKey(name: 'applicant_email')
  final String? applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString)
  final String? applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  final String? userImage;
  @override
  @JsonKey(name: 'applicant_profile_image')
  final String? applicantProfileImage;
  @override
  @JsonKey(name: 'apply_date')
  final String? applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  final String? proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  final List<ApplicantDocument> _applicantDocuments;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ApplicantDocument> get applicantDocuments {
    if (_applicantDocuments is EqualUnmodifiableListView)
      return _applicantDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicantDocuments);
  }

  @override
  String toString() {
    return 'ApplicantData(applyId: $applyId, challengeId: $challengeId, applicantUserId: $applicantUserId, applicantName: $applicantName, averageRating: $averageRating, applicantEmail: $applicantEmail, applicantMobile: $applicantMobile, userImage: $userImage, applicantProfileImage: $applicantProfileImage, applyDate: $applyDate, proposedProblemSolution: $proposedProblemSolution, proposedProblemDescription: $proposedProblemDescription, appliedStatus: $appliedStatus, applicantDocuments: $applicantDocuments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantDataImpl &&
            (identical(other.applyId, applyId) || other.applyId == applyId) &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.applicantUserId, applicantUserId) ||
                other.applicantUserId == applicantUserId) &&
            (identical(other.applicantName, applicantName) ||
                other.applicantName == applicantName) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.applicantEmail, applicantEmail) ||
                other.applicantEmail == applicantEmail) &&
            (identical(other.applicantMobile, applicantMobile) ||
                other.applicantMobile == applicantMobile) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.applicantProfileImage, applicantProfileImage) ||
                other.applicantProfileImage == applicantProfileImage) &&
            (identical(other.applyDate, applyDate) ||
                other.applyDate == applyDate) &&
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
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            const DeepCollectionEquality().equals(
              other._applicantDocuments,
              _applicantDocuments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    applyId,
    challengeId,
    applicantUserId,
    applicantName,
    averageRating,
    applicantEmail,
    applicantMobile,
    userImage,
    applicantProfileImage,
    applyDate,
    proposedProblemSolution,
    proposedProblemDescription,
    appliedStatus,
    const DeepCollectionEquality().hash(_applicantDocuments),
  );

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantDataImplCopyWith<_$ApplicantDataImpl> get copyWith =>
      __$$ApplicantDataImplCopyWithImpl<_$ApplicantDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantDataImplToJson(this);
  }
}

abstract class _ApplicantData implements ApplicantData {
  const factory _ApplicantData({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
    final String? applyId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
    final String? challengeId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
    final String? applicantUserId,
    @JsonKey(name: 'applicant_name') final String? applicantName,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
    final String? averageRating,
    @JsonKey(name: 'applicant_email') final String? applicantEmail,
    @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString)
    final String? applicantMobile,
    @JsonKey(name: 'user_image') final String? userImage,
    @JsonKey(name: 'applicant_profile_image')
    final String? applicantProfileImage,
    @JsonKey(name: 'apply_date') final String? applyDate,
    @JsonKey(name: 'proposed_problem_solution')
    final String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    final List<ApplicantDocument> applicantDocuments,
  }) = _$ApplicantDataImpl;

  factory _ApplicantData.fromJson(Map<String, dynamic> json) =
      _$ApplicantDataImpl.fromJson;

  @override
  @JsonKey(name: 'apply_id', fromJson: _parseSafeString)
  String? get applyId;
  @override
  @JsonKey(name: 'challenge_id', fromJson: _parseSafeString)
  String? get challengeId;
  @override
  @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString)
  String? get applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  String? get applicantName;
  @override
  @JsonKey(name: 'average_rating', fromJson: _parseSafeString)
  String? get averageRating;
  @override
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString)
  String? get applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  String? get userImage;
  @override
  @JsonKey(name: 'applicant_profile_image')
  String? get applicantProfileImage;
  @override
  @JsonKey(name: 'apply_date')
  String? get applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ApplicantDocument> get applicantDocuments;

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplicantDataImplCopyWith<_$ApplicantDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplicantDocument _$ApplicantDocumentFromJson(Map<String, dynamic> json) {
  return _ApplicantDocument.fromJson(json);
}

/// @nodoc
mixin _$ApplicantDocument {
  @JsonKey(name: 'document_id', fromJson: _parseSafeString)
  String? get docId => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_name')
  String? get fileName => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_url')
  String? get fileUrl => throw _privateConstructorUsedError;

  /// Serializes this ApplicantDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplicantDocumentCopyWith<ApplicantDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantDocumentCopyWith<$Res> {
  factory $ApplicantDocumentCopyWith(
    ApplicantDocument value,
    $Res Function(ApplicantDocument) then,
  ) = _$ApplicantDocumentCopyWithImpl<$Res, ApplicantDocument>;
  @useResult
  $Res call({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString) String? docId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class _$ApplicantDocumentCopyWithImpl<$Res, $Val extends ApplicantDocument>
    implements $ApplicantDocumentCopyWith<$Res> {
  _$ApplicantDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            docId: freezed == docId
                ? _value.docId
                : docId // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileName: freezed == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileUrl: freezed == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplicantDocumentImplCopyWith<$Res>
    implements $ApplicantDocumentCopyWith<$Res> {
  factory _$$ApplicantDocumentImplCopyWith(
    _$ApplicantDocumentImpl value,
    $Res Function(_$ApplicantDocumentImpl) then,
  ) = __$$ApplicantDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString) String? docId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class __$$ApplicantDocumentImplCopyWithImpl<$Res>
    extends _$ApplicantDocumentCopyWithImpl<$Res, _$ApplicantDocumentImpl>
    implements _$$ApplicantDocumentImplCopyWith<$Res> {
  __$$ApplicantDocumentImplCopyWithImpl(
    _$ApplicantDocumentImpl _value,
    $Res Function(_$ApplicantDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _$ApplicantDocumentImpl(
        docId: freezed == docId
            ? _value.docId
            : docId // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileName: freezed == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileUrl: freezed == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantDocumentImpl implements _ApplicantDocument {
  const _$ApplicantDocumentImpl({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString) this.docId,
    @JsonKey(name: 'file_name') this.fileName,
    @JsonKey(name: 'file_url') this.fileUrl,
  });

  factory _$ApplicantDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantDocumentImplFromJson(json);

  @override
  @JsonKey(name: 'document_id', fromJson: _parseSafeString)
  final String? docId;
  @override
  @JsonKey(name: 'file_name')
  final String? fileName;
  @override
  @JsonKey(name: 'file_url')
  final String? fileUrl;

  @override
  String toString() {
    return 'ApplicantDocument(docId: $docId, fileName: $fileName, fileUrl: $fileUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantDocumentImpl &&
            (identical(other.docId, docId) || other.docId == docId) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, docId, fileName, fileUrl);

  /// Create a copy of ApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantDocumentImplCopyWith<_$ApplicantDocumentImpl> get copyWith =>
      __$$ApplicantDocumentImplCopyWithImpl<_$ApplicantDocumentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantDocumentImplToJson(this);
  }
}

abstract class _ApplicantDocument implements ApplicantDocument {
  const factory _ApplicantDocument({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString)
    final String? docId,
    @JsonKey(name: 'file_name') final String? fileName,
    @JsonKey(name: 'file_url') final String? fileUrl,
  }) = _$ApplicantDocumentImpl;

  factory _ApplicantDocument.fromJson(Map<String, dynamic> json) =
      _$ApplicantDocumentImpl.fromJson;

  @override
  @JsonKey(name: 'document_id', fromJson: _parseSafeString)
  String? get docId;
  @override
  @JsonKey(name: 'file_name')
  String? get fileName;
  @override
  @JsonKey(name: 'file_url')
  String? get fileUrl;

  /// Create a copy of ApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplicantDocumentImplCopyWith<_$ApplicantDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

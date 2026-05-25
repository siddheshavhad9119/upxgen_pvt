// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_home_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MentorHomeResponse _$MentorHomeResponseFromJson(Map<String, dynamic> json) {
  return _MentorHomeResponse.fromJson(json);
}

/// @nodoc
mixin _$MentorHomeResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<MentorHomeMainData> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this MentorHomeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MentorHomeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MentorHomeResponseCopyWith<MentorHomeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MentorHomeResponseCopyWith<$Res> {
  factory $MentorHomeResponseCopyWith(
    MentorHomeResponse value,
    $Res Function(MentorHomeResponse) then,
  ) = _$MentorHomeResponseCopyWithImpl<$Res, MentorHomeResponse>;
  @useResult
  $Res call({
    int code,
    String status,
    List<MentorHomeMainData> data,
    String message,
  });
}

/// @nodoc
class _$MentorHomeResponseCopyWithImpl<$Res, $Val extends MentorHomeResponse>
    implements $MentorHomeResponseCopyWith<$Res> {
  _$MentorHomeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MentorHomeResponse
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
                      as List<MentorHomeMainData>,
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
abstract class _$$MentorHomeResponseImplCopyWith<$Res>
    implements $MentorHomeResponseCopyWith<$Res> {
  factory _$$MentorHomeResponseImplCopyWith(
    _$MentorHomeResponseImpl value,
    $Res Function(_$MentorHomeResponseImpl) then,
  ) = __$$MentorHomeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int code,
    String status,
    List<MentorHomeMainData> data,
    String message,
  });
}

/// @nodoc
class __$$MentorHomeResponseImplCopyWithImpl<$Res>
    extends _$MentorHomeResponseCopyWithImpl<$Res, _$MentorHomeResponseImpl>
    implements _$$MentorHomeResponseImplCopyWith<$Res> {
  __$$MentorHomeResponseImplCopyWithImpl(
    _$MentorHomeResponseImpl _value,
    $Res Function(_$MentorHomeResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MentorHomeResponse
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
      _$MentorHomeResponseImpl(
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
                  as List<MentorHomeMainData>,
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
class _$MentorHomeResponseImpl implements _MentorHomeResponse {
  const _$MentorHomeResponseImpl({
    this.code = 0,
    this.status = '',
    final List<MentorHomeMainData> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$MentorHomeResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MentorHomeResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<MentorHomeMainData> _data;
  @override
  @JsonKey()
  List<MentorHomeMainData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'MentorHomeResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MentorHomeResponseImpl &&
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

  /// Create a copy of MentorHomeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MentorHomeResponseImplCopyWith<_$MentorHomeResponseImpl> get copyWith =>
      __$$MentorHomeResponseImplCopyWithImpl<_$MentorHomeResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MentorHomeResponseImplToJson(this);
  }
}

abstract class _MentorHomeResponse implements MentorHomeResponse {
  const factory _MentorHomeResponse({
    final int code,
    final String status,
    final List<MentorHomeMainData> data,
    final String message,
  }) = _$MentorHomeResponseImpl;

  factory _MentorHomeResponse.fromJson(Map<String, dynamic> json) =
      _$MentorHomeResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<MentorHomeMainData> get data;
  @override
  String get message;

  /// Create a copy of MentorHomeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MentorHomeResponseImplCopyWith<_$MentorHomeResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MentorHomeMainData _$MentorHomeMainDataFromJson(Map<String, dynamic> json) {
  return _MentorHomeMainData.fromJson(json);
}

/// @nodoc
mixin _$MentorHomeMainData {
  String get available_job_status => throw _privateConstructorUsedError;
  String get got_job_status => throw _privateConstructorUsedError;
  String get community_status => throw _privateConstructorUsedError;
  List<SectionData> get section_data => throw _privateConstructorUsedError;
  List<JobListData> get job_list_data => throw _privateConstructorUsedError;
  List<GotJobData> get got_job_requests_data =>
      throw _privateConstructorUsedError;
  List<SkillData> get skills_data => throw _privateConstructorUsedError;
  List<AdsData> get ads_data => throw _privateConstructorUsedError;
  List<ReelsData> get reels_data => throw _privateConstructorUsedError;
  List<QuizData> get quiz_data => throw _privateConstructorUsedError;
  List<ELearnData> get e_learn_data => throw _privateConstructorUsedError;
  List<CommunityData> get community_data => throw _privateConstructorUsedError;
  List<ChallenegeTypeData> get challenge_types_data =>
      throw _privateConstructorUsedError; // typo preserved from Kotlin
  List<MenteesData> get mentor_data =>
      throw _privateConstructorUsedError; // MenteesData — connected mentees
  List<MentorData> get new_mentor_data => throw _privateConstructorUsedError;

  /// Serializes this MentorHomeMainData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MentorHomeMainData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MentorHomeMainDataCopyWith<MentorHomeMainData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MentorHomeMainDataCopyWith<$Res> {
  factory $MentorHomeMainDataCopyWith(
    MentorHomeMainData value,
    $Res Function(MentorHomeMainData) then,
  ) = _$MentorHomeMainDataCopyWithImpl<$Res, MentorHomeMainData>;
  @useResult
  $Res call({
    String available_job_status,
    String got_job_status,
    String community_status,
    List<SectionData> section_data,
    List<JobListData> job_list_data,
    List<GotJobData> got_job_requests_data,
    List<SkillData> skills_data,
    List<AdsData> ads_data,
    List<ReelsData> reels_data,
    List<QuizData> quiz_data,
    List<ELearnData> e_learn_data,
    List<CommunityData> community_data,
    List<ChallenegeTypeData> challenge_types_data,
    List<MenteesData> mentor_data,
    List<MentorData> new_mentor_data,
  });
}

/// @nodoc
class _$MentorHomeMainDataCopyWithImpl<$Res, $Val extends MentorHomeMainData>
    implements $MentorHomeMainDataCopyWith<$Res> {
  _$MentorHomeMainDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MentorHomeMainData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? available_job_status = null,
    Object? got_job_status = null,
    Object? community_status = null,
    Object? section_data = null,
    Object? job_list_data = null,
    Object? got_job_requests_data = null,
    Object? skills_data = null,
    Object? ads_data = null,
    Object? reels_data = null,
    Object? quiz_data = null,
    Object? e_learn_data = null,
    Object? community_data = null,
    Object? challenge_types_data = null,
    Object? mentor_data = null,
    Object? new_mentor_data = null,
  }) {
    return _then(
      _value.copyWith(
            available_job_status: null == available_job_status
                ? _value.available_job_status
                : available_job_status // ignore: cast_nullable_to_non_nullable
                      as String,
            got_job_status: null == got_job_status
                ? _value.got_job_status
                : got_job_status // ignore: cast_nullable_to_non_nullable
                      as String,
            community_status: null == community_status
                ? _value.community_status
                : community_status // ignore: cast_nullable_to_non_nullable
                      as String,
            section_data: null == section_data
                ? _value.section_data
                : section_data // ignore: cast_nullable_to_non_nullable
                      as List<SectionData>,
            job_list_data: null == job_list_data
                ? _value.job_list_data
                : job_list_data // ignore: cast_nullable_to_non_nullable
                      as List<JobListData>,
            got_job_requests_data: null == got_job_requests_data
                ? _value.got_job_requests_data
                : got_job_requests_data // ignore: cast_nullable_to_non_nullable
                      as List<GotJobData>,
            skills_data: null == skills_data
                ? _value.skills_data
                : skills_data // ignore: cast_nullable_to_non_nullable
                      as List<SkillData>,
            ads_data: null == ads_data
                ? _value.ads_data
                : ads_data // ignore: cast_nullable_to_non_nullable
                      as List<AdsData>,
            reels_data: null == reels_data
                ? _value.reels_data
                : reels_data // ignore: cast_nullable_to_non_nullable
                      as List<ReelsData>,
            quiz_data: null == quiz_data
                ? _value.quiz_data
                : quiz_data // ignore: cast_nullable_to_non_nullable
                      as List<QuizData>,
            e_learn_data: null == e_learn_data
                ? _value.e_learn_data
                : e_learn_data // ignore: cast_nullable_to_non_nullable
                      as List<ELearnData>,
            community_data: null == community_data
                ? _value.community_data
                : community_data // ignore: cast_nullable_to_non_nullable
                      as List<CommunityData>,
            challenge_types_data: null == challenge_types_data
                ? _value.challenge_types_data
                : challenge_types_data // ignore: cast_nullable_to_non_nullable
                      as List<ChallenegeTypeData>,
            mentor_data: null == mentor_data
                ? _value.mentor_data
                : mentor_data // ignore: cast_nullable_to_non_nullable
                      as List<MenteesData>,
            new_mentor_data: null == new_mentor_data
                ? _value.new_mentor_data
                : new_mentor_data // ignore: cast_nullable_to_non_nullable
                      as List<MentorData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MentorHomeMainDataImplCopyWith<$Res>
    implements $MentorHomeMainDataCopyWith<$Res> {
  factory _$$MentorHomeMainDataImplCopyWith(
    _$MentorHomeMainDataImpl value,
    $Res Function(_$MentorHomeMainDataImpl) then,
  ) = __$$MentorHomeMainDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String available_job_status,
    String got_job_status,
    String community_status,
    List<SectionData> section_data,
    List<JobListData> job_list_data,
    List<GotJobData> got_job_requests_data,
    List<SkillData> skills_data,
    List<AdsData> ads_data,
    List<ReelsData> reels_data,
    List<QuizData> quiz_data,
    List<ELearnData> e_learn_data,
    List<CommunityData> community_data,
    List<ChallenegeTypeData> challenge_types_data,
    List<MenteesData> mentor_data,
    List<MentorData> new_mentor_data,
  });
}

/// @nodoc
class __$$MentorHomeMainDataImplCopyWithImpl<$Res>
    extends _$MentorHomeMainDataCopyWithImpl<$Res, _$MentorHomeMainDataImpl>
    implements _$$MentorHomeMainDataImplCopyWith<$Res> {
  __$$MentorHomeMainDataImplCopyWithImpl(
    _$MentorHomeMainDataImpl _value,
    $Res Function(_$MentorHomeMainDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MentorHomeMainData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? available_job_status = null,
    Object? got_job_status = null,
    Object? community_status = null,
    Object? section_data = null,
    Object? job_list_data = null,
    Object? got_job_requests_data = null,
    Object? skills_data = null,
    Object? ads_data = null,
    Object? reels_data = null,
    Object? quiz_data = null,
    Object? e_learn_data = null,
    Object? community_data = null,
    Object? challenge_types_data = null,
    Object? mentor_data = null,
    Object? new_mentor_data = null,
  }) {
    return _then(
      _$MentorHomeMainDataImpl(
        available_job_status: null == available_job_status
            ? _value.available_job_status
            : available_job_status // ignore: cast_nullable_to_non_nullable
                  as String,
        got_job_status: null == got_job_status
            ? _value.got_job_status
            : got_job_status // ignore: cast_nullable_to_non_nullable
                  as String,
        community_status: null == community_status
            ? _value.community_status
            : community_status // ignore: cast_nullable_to_non_nullable
                  as String,
        section_data: null == section_data
            ? _value._section_data
            : section_data // ignore: cast_nullable_to_non_nullable
                  as List<SectionData>,
        job_list_data: null == job_list_data
            ? _value._job_list_data
            : job_list_data // ignore: cast_nullable_to_non_nullable
                  as List<JobListData>,
        got_job_requests_data: null == got_job_requests_data
            ? _value._got_job_requests_data
            : got_job_requests_data // ignore: cast_nullable_to_non_nullable
                  as List<GotJobData>,
        skills_data: null == skills_data
            ? _value._skills_data
            : skills_data // ignore: cast_nullable_to_non_nullable
                  as List<SkillData>,
        ads_data: null == ads_data
            ? _value._ads_data
            : ads_data // ignore: cast_nullable_to_non_nullable
                  as List<AdsData>,
        reels_data: null == reels_data
            ? _value._reels_data
            : reels_data // ignore: cast_nullable_to_non_nullable
                  as List<ReelsData>,
        quiz_data: null == quiz_data
            ? _value._quiz_data
            : quiz_data // ignore: cast_nullable_to_non_nullable
                  as List<QuizData>,
        e_learn_data: null == e_learn_data
            ? _value._e_learn_data
            : e_learn_data // ignore: cast_nullable_to_non_nullable
                  as List<ELearnData>,
        community_data: null == community_data
            ? _value._community_data
            : community_data // ignore: cast_nullable_to_non_nullable
                  as List<CommunityData>,
        challenge_types_data: null == challenge_types_data
            ? _value._challenge_types_data
            : challenge_types_data // ignore: cast_nullable_to_non_nullable
                  as List<ChallenegeTypeData>,
        mentor_data: null == mentor_data
            ? _value._mentor_data
            : mentor_data // ignore: cast_nullable_to_non_nullable
                  as List<MenteesData>,
        new_mentor_data: null == new_mentor_data
            ? _value._new_mentor_data
            : new_mentor_data // ignore: cast_nullable_to_non_nullable
                  as List<MentorData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MentorHomeMainDataImpl implements _MentorHomeMainData {
  const _$MentorHomeMainDataImpl({
    this.available_job_status = '',
    this.got_job_status = '',
    this.community_status = '',
    final List<SectionData> section_data = const [],
    final List<JobListData> job_list_data = const [],
    final List<GotJobData> got_job_requests_data = const [],
    final List<SkillData> skills_data = const [],
    final List<AdsData> ads_data = const [],
    final List<ReelsData> reels_data = const [],
    final List<QuizData> quiz_data = const [],
    final List<ELearnData> e_learn_data = const [],
    final List<CommunityData> community_data = const [],
    final List<ChallenegeTypeData> challenge_types_data = const [],
    final List<MenteesData> mentor_data = const [],
    final List<MentorData> new_mentor_data = const [],
  }) : _section_data = section_data,
       _job_list_data = job_list_data,
       _got_job_requests_data = got_job_requests_data,
       _skills_data = skills_data,
       _ads_data = ads_data,
       _reels_data = reels_data,
       _quiz_data = quiz_data,
       _e_learn_data = e_learn_data,
       _community_data = community_data,
       _challenge_types_data = challenge_types_data,
       _mentor_data = mentor_data,
       _new_mentor_data = new_mentor_data;

  factory _$MentorHomeMainDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MentorHomeMainDataImplFromJson(json);

  @override
  @JsonKey()
  final String available_job_status;
  @override
  @JsonKey()
  final String got_job_status;
  @override
  @JsonKey()
  final String community_status;
  final List<SectionData> _section_data;
  @override
  @JsonKey()
  List<SectionData> get section_data {
    if (_section_data is EqualUnmodifiableListView) return _section_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_section_data);
  }

  final List<JobListData> _job_list_data;
  @override
  @JsonKey()
  List<JobListData> get job_list_data {
    if (_job_list_data is EqualUnmodifiableListView) return _job_list_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_job_list_data);
  }

  final List<GotJobData> _got_job_requests_data;
  @override
  @JsonKey()
  List<GotJobData> get got_job_requests_data {
    if (_got_job_requests_data is EqualUnmodifiableListView)
      return _got_job_requests_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_got_job_requests_data);
  }

  final List<SkillData> _skills_data;
  @override
  @JsonKey()
  List<SkillData> get skills_data {
    if (_skills_data is EqualUnmodifiableListView) return _skills_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skills_data);
  }

  final List<AdsData> _ads_data;
  @override
  @JsonKey()
  List<AdsData> get ads_data {
    if (_ads_data is EqualUnmodifiableListView) return _ads_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ads_data);
  }

  final List<ReelsData> _reels_data;
  @override
  @JsonKey()
  List<ReelsData> get reels_data {
    if (_reels_data is EqualUnmodifiableListView) return _reels_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reels_data);
  }

  final List<QuizData> _quiz_data;
  @override
  @JsonKey()
  List<QuizData> get quiz_data {
    if (_quiz_data is EqualUnmodifiableListView) return _quiz_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quiz_data);
  }

  final List<ELearnData> _e_learn_data;
  @override
  @JsonKey()
  List<ELearnData> get e_learn_data {
    if (_e_learn_data is EqualUnmodifiableListView) return _e_learn_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_e_learn_data);
  }

  final List<CommunityData> _community_data;
  @override
  @JsonKey()
  List<CommunityData> get community_data {
    if (_community_data is EqualUnmodifiableListView) return _community_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_community_data);
  }

  final List<ChallenegeTypeData> _challenge_types_data;
  @override
  @JsonKey()
  List<ChallenegeTypeData> get challenge_types_data {
    if (_challenge_types_data is EqualUnmodifiableListView)
      return _challenge_types_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_challenge_types_data);
  }

  // typo preserved from Kotlin
  final List<MenteesData> _mentor_data;
  // typo preserved from Kotlin
  @override
  @JsonKey()
  List<MenteesData> get mentor_data {
    if (_mentor_data is EqualUnmodifiableListView) return _mentor_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mentor_data);
  }

  // MenteesData — connected mentees
  final List<MentorData> _new_mentor_data;
  // MenteesData — connected mentees
  @override
  @JsonKey()
  List<MentorData> get new_mentor_data {
    if (_new_mentor_data is EqualUnmodifiableListView) return _new_mentor_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_new_mentor_data);
  }

  @override
  String toString() {
    return 'MentorHomeMainData(available_job_status: $available_job_status, got_job_status: $got_job_status, community_status: $community_status, section_data: $section_data, job_list_data: $job_list_data, got_job_requests_data: $got_job_requests_data, skills_data: $skills_data, ads_data: $ads_data, reels_data: $reels_data, quiz_data: $quiz_data, e_learn_data: $e_learn_data, community_data: $community_data, challenge_types_data: $challenge_types_data, mentor_data: $mentor_data, new_mentor_data: $new_mentor_data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MentorHomeMainDataImpl &&
            (identical(other.available_job_status, available_job_status) ||
                other.available_job_status == available_job_status) &&
            (identical(other.got_job_status, got_job_status) ||
                other.got_job_status == got_job_status) &&
            (identical(other.community_status, community_status) ||
                other.community_status == community_status) &&
            const DeepCollectionEquality().equals(
              other._section_data,
              _section_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._job_list_data,
              _job_list_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._got_job_requests_data,
              _got_job_requests_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._skills_data,
              _skills_data,
            ) &&
            const DeepCollectionEquality().equals(other._ads_data, _ads_data) &&
            const DeepCollectionEquality().equals(
              other._reels_data,
              _reels_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._quiz_data,
              _quiz_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._e_learn_data,
              _e_learn_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._community_data,
              _community_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._challenge_types_data,
              _challenge_types_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._mentor_data,
              _mentor_data,
            ) &&
            const DeepCollectionEquality().equals(
              other._new_mentor_data,
              _new_mentor_data,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    available_job_status,
    got_job_status,
    community_status,
    const DeepCollectionEquality().hash(_section_data),
    const DeepCollectionEquality().hash(_job_list_data),
    const DeepCollectionEquality().hash(_got_job_requests_data),
    const DeepCollectionEquality().hash(_skills_data),
    const DeepCollectionEquality().hash(_ads_data),
    const DeepCollectionEquality().hash(_reels_data),
    const DeepCollectionEquality().hash(_quiz_data),
    const DeepCollectionEquality().hash(_e_learn_data),
    const DeepCollectionEquality().hash(_community_data),
    const DeepCollectionEquality().hash(_challenge_types_data),
    const DeepCollectionEquality().hash(_mentor_data),
    const DeepCollectionEquality().hash(_new_mentor_data),
  );

  /// Create a copy of MentorHomeMainData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MentorHomeMainDataImplCopyWith<_$MentorHomeMainDataImpl> get copyWith =>
      __$$MentorHomeMainDataImplCopyWithImpl<_$MentorHomeMainDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MentorHomeMainDataImplToJson(this);
  }
}

abstract class _MentorHomeMainData implements MentorHomeMainData {
  const factory _MentorHomeMainData({
    final String available_job_status,
    final String got_job_status,
    final String community_status,
    final List<SectionData> section_data,
    final List<JobListData> job_list_data,
    final List<GotJobData> got_job_requests_data,
    final List<SkillData> skills_data,
    final List<AdsData> ads_data,
    final List<ReelsData> reels_data,
    final List<QuizData> quiz_data,
    final List<ELearnData> e_learn_data,
    final List<CommunityData> community_data,
    final List<ChallenegeTypeData> challenge_types_data,
    final List<MenteesData> mentor_data,
    final List<MentorData> new_mentor_data,
  }) = _$MentorHomeMainDataImpl;

  factory _MentorHomeMainData.fromJson(Map<String, dynamic> json) =
      _$MentorHomeMainDataImpl.fromJson;

  @override
  String get available_job_status;
  @override
  String get got_job_status;
  @override
  String get community_status;
  @override
  List<SectionData> get section_data;
  @override
  List<JobListData> get job_list_data;
  @override
  List<GotJobData> get got_job_requests_data;
  @override
  List<SkillData> get skills_data;
  @override
  List<AdsData> get ads_data;
  @override
  List<ReelsData> get reels_data;
  @override
  List<QuizData> get quiz_data;
  @override
  List<ELearnData> get e_learn_data;
  @override
  List<CommunityData> get community_data;
  @override
  List<ChallenegeTypeData> get challenge_types_data; // typo preserved from Kotlin
  @override
  List<MenteesData> get mentor_data; // MenteesData — connected mentees
  @override
  List<MentorData> get new_mentor_data;

  /// Create a copy of MentorHomeMainData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MentorHomeMainDataImplCopyWith<_$MentorHomeMainDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MenteesData _$MenteesDataFromJson(Map<String, dynamic> json) {
  return _MenteesData.fromJson(json);
}

/// @nodoc
mixin _$MenteesData {
  @JsonKey(name: 'join_mentorship_id')
  String? get joinMentorshipId => throw _privateConstructorUsedError; //@JsonKey(name: 'user_id') String? userId,
  //@JsonKey(name: 'id') String? id,
  @JsonKey(name: 'user_id')
  @_StringConverter()
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'id')
  @_StringConverter()
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'mobile_no')
  String? get mobileNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'address')
  String? get address => throw _privateConstructorUsedError; //@JsonKey(name: 'role_id') String? roleId,
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId => throw _privateConstructorUsedError;
  @JsonKey(name: 'role_name')
  String? get roleName => throw _privateConstructorUsedError; //@JsonKey(name: 'state_id') String? stateId,
  @JsonKey(name: 'state_id')
  @_StringConverter()
  String get stateId => throw _privateConstructorUsedError; //@JsonKey(name: 'district_id') String? districtId,
  @JsonKey(name: 'district_id')
  @_StringConverter()
  String get districtId => throw _privateConstructorUsedError;
  @JsonKey(name: 'state_name')
  String? get stateName => throw _privateConstructorUsedError;
  @JsonKey(name: 'district_name')
  String? get districtName => throw _privateConstructorUsedError; //@JsonKey(name: 'pincode') String? pincode,
  @JsonKey(name: 'pincode')
  @_StringConverter()
  String get pincode => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_image')
  String? get profileImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'aadhar_image')
  String? get aadharImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'designation')
  String? get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_company_name')
  String? get mentorCompanyName => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_skill')
  String? get mentorSkill => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_experience')
  String? get mentorExperience => throw _privateConstructorUsedError;
  @JsonKey(name: 'about_me')
  String? get aboutMe => throw _privateConstructorUsedError; //@JsonKey(name: 'average_rating') String? averageRating,
  @JsonKey(name: 'average_rating')
  @_StringConverter()
  String get averageRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_document')
  String? get mentorDocument => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_main_category')
  List<MentorMainCategory> get mentorMainCategory =>
      throw _privateConstructorUsedError; //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  @JsonKey(name: 'category_id', fromJson: _toStringList)
  List<String> get categoryId => throw _privateConstructorUsedError; // ArrayList<String> in Kotlin (not String? like employer version)
  @JsonKey(name: 'sub_category_id')
  List<String> get subCategoryId => throw _privateConstructorUsedError; //@JsonKey(name: 'gender_id') String? genderId,
  @JsonKey(name: 'gender_id')
  @_StringConverter()
  String get genderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError; // Extra field specific to MenteesData (not in MentorData):
  @JsonKey(name: 'mentor_status')
  String? get mentor_status => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_join')
  int? get isJoin => throw _privateConstructorUsedError;

  /// Serializes this MenteesData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MenteesData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MenteesDataCopyWith<MenteesData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MenteesDataCopyWith<$Res> {
  factory $MenteesDataCopyWith(
    MenteesData value,
    $Res Function(MenteesData) then,
  ) = _$MenteesDataCopyWithImpl<$Res, MenteesData>;
  @useResult
  $Res call({
    @JsonKey(name: 'join_mentorship_id') String? joinMentorshipId,
    @JsonKey(name: 'user_id') @_StringConverter() String userId,
    @JsonKey(name: 'id') @_StringConverter() String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'mobile_no') String? mobileNo,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
    @JsonKey(name: 'role_name') String? roleName,
    @JsonKey(name: 'state_id') @_StringConverter() String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() String districtId,
    @JsonKey(name: 'state_name') String? stateName,
    @JsonKey(name: 'district_name') String? districtName,
    @JsonKey(name: 'pincode') @_StringConverter() String pincode,
    @JsonKey(name: 'profile_image') String? profileImage,
    @JsonKey(name: 'aadhar_image') String? aadharImage,
    @JsonKey(name: 'designation') String? designation,
    @JsonKey(name: 'mentor_company_name') String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') String? mentorSkill,
    @JsonKey(name: 'mentor_experience') String? mentorExperience,
    @JsonKey(name: 'about_me') String? aboutMe,
    @JsonKey(name: 'average_rating') @_StringConverter() String averageRating,
    @JsonKey(name: 'mentor_document') String? mentorDocument,
    @JsonKey(name: 'mentor_main_category')
    List<MentorMainCategory> mentorMainCategory,
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    List<String> categoryId,
    @JsonKey(name: 'sub_category_id') List<String> subCategoryId,
    @JsonKey(name: 'gender_id') @_StringConverter() String genderId,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'mentor_status') String? mentor_status,
    @JsonKey(name: 'is_join') int? isJoin,
  });
}

/// @nodoc
class _$MenteesDataCopyWithImpl<$Res, $Val extends MenteesData>
    implements $MenteesDataCopyWith<$Res> {
  _$MenteesDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MenteesData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? joinMentorshipId = freezed,
    Object? userId = null,
    Object? id = null,
    Object? name = freezed,
    Object? mobileNo = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? roleId = null,
    Object? roleName = freezed,
    Object? stateId = null,
    Object? districtId = null,
    Object? stateName = freezed,
    Object? districtName = freezed,
    Object? pincode = null,
    Object? profileImage = freezed,
    Object? aadharImage = freezed,
    Object? designation = freezed,
    Object? mentorCompanyName = freezed,
    Object? mentorSkill = freezed,
    Object? mentorExperience = freezed,
    Object? aboutMe = freezed,
    Object? averageRating = null,
    Object? mentorDocument = freezed,
    Object? mentorMainCategory = null,
    Object? categoryId = null,
    Object? subCategoryId = null,
    Object? genderId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? mentor_status = freezed,
    Object? isJoin = freezed,
  }) {
    return _then(
      _value.copyWith(
            joinMentorshipId: freezed == joinMentorshipId
                ? _value.joinMentorshipId
                : joinMentorshipId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            mobileNo: freezed == mobileNo
                ? _value.mobileNo
                : mobileNo // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
            roleName: freezed == roleName
                ? _value.roleName
                : roleName // ignore: cast_nullable_to_non_nullable
                      as String?,
            stateId: null == stateId
                ? _value.stateId
                : stateId // ignore: cast_nullable_to_non_nullable
                      as String,
            districtId: null == districtId
                ? _value.districtId
                : districtId // ignore: cast_nullable_to_non_nullable
                      as String,
            stateName: freezed == stateName
                ? _value.stateName
                : stateName // ignore: cast_nullable_to_non_nullable
                      as String?,
            districtName: freezed == districtName
                ? _value.districtName
                : districtName // ignore: cast_nullable_to_non_nullable
                      as String?,
            pincode: null == pincode
                ? _value.pincode
                : pincode // ignore: cast_nullable_to_non_nullable
                      as String,
            profileImage: freezed == profileImage
                ? _value.profileImage
                : profileImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            aadharImage: freezed == aadharImage
                ? _value.aadharImage
                : aadharImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            designation: freezed == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorCompanyName: freezed == mentorCompanyName
                ? _value.mentorCompanyName
                : mentorCompanyName // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorSkill: freezed == mentorSkill
                ? _value.mentorSkill
                : mentorSkill // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorExperience: freezed == mentorExperience
                ? _value.mentorExperience
                : mentorExperience // ignore: cast_nullable_to_non_nullable
                      as String?,
            aboutMe: freezed == aboutMe
                ? _value.aboutMe
                : aboutMe // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: null == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as String,
            mentorDocument: freezed == mentorDocument
                ? _value.mentorDocument
                : mentorDocument // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorMainCategory: null == mentorMainCategory
                ? _value.mentorMainCategory
                : mentorMainCategory // ignore: cast_nullable_to_non_nullable
                      as List<MentorMainCategory>,
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            subCategoryId: null == subCategoryId
                ? _value.subCategoryId
                : subCategoryId // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            genderId: null == genderId
                ? _value.genderId
                : genderId // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentor_status: freezed == mentor_status
                ? _value.mentor_status
                : mentor_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            isJoin: freezed == isJoin
                ? _value.isJoin
                : isJoin // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MenteesDataImplCopyWith<$Res>
    implements $MenteesDataCopyWith<$Res> {
  factory _$$MenteesDataImplCopyWith(
    _$MenteesDataImpl value,
    $Res Function(_$MenteesDataImpl) then,
  ) = __$$MenteesDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'join_mentorship_id') String? joinMentorshipId,
    @JsonKey(name: 'user_id') @_StringConverter() String userId,
    @JsonKey(name: 'id') @_StringConverter() String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'mobile_no') String? mobileNo,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
    @JsonKey(name: 'role_name') String? roleName,
    @JsonKey(name: 'state_id') @_StringConverter() String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() String districtId,
    @JsonKey(name: 'state_name') String? stateName,
    @JsonKey(name: 'district_name') String? districtName,
    @JsonKey(name: 'pincode') @_StringConverter() String pincode,
    @JsonKey(name: 'profile_image') String? profileImage,
    @JsonKey(name: 'aadhar_image') String? aadharImage,
    @JsonKey(name: 'designation') String? designation,
    @JsonKey(name: 'mentor_company_name') String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') String? mentorSkill,
    @JsonKey(name: 'mentor_experience') String? mentorExperience,
    @JsonKey(name: 'about_me') String? aboutMe,
    @JsonKey(name: 'average_rating') @_StringConverter() String averageRating,
    @JsonKey(name: 'mentor_document') String? mentorDocument,
    @JsonKey(name: 'mentor_main_category')
    List<MentorMainCategory> mentorMainCategory,
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    List<String> categoryId,
    @JsonKey(name: 'sub_category_id') List<String> subCategoryId,
    @JsonKey(name: 'gender_id') @_StringConverter() String genderId,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'mentor_status') String? mentor_status,
    @JsonKey(name: 'is_join') int? isJoin,
  });
}

/// @nodoc
class __$$MenteesDataImplCopyWithImpl<$Res>
    extends _$MenteesDataCopyWithImpl<$Res, _$MenteesDataImpl>
    implements _$$MenteesDataImplCopyWith<$Res> {
  __$$MenteesDataImplCopyWithImpl(
    _$MenteesDataImpl _value,
    $Res Function(_$MenteesDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MenteesData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? joinMentorshipId = freezed,
    Object? userId = null,
    Object? id = null,
    Object? name = freezed,
    Object? mobileNo = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? roleId = null,
    Object? roleName = freezed,
    Object? stateId = null,
    Object? districtId = null,
    Object? stateName = freezed,
    Object? districtName = freezed,
    Object? pincode = null,
    Object? profileImage = freezed,
    Object? aadharImage = freezed,
    Object? designation = freezed,
    Object? mentorCompanyName = freezed,
    Object? mentorSkill = freezed,
    Object? mentorExperience = freezed,
    Object? aboutMe = freezed,
    Object? averageRating = null,
    Object? mentorDocument = freezed,
    Object? mentorMainCategory = null,
    Object? categoryId = null,
    Object? subCategoryId = null,
    Object? genderId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? mentor_status = freezed,
    Object? isJoin = freezed,
  }) {
    return _then(
      _$MenteesDataImpl(
        joinMentorshipId: freezed == joinMentorshipId
            ? _value.joinMentorshipId
            : joinMentorshipId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        mobileNo: freezed == mobileNo
            ? _value.mobileNo
            : mobileNo // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
        roleName: freezed == roleName
            ? _value.roleName
            : roleName // ignore: cast_nullable_to_non_nullable
                  as String?,
        stateId: null == stateId
            ? _value.stateId
            : stateId // ignore: cast_nullable_to_non_nullable
                  as String,
        districtId: null == districtId
            ? _value.districtId
            : districtId // ignore: cast_nullable_to_non_nullable
                  as String,
        stateName: freezed == stateName
            ? _value.stateName
            : stateName // ignore: cast_nullable_to_non_nullable
                  as String?,
        districtName: freezed == districtName
            ? _value.districtName
            : districtName // ignore: cast_nullable_to_non_nullable
                  as String?,
        pincode: null == pincode
            ? _value.pincode
            : pincode // ignore: cast_nullable_to_non_nullable
                  as String,
        profileImage: freezed == profileImage
            ? _value.profileImage
            : profileImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        aadharImage: freezed == aadharImage
            ? _value.aadharImage
            : aadharImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        designation: freezed == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorCompanyName: freezed == mentorCompanyName
            ? _value.mentorCompanyName
            : mentorCompanyName // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorSkill: freezed == mentorSkill
            ? _value.mentorSkill
            : mentorSkill // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorExperience: freezed == mentorExperience
            ? _value.mentorExperience
            : mentorExperience // ignore: cast_nullable_to_non_nullable
                  as String?,
        aboutMe: freezed == aboutMe
            ? _value.aboutMe
            : aboutMe // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: null == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as String,
        mentorDocument: freezed == mentorDocument
            ? _value.mentorDocument
            : mentorDocument // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorMainCategory: null == mentorMainCategory
            ? _value._mentorMainCategory
            : mentorMainCategory // ignore: cast_nullable_to_non_nullable
                  as List<MentorMainCategory>,
        categoryId: null == categoryId
            ? _value._categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        subCategoryId: null == subCategoryId
            ? _value._subCategoryId
            : subCategoryId // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        genderId: null == genderId
            ? _value.genderId
            : genderId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentor_status: freezed == mentor_status
            ? _value.mentor_status
            : mentor_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        isJoin: freezed == isJoin
            ? _value.isJoin
            : isJoin // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MenteesDataImpl implements _MenteesData {
  const _$MenteesDataImpl({
    @JsonKey(name: 'join_mentorship_id') this.joinMentorshipId,
    @JsonKey(name: 'user_id') @_StringConverter() this.userId = '',
    @JsonKey(name: 'id') @_StringConverter() this.id = '',
    @JsonKey(name: 'name') this.name,
    @JsonKey(name: 'mobile_no') this.mobileNo,
    @JsonKey(name: 'email') this.email,
    @JsonKey(name: 'address') this.address,
    @JsonKey(name: 'role_id') @_StringConverter() this.roleId = '',
    @JsonKey(name: 'role_name') this.roleName,
    @JsonKey(name: 'state_id') @_StringConverter() this.stateId = '',
    @JsonKey(name: 'district_id') @_StringConverter() this.districtId = '',
    @JsonKey(name: 'state_name') this.stateName,
    @JsonKey(name: 'district_name') this.districtName,
    @JsonKey(name: 'pincode') @_StringConverter() this.pincode = '',
    @JsonKey(name: 'profile_image') this.profileImage,
    @JsonKey(name: 'aadhar_image') this.aadharImage,
    @JsonKey(name: 'designation') this.designation,
    @JsonKey(name: 'mentor_company_name') this.mentorCompanyName,
    @JsonKey(name: 'mentor_skill') this.mentorSkill,
    @JsonKey(name: 'mentor_experience') this.mentorExperience,
    @JsonKey(name: 'about_me') this.aboutMe,
    @JsonKey(name: 'average_rating')
    @_StringConverter()
    this.averageRating = '',
    @JsonKey(name: 'mentor_document') this.mentorDocument,
    @JsonKey(name: 'mentor_main_category')
    final List<MentorMainCategory> mentorMainCategory = const [],
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    final List<String> categoryId = const [],
    @JsonKey(name: 'sub_category_id')
    final List<String> subCategoryId = const [],
    @JsonKey(name: 'gender_id') @_StringConverter() this.genderId = '',
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
    @JsonKey(name: 'mentor_status') this.mentor_status,
    @JsonKey(name: 'is_join') this.isJoin,
  }) : _mentorMainCategory = mentorMainCategory,
       _categoryId = categoryId,
       _subCategoryId = subCategoryId;

  factory _$MenteesDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MenteesDataImplFromJson(json);

  @override
  @JsonKey(name: 'join_mentorship_id')
  final String? joinMentorshipId;
  //@JsonKey(name: 'user_id') String? userId,
  //@JsonKey(name: 'id') String? id,
  @override
  @JsonKey(name: 'user_id')
  @_StringConverter()
  final String userId;
  @override
  @JsonKey(name: 'id')
  @_StringConverter()
  final String id;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'mobile_no')
  final String? mobileNo;
  @override
  @JsonKey(name: 'email')
  final String? email;
  @override
  @JsonKey(name: 'address')
  final String? address;
  //@JsonKey(name: 'role_id') String? roleId,
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  final String roleId;
  @override
  @JsonKey(name: 'role_name')
  final String? roleName;
  //@JsonKey(name: 'state_id') String? stateId,
  @override
  @JsonKey(name: 'state_id')
  @_StringConverter()
  final String stateId;
  //@JsonKey(name: 'district_id') String? districtId,
  @override
  @JsonKey(name: 'district_id')
  @_StringConverter()
  final String districtId;
  @override
  @JsonKey(name: 'state_name')
  final String? stateName;
  @override
  @JsonKey(name: 'district_name')
  final String? districtName;
  //@JsonKey(name: 'pincode') String? pincode,
  @override
  @JsonKey(name: 'pincode')
  @_StringConverter()
  final String pincode;
  @override
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  @override
  @JsonKey(name: 'aadhar_image')
  final String? aadharImage;
  @override
  @JsonKey(name: 'designation')
  final String? designation;
  @override
  @JsonKey(name: 'mentor_company_name')
  final String? mentorCompanyName;
  @override
  @JsonKey(name: 'mentor_skill')
  final String? mentorSkill;
  @override
  @JsonKey(name: 'mentor_experience')
  final String? mentorExperience;
  @override
  @JsonKey(name: 'about_me')
  final String? aboutMe;
  //@JsonKey(name: 'average_rating') String? averageRating,
  @override
  @JsonKey(name: 'average_rating')
  @_StringConverter()
  final String averageRating;
  @override
  @JsonKey(name: 'mentor_document')
  final String? mentorDocument;
  final List<MentorMainCategory> _mentorMainCategory;
  @override
  @JsonKey(name: 'mentor_main_category')
  List<MentorMainCategory> get mentorMainCategory {
    if (_mentorMainCategory is EqualUnmodifiableListView)
      return _mentorMainCategory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mentorMainCategory);
  }

  //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  final List<String> _categoryId;
  //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  @override
  @JsonKey(name: 'category_id', fromJson: _toStringList)
  List<String> get categoryId {
    if (_categoryId is EqualUnmodifiableListView) return _categoryId;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categoryId);
  }

  // ArrayList<String> in Kotlin (not String? like employer version)
  final List<String> _subCategoryId;
  // ArrayList<String> in Kotlin (not String? like employer version)
  @override
  @JsonKey(name: 'sub_category_id')
  List<String> get subCategoryId {
    if (_subCategoryId is EqualUnmodifiableListView) return _subCategoryId;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subCategoryId);
  }

  //@JsonKey(name: 'gender_id') String? genderId,
  @override
  @JsonKey(name: 'gender_id')
  @_StringConverter()
  final String genderId;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  // Extra field specific to MenteesData (not in MentorData):
  @override
  @JsonKey(name: 'mentor_status')
  final String? mentor_status;
  @override
  @JsonKey(name: 'is_join')
  final int? isJoin;

  @override
  String toString() {
    return 'MenteesData(joinMentorshipId: $joinMentorshipId, userId: $userId, id: $id, name: $name, mobileNo: $mobileNo, email: $email, address: $address, roleId: $roleId, roleName: $roleName, stateId: $stateId, districtId: $districtId, stateName: $stateName, districtName: $districtName, pincode: $pincode, profileImage: $profileImage, aadharImage: $aadharImage, designation: $designation, mentorCompanyName: $mentorCompanyName, mentorSkill: $mentorSkill, mentorExperience: $mentorExperience, aboutMe: $aboutMe, averageRating: $averageRating, mentorDocument: $mentorDocument, mentorMainCategory: $mentorMainCategory, categoryId: $categoryId, subCategoryId: $subCategoryId, genderId: $genderId, createdAt: $createdAt, updatedAt: $updatedAt, mentor_status: $mentor_status, isJoin: $isJoin)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MenteesDataImpl &&
            (identical(other.joinMentorshipId, joinMentorshipId) ||
                other.joinMentorshipId == joinMentorshipId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mobileNo, mobileNo) ||
                other.mobileNo == mobileNo) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.stateId, stateId) || other.stateId == stateId) &&
            (identical(other.districtId, districtId) ||
                other.districtId == districtId) &&
            (identical(other.stateName, stateName) ||
                other.stateName == stateName) &&
            (identical(other.districtName, districtName) ||
                other.districtName == districtName) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.aadharImage, aadharImage) ||
                other.aadharImage == aadharImage) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.mentorCompanyName, mentorCompanyName) ||
                other.mentorCompanyName == mentorCompanyName) &&
            (identical(other.mentorSkill, mentorSkill) ||
                other.mentorSkill == mentorSkill) &&
            (identical(other.mentorExperience, mentorExperience) ||
                other.mentorExperience == mentorExperience) &&
            (identical(other.aboutMe, aboutMe) || other.aboutMe == aboutMe) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.mentorDocument, mentorDocument) ||
                other.mentorDocument == mentorDocument) &&
            const DeepCollectionEquality().equals(
              other._mentorMainCategory,
              _mentorMainCategory,
            ) &&
            const DeepCollectionEquality().equals(
              other._categoryId,
              _categoryId,
            ) &&
            const DeepCollectionEquality().equals(
              other._subCategoryId,
              _subCategoryId,
            ) &&
            (identical(other.genderId, genderId) ||
                other.genderId == genderId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.mentor_status, mentor_status) ||
                other.mentor_status == mentor_status) &&
            (identical(other.isJoin, isJoin) || other.isJoin == isJoin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    joinMentorshipId,
    userId,
    id,
    name,
    mobileNo,
    email,
    address,
    roleId,
    roleName,
    stateId,
    districtId,
    stateName,
    districtName,
    pincode,
    profileImage,
    aadharImage,
    designation,
    mentorCompanyName,
    mentorSkill,
    mentorExperience,
    aboutMe,
    averageRating,
    mentorDocument,
    const DeepCollectionEquality().hash(_mentorMainCategory),
    const DeepCollectionEquality().hash(_categoryId),
    const DeepCollectionEquality().hash(_subCategoryId),
    genderId,
    createdAt,
    updatedAt,
    mentor_status,
    isJoin,
  ]);

  /// Create a copy of MenteesData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MenteesDataImplCopyWith<_$MenteesDataImpl> get copyWith =>
      __$$MenteesDataImplCopyWithImpl<_$MenteesDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MenteesDataImplToJson(this);
  }
}

abstract class _MenteesData implements MenteesData {
  const factory _MenteesData({
    @JsonKey(name: 'join_mentorship_id') final String? joinMentorshipId,
    @JsonKey(name: 'user_id') @_StringConverter() final String userId,
    @JsonKey(name: 'id') @_StringConverter() final String id,
    @JsonKey(name: 'name') final String? name,
    @JsonKey(name: 'mobile_no') final String? mobileNo,
    @JsonKey(name: 'email') final String? email,
    @JsonKey(name: 'address') final String? address,
    @JsonKey(name: 'role_id') @_StringConverter() final String roleId,
    @JsonKey(name: 'role_name') final String? roleName,
    @JsonKey(name: 'state_id') @_StringConverter() final String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() final String districtId,
    @JsonKey(name: 'state_name') final String? stateName,
    @JsonKey(name: 'district_name') final String? districtName,
    @JsonKey(name: 'pincode') @_StringConverter() final String pincode,
    @JsonKey(name: 'profile_image') final String? profileImage,
    @JsonKey(name: 'aadhar_image') final String? aadharImage,
    @JsonKey(name: 'designation') final String? designation,
    @JsonKey(name: 'mentor_company_name') final String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') final String? mentorSkill,
    @JsonKey(name: 'mentor_experience') final String? mentorExperience,
    @JsonKey(name: 'about_me') final String? aboutMe,
    @JsonKey(name: 'average_rating')
    @_StringConverter()
    final String averageRating,
    @JsonKey(name: 'mentor_document') final String? mentorDocument,
    @JsonKey(name: 'mentor_main_category')
    final List<MentorMainCategory> mentorMainCategory,
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    final List<String> categoryId,
    @JsonKey(name: 'sub_category_id') final List<String> subCategoryId,
    @JsonKey(name: 'gender_id') @_StringConverter() final String genderId,
    @JsonKey(name: 'created_at') final String? createdAt,
    @JsonKey(name: 'updated_at') final String? updatedAt,
    @JsonKey(name: 'mentor_status') final String? mentor_status,
    @JsonKey(name: 'is_join') final int? isJoin,
  }) = _$MenteesDataImpl;

  factory _MenteesData.fromJson(Map<String, dynamic> json) =
      _$MenteesDataImpl.fromJson;

  @override
  @JsonKey(name: 'join_mentorship_id')
  String? get joinMentorshipId; //@JsonKey(name: 'user_id') String? userId,
  //@JsonKey(name: 'id') String? id,
  @override
  @JsonKey(name: 'user_id')
  @_StringConverter()
  String get userId;
  @override
  @JsonKey(name: 'id')
  @_StringConverter()
  String get id;
  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'mobile_no')
  String? get mobileNo;
  @override
  @JsonKey(name: 'email')
  String? get email;
  @override
  @JsonKey(name: 'address')
  String? get address; //@JsonKey(name: 'role_id') String? roleId,
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId;
  @override
  @JsonKey(name: 'role_name')
  String? get roleName; //@JsonKey(name: 'state_id') String? stateId,
  @override
  @JsonKey(name: 'state_id')
  @_StringConverter()
  String get stateId; //@JsonKey(name: 'district_id') String? districtId,
  @override
  @JsonKey(name: 'district_id')
  @_StringConverter()
  String get districtId;
  @override
  @JsonKey(name: 'state_name')
  String? get stateName;
  @override
  @JsonKey(name: 'district_name')
  String? get districtName; //@JsonKey(name: 'pincode') String? pincode,
  @override
  @JsonKey(name: 'pincode')
  @_StringConverter()
  String get pincode;
  @override
  @JsonKey(name: 'profile_image')
  String? get profileImage;
  @override
  @JsonKey(name: 'aadhar_image')
  String? get aadharImage;
  @override
  @JsonKey(name: 'designation')
  String? get designation;
  @override
  @JsonKey(name: 'mentor_company_name')
  String? get mentorCompanyName;
  @override
  @JsonKey(name: 'mentor_skill')
  String? get mentorSkill;
  @override
  @JsonKey(name: 'mentor_experience')
  String? get mentorExperience;
  @override
  @JsonKey(name: 'about_me')
  String? get aboutMe; //@JsonKey(name: 'average_rating') String? averageRating,
  @override
  @JsonKey(name: 'average_rating')
  @_StringConverter()
  String get averageRating;
  @override
  @JsonKey(name: 'mentor_document')
  String? get mentorDocument;
  @override
  @JsonKey(name: 'mentor_main_category')
  List<MentorMainCategory> get mentorMainCategory; //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  @override
  @JsonKey(name: 'category_id', fromJson: _toStringList)
  List<String> get categoryId; // ArrayList<String> in Kotlin (not String? like employer version)
  @override
  @JsonKey(name: 'sub_category_id')
  List<String> get subCategoryId; //@JsonKey(name: 'gender_id') String? genderId,
  @override
  @JsonKey(name: 'gender_id')
  @_StringConverter()
  String get genderId;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt; // Extra field specific to MenteesData (not in MentorData):
  @override
  @JsonKey(name: 'mentor_status')
  String? get mentor_status;
  @override
  @JsonKey(name: 'is_join')
  int? get isJoin;

  /// Create a copy of MenteesData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MenteesDataImplCopyWith<_$MenteesDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MentorData _$MentorDataFromJson(Map<String, dynamic> json) {
  return _MentorData.fromJson(json);
}

/// @nodoc
mixin _$MentorData {
  //@JsonKey(name: 'id') String? id,
  @JsonKey(name: 'id')
  @_StringConverter()
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'mobile_no')
  String? get mobileNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'address')
  String? get address => throw _privateConstructorUsedError; //@JsonKey(name: 'role_id') String? roleId,
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId => throw _privateConstructorUsedError;
  @JsonKey(name: 'role_name')
  String? get roleName => throw _privateConstructorUsedError; //@JsonKey(name: 'state_id') String? stateId,
  @JsonKey(name: 'state_id')
  @_StringConverter()
  String get stateId => throw _privateConstructorUsedError; //@JsonKey(name: 'district_id') String? districtId,
  @JsonKey(name: 'district_id')
  @_StringConverter()
  String get districtId => throw _privateConstructorUsedError;
  @JsonKey(name: 'state_name')
  String? get stateName => throw _privateConstructorUsedError;
  @JsonKey(name: 'district_name')
  String? get districtName => throw _privateConstructorUsedError; //@JsonKey(name: 'pincode') String? pincode,
  @JsonKey(name: 'pincode')
  @_StringConverter()
  String get pincode => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_image')
  String? get profileImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'aadhar_image')
  String? get aadharImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'designation')
  String? get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_company_name')
  String? get mentorCompanyName => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_skill')
  String? get mentorSkill => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_experience')
  String? get mentorExperience => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_education')
  String? get mentorEducation => throw _privateConstructorUsedError;
  @JsonKey(name: 'about_me')
  String? get aboutMe => throw _privateConstructorUsedError; //@JsonKey(name: 'average_rating') String? averageRating,
  @JsonKey(name: 'average_rating')
  @_StringConverter()
  String get averageRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_mentees_count')
  @_StringConverter()
  String get totalMenteesCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_document')
  String? get mentorDocument => throw _privateConstructorUsedError;
  @JsonKey(name: 'mentor_specialization')
  String? get mentorSpecialization => throw _privateConstructorUsedError; //@JsonKey(name: 'total_mentees_count') String? totalMenteesCount,
  @JsonKey(name: 'mentor_main_category')
  List<MentorMainCategory> get mentorMainCategory =>
      throw _privateConstructorUsedError; //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  @JsonKey(name: 'category_id', fromJson: _toStringList)
  List<String> get categoryId => throw _privateConstructorUsedError; // ArrayList<String> in Kotlin (not String? like employer version)
  @JsonKey(name: 'sub_category_id')
  List<String> get subCategoryId => throw _privateConstructorUsedError; //@JsonKey(name: 'gender_id') String? genderId,
  @JsonKey(name: 'gender_id')
  @_StringConverter()
  String get genderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_join')
  int? get isJoin => throw _privateConstructorUsedError;

  /// Serializes this MentorData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MentorData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MentorDataCopyWith<MentorData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MentorDataCopyWith<$Res> {
  factory $MentorDataCopyWith(
    MentorData value,
    $Res Function(MentorData) then,
  ) = _$MentorDataCopyWithImpl<$Res, MentorData>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') @_StringConverter() String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'mobile_no') String? mobileNo,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
    @JsonKey(name: 'role_name') String? roleName,
    @JsonKey(name: 'state_id') @_StringConverter() String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() String districtId,
    @JsonKey(name: 'state_name') String? stateName,
    @JsonKey(name: 'district_name') String? districtName,
    @JsonKey(name: 'pincode') @_StringConverter() String pincode,
    @JsonKey(name: 'profile_image') String? profileImage,
    @JsonKey(name: 'aadhar_image') String? aadharImage,
    @JsonKey(name: 'designation') String? designation,
    @JsonKey(name: 'mentor_company_name') String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') String? mentorSkill,
    @JsonKey(name: 'mentor_experience') String? mentorExperience,
    @JsonKey(name: 'mentor_education') String? mentorEducation,
    @JsonKey(name: 'about_me') String? aboutMe,
    @JsonKey(name: 'average_rating') @_StringConverter() String averageRating,
    @JsonKey(name: 'total_mentees_count')
    @_StringConverter()
    String totalMenteesCount,
    @JsonKey(name: 'mentor_document') String? mentorDocument,
    @JsonKey(name: 'mentor_specialization') String? mentorSpecialization,
    @JsonKey(name: 'mentor_main_category')
    List<MentorMainCategory> mentorMainCategory,
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    List<String> categoryId,
    @JsonKey(name: 'sub_category_id') List<String> subCategoryId,
    @JsonKey(name: 'gender_id') @_StringConverter() String genderId,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'is_join') int? isJoin,
  });
}

/// @nodoc
class _$MentorDataCopyWithImpl<$Res, $Val extends MentorData>
    implements $MentorDataCopyWith<$Res> {
  _$MentorDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MentorData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? mobileNo = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? roleId = null,
    Object? roleName = freezed,
    Object? stateId = null,
    Object? districtId = null,
    Object? stateName = freezed,
    Object? districtName = freezed,
    Object? pincode = null,
    Object? profileImage = freezed,
    Object? aadharImage = freezed,
    Object? designation = freezed,
    Object? mentorCompanyName = freezed,
    Object? mentorSkill = freezed,
    Object? mentorExperience = freezed,
    Object? mentorEducation = freezed,
    Object? aboutMe = freezed,
    Object? averageRating = null,
    Object? totalMenteesCount = null,
    Object? mentorDocument = freezed,
    Object? mentorSpecialization = freezed,
    Object? mentorMainCategory = null,
    Object? categoryId = null,
    Object? subCategoryId = null,
    Object? genderId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isJoin = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            mobileNo: freezed == mobileNo
                ? _value.mobileNo
                : mobileNo // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
            roleName: freezed == roleName
                ? _value.roleName
                : roleName // ignore: cast_nullable_to_non_nullable
                      as String?,
            stateId: null == stateId
                ? _value.stateId
                : stateId // ignore: cast_nullable_to_non_nullable
                      as String,
            districtId: null == districtId
                ? _value.districtId
                : districtId // ignore: cast_nullable_to_non_nullable
                      as String,
            stateName: freezed == stateName
                ? _value.stateName
                : stateName // ignore: cast_nullable_to_non_nullable
                      as String?,
            districtName: freezed == districtName
                ? _value.districtName
                : districtName // ignore: cast_nullable_to_non_nullable
                      as String?,
            pincode: null == pincode
                ? _value.pincode
                : pincode // ignore: cast_nullable_to_non_nullable
                      as String,
            profileImage: freezed == profileImage
                ? _value.profileImage
                : profileImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            aadharImage: freezed == aadharImage
                ? _value.aadharImage
                : aadharImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            designation: freezed == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorCompanyName: freezed == mentorCompanyName
                ? _value.mentorCompanyName
                : mentorCompanyName // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorSkill: freezed == mentorSkill
                ? _value.mentorSkill
                : mentorSkill // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorExperience: freezed == mentorExperience
                ? _value.mentorExperience
                : mentorExperience // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorEducation: freezed == mentorEducation
                ? _value.mentorEducation
                : mentorEducation // ignore: cast_nullable_to_non_nullable
                      as String?,
            aboutMe: freezed == aboutMe
                ? _value.aboutMe
                : aboutMe // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: null == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as String,
            totalMenteesCount: null == totalMenteesCount
                ? _value.totalMenteesCount
                : totalMenteesCount // ignore: cast_nullable_to_non_nullable
                      as String,
            mentorDocument: freezed == mentorDocument
                ? _value.mentorDocument
                : mentorDocument // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorSpecialization: freezed == mentorSpecialization
                ? _value.mentorSpecialization
                : mentorSpecialization // ignore: cast_nullable_to_non_nullable
                      as String?,
            mentorMainCategory: null == mentorMainCategory
                ? _value.mentorMainCategory
                : mentorMainCategory // ignore: cast_nullable_to_non_nullable
                      as List<MentorMainCategory>,
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            subCategoryId: null == subCategoryId
                ? _value.subCategoryId
                : subCategoryId // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            genderId: null == genderId
                ? _value.genderId
                : genderId // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            isJoin: freezed == isJoin
                ? _value.isJoin
                : isJoin // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MentorDataImplCopyWith<$Res>
    implements $MentorDataCopyWith<$Res> {
  factory _$$MentorDataImplCopyWith(
    _$MentorDataImpl value,
    $Res Function(_$MentorDataImpl) then,
  ) = __$$MentorDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') @_StringConverter() String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'mobile_no') String? mobileNo,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
    @JsonKey(name: 'role_name') String? roleName,
    @JsonKey(name: 'state_id') @_StringConverter() String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() String districtId,
    @JsonKey(name: 'state_name') String? stateName,
    @JsonKey(name: 'district_name') String? districtName,
    @JsonKey(name: 'pincode') @_StringConverter() String pincode,
    @JsonKey(name: 'profile_image') String? profileImage,
    @JsonKey(name: 'aadhar_image') String? aadharImage,
    @JsonKey(name: 'designation') String? designation,
    @JsonKey(name: 'mentor_company_name') String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') String? mentorSkill,
    @JsonKey(name: 'mentor_experience') String? mentorExperience,
    @JsonKey(name: 'mentor_education') String? mentorEducation,
    @JsonKey(name: 'about_me') String? aboutMe,
    @JsonKey(name: 'average_rating') @_StringConverter() String averageRating,
    @JsonKey(name: 'total_mentees_count')
    @_StringConverter()
    String totalMenteesCount,
    @JsonKey(name: 'mentor_document') String? mentorDocument,
    @JsonKey(name: 'mentor_specialization') String? mentorSpecialization,
    @JsonKey(name: 'mentor_main_category')
    List<MentorMainCategory> mentorMainCategory,
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    List<String> categoryId,
    @JsonKey(name: 'sub_category_id') List<String> subCategoryId,
    @JsonKey(name: 'gender_id') @_StringConverter() String genderId,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'is_join') int? isJoin,
  });
}

/// @nodoc
class __$$MentorDataImplCopyWithImpl<$Res>
    extends _$MentorDataCopyWithImpl<$Res, _$MentorDataImpl>
    implements _$$MentorDataImplCopyWith<$Res> {
  __$$MentorDataImplCopyWithImpl(
    _$MentorDataImpl _value,
    $Res Function(_$MentorDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MentorData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? mobileNo = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? roleId = null,
    Object? roleName = freezed,
    Object? stateId = null,
    Object? districtId = null,
    Object? stateName = freezed,
    Object? districtName = freezed,
    Object? pincode = null,
    Object? profileImage = freezed,
    Object? aadharImage = freezed,
    Object? designation = freezed,
    Object? mentorCompanyName = freezed,
    Object? mentorSkill = freezed,
    Object? mentorExperience = freezed,
    Object? mentorEducation = freezed,
    Object? aboutMe = freezed,
    Object? averageRating = null,
    Object? totalMenteesCount = null,
    Object? mentorDocument = freezed,
    Object? mentorSpecialization = freezed,
    Object? mentorMainCategory = null,
    Object? categoryId = null,
    Object? subCategoryId = null,
    Object? genderId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isJoin = freezed,
  }) {
    return _then(
      _$MentorDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        mobileNo: freezed == mobileNo
            ? _value.mobileNo
            : mobileNo // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
        roleName: freezed == roleName
            ? _value.roleName
            : roleName // ignore: cast_nullable_to_non_nullable
                  as String?,
        stateId: null == stateId
            ? _value.stateId
            : stateId // ignore: cast_nullable_to_non_nullable
                  as String,
        districtId: null == districtId
            ? _value.districtId
            : districtId // ignore: cast_nullable_to_non_nullable
                  as String,
        stateName: freezed == stateName
            ? _value.stateName
            : stateName // ignore: cast_nullable_to_non_nullable
                  as String?,
        districtName: freezed == districtName
            ? _value.districtName
            : districtName // ignore: cast_nullable_to_non_nullable
                  as String?,
        pincode: null == pincode
            ? _value.pincode
            : pincode // ignore: cast_nullable_to_non_nullable
                  as String,
        profileImage: freezed == profileImage
            ? _value.profileImage
            : profileImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        aadharImage: freezed == aadharImage
            ? _value.aadharImage
            : aadharImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        designation: freezed == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorCompanyName: freezed == mentorCompanyName
            ? _value.mentorCompanyName
            : mentorCompanyName // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorSkill: freezed == mentorSkill
            ? _value.mentorSkill
            : mentorSkill // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorExperience: freezed == mentorExperience
            ? _value.mentorExperience
            : mentorExperience // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorEducation: freezed == mentorEducation
            ? _value.mentorEducation
            : mentorEducation // ignore: cast_nullable_to_non_nullable
                  as String?,
        aboutMe: freezed == aboutMe
            ? _value.aboutMe
            : aboutMe // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: null == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as String,
        totalMenteesCount: null == totalMenteesCount
            ? _value.totalMenteesCount
            : totalMenteesCount // ignore: cast_nullable_to_non_nullable
                  as String,
        mentorDocument: freezed == mentorDocument
            ? _value.mentorDocument
            : mentorDocument // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorSpecialization: freezed == mentorSpecialization
            ? _value.mentorSpecialization
            : mentorSpecialization // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentorMainCategory: null == mentorMainCategory
            ? _value._mentorMainCategory
            : mentorMainCategory // ignore: cast_nullable_to_non_nullable
                  as List<MentorMainCategory>,
        categoryId: null == categoryId
            ? _value._categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        subCategoryId: null == subCategoryId
            ? _value._subCategoryId
            : subCategoryId // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        genderId: null == genderId
            ? _value.genderId
            : genderId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        isJoin: freezed == isJoin
            ? _value.isJoin
            : isJoin // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MentorDataImpl implements _MentorData {
  const _$MentorDataImpl({
    @JsonKey(name: 'id') @_StringConverter() this.id = '',
    @JsonKey(name: 'name') this.name,
    @JsonKey(name: 'mobile_no') this.mobileNo,
    @JsonKey(name: 'email') this.email,
    @JsonKey(name: 'address') this.address,
    @JsonKey(name: 'role_id') @_StringConverter() this.roleId = '',
    @JsonKey(name: 'role_name') this.roleName,
    @JsonKey(name: 'state_id') @_StringConverter() this.stateId = '',
    @JsonKey(name: 'district_id') @_StringConverter() this.districtId = '',
    @JsonKey(name: 'state_name') this.stateName,
    @JsonKey(name: 'district_name') this.districtName,
    @JsonKey(name: 'pincode') @_StringConverter() this.pincode = '',
    @JsonKey(name: 'profile_image') this.profileImage,
    @JsonKey(name: 'aadhar_image') this.aadharImage,
    @JsonKey(name: 'designation') this.designation,
    @JsonKey(name: 'mentor_company_name') this.mentorCompanyName,
    @JsonKey(name: 'mentor_skill') this.mentorSkill,
    @JsonKey(name: 'mentor_experience') this.mentorExperience,
    @JsonKey(name: 'mentor_education') this.mentorEducation,
    @JsonKey(name: 'about_me') this.aboutMe,
    @JsonKey(name: 'average_rating')
    @_StringConverter()
    this.averageRating = '',
    @JsonKey(name: 'total_mentees_count')
    @_StringConverter()
    this.totalMenteesCount = '',
    @JsonKey(name: 'mentor_document') this.mentorDocument,
    @JsonKey(name: 'mentor_specialization') this.mentorSpecialization,
    @JsonKey(name: 'mentor_main_category')
    final List<MentorMainCategory> mentorMainCategory = const [],
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    final List<String> categoryId = const [],
    @JsonKey(name: 'sub_category_id')
    final List<String> subCategoryId = const [],
    @JsonKey(name: 'gender_id') @_StringConverter() this.genderId = '',
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
    @JsonKey(name: 'is_join') this.isJoin,
  }) : _mentorMainCategory = mentorMainCategory,
       _categoryId = categoryId,
       _subCategoryId = subCategoryId;

  factory _$MentorDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MentorDataImplFromJson(json);

  //@JsonKey(name: 'id') String? id,
  @override
  @JsonKey(name: 'id')
  @_StringConverter()
  final String id;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'mobile_no')
  final String? mobileNo;
  @override
  @JsonKey(name: 'email')
  final String? email;
  @override
  @JsonKey(name: 'address')
  final String? address;
  //@JsonKey(name: 'role_id') String? roleId,
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  final String roleId;
  @override
  @JsonKey(name: 'role_name')
  final String? roleName;
  //@JsonKey(name: 'state_id') String? stateId,
  @override
  @JsonKey(name: 'state_id')
  @_StringConverter()
  final String stateId;
  //@JsonKey(name: 'district_id') String? districtId,
  @override
  @JsonKey(name: 'district_id')
  @_StringConverter()
  final String districtId;
  @override
  @JsonKey(name: 'state_name')
  final String? stateName;
  @override
  @JsonKey(name: 'district_name')
  final String? districtName;
  //@JsonKey(name: 'pincode') String? pincode,
  @override
  @JsonKey(name: 'pincode')
  @_StringConverter()
  final String pincode;
  @override
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  @override
  @JsonKey(name: 'aadhar_image')
  final String? aadharImage;
  @override
  @JsonKey(name: 'designation')
  final String? designation;
  @override
  @JsonKey(name: 'mentor_company_name')
  final String? mentorCompanyName;
  @override
  @JsonKey(name: 'mentor_skill')
  final String? mentorSkill;
  @override
  @JsonKey(name: 'mentor_experience')
  final String? mentorExperience;
  @override
  @JsonKey(name: 'mentor_education')
  final String? mentorEducation;
  @override
  @JsonKey(name: 'about_me')
  final String? aboutMe;
  //@JsonKey(name: 'average_rating') String? averageRating,
  @override
  @JsonKey(name: 'average_rating')
  @_StringConverter()
  final String averageRating;
  @override
  @JsonKey(name: 'total_mentees_count')
  @_StringConverter()
  final String totalMenteesCount;
  @override
  @JsonKey(name: 'mentor_document')
  final String? mentorDocument;
  @override
  @JsonKey(name: 'mentor_specialization')
  final String? mentorSpecialization;
  //@JsonKey(name: 'total_mentees_count') String? totalMenteesCount,
  final List<MentorMainCategory> _mentorMainCategory;
  //@JsonKey(name: 'total_mentees_count') String? totalMenteesCount,
  @override
  @JsonKey(name: 'mentor_main_category')
  List<MentorMainCategory> get mentorMainCategory {
    if (_mentorMainCategory is EqualUnmodifiableListView)
      return _mentorMainCategory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mentorMainCategory);
  }

  //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  final List<String> _categoryId;
  //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  @override
  @JsonKey(name: 'category_id', fromJson: _toStringList)
  List<String> get categoryId {
    if (_categoryId is EqualUnmodifiableListView) return _categoryId;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categoryId);
  }

  // ArrayList<String> in Kotlin (not String? like employer version)
  final List<String> _subCategoryId;
  // ArrayList<String> in Kotlin (not String? like employer version)
  @override
  @JsonKey(name: 'sub_category_id')
  List<String> get subCategoryId {
    if (_subCategoryId is EqualUnmodifiableListView) return _subCategoryId;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subCategoryId);
  }

  //@JsonKey(name: 'gender_id') String? genderId,
  @override
  @JsonKey(name: 'gender_id')
  @_StringConverter()
  final String genderId;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'is_join')
  final int? isJoin;

  @override
  String toString() {
    return 'MentorData(id: $id, name: $name, mobileNo: $mobileNo, email: $email, address: $address, roleId: $roleId, roleName: $roleName, stateId: $stateId, districtId: $districtId, stateName: $stateName, districtName: $districtName, pincode: $pincode, profileImage: $profileImage, aadharImage: $aadharImage, designation: $designation, mentorCompanyName: $mentorCompanyName, mentorSkill: $mentorSkill, mentorExperience: $mentorExperience, mentorEducation: $mentorEducation, aboutMe: $aboutMe, averageRating: $averageRating, totalMenteesCount: $totalMenteesCount, mentorDocument: $mentorDocument, mentorSpecialization: $mentorSpecialization, mentorMainCategory: $mentorMainCategory, categoryId: $categoryId, subCategoryId: $subCategoryId, genderId: $genderId, createdAt: $createdAt, updatedAt: $updatedAt, isJoin: $isJoin)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MentorDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mobileNo, mobileNo) ||
                other.mobileNo == mobileNo) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.stateId, stateId) || other.stateId == stateId) &&
            (identical(other.districtId, districtId) ||
                other.districtId == districtId) &&
            (identical(other.stateName, stateName) ||
                other.stateName == stateName) &&
            (identical(other.districtName, districtName) ||
                other.districtName == districtName) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.aadharImage, aadharImage) ||
                other.aadharImage == aadharImage) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.mentorCompanyName, mentorCompanyName) ||
                other.mentorCompanyName == mentorCompanyName) &&
            (identical(other.mentorSkill, mentorSkill) ||
                other.mentorSkill == mentorSkill) &&
            (identical(other.mentorExperience, mentorExperience) ||
                other.mentorExperience == mentorExperience) &&
            (identical(other.mentorEducation, mentorEducation) ||
                other.mentorEducation == mentorEducation) &&
            (identical(other.aboutMe, aboutMe) || other.aboutMe == aboutMe) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.totalMenteesCount, totalMenteesCount) ||
                other.totalMenteesCount == totalMenteesCount) &&
            (identical(other.mentorDocument, mentorDocument) ||
                other.mentorDocument == mentorDocument) &&
            (identical(other.mentorSpecialization, mentorSpecialization) ||
                other.mentorSpecialization == mentorSpecialization) &&
            const DeepCollectionEquality().equals(
              other._mentorMainCategory,
              _mentorMainCategory,
            ) &&
            const DeepCollectionEquality().equals(
              other._categoryId,
              _categoryId,
            ) &&
            const DeepCollectionEquality().equals(
              other._subCategoryId,
              _subCategoryId,
            ) &&
            (identical(other.genderId, genderId) ||
                other.genderId == genderId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isJoin, isJoin) || other.isJoin == isJoin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    mobileNo,
    email,
    address,
    roleId,
    roleName,
    stateId,
    districtId,
    stateName,
    districtName,
    pincode,
    profileImage,
    aadharImage,
    designation,
    mentorCompanyName,
    mentorSkill,
    mentorExperience,
    mentorEducation,
    aboutMe,
    averageRating,
    totalMenteesCount,
    mentorDocument,
    mentorSpecialization,
    const DeepCollectionEquality().hash(_mentorMainCategory),
    const DeepCollectionEquality().hash(_categoryId),
    const DeepCollectionEquality().hash(_subCategoryId),
    genderId,
    createdAt,
    updatedAt,
    isJoin,
  ]);

  /// Create a copy of MentorData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MentorDataImplCopyWith<_$MentorDataImpl> get copyWith =>
      __$$MentorDataImplCopyWithImpl<_$MentorDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MentorDataImplToJson(this);
  }
}

abstract class _MentorData implements MentorData {
  const factory _MentorData({
    @JsonKey(name: 'id') @_StringConverter() final String id,
    @JsonKey(name: 'name') final String? name,
    @JsonKey(name: 'mobile_no') final String? mobileNo,
    @JsonKey(name: 'email') final String? email,
    @JsonKey(name: 'address') final String? address,
    @JsonKey(name: 'role_id') @_StringConverter() final String roleId,
    @JsonKey(name: 'role_name') final String? roleName,
    @JsonKey(name: 'state_id') @_StringConverter() final String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() final String districtId,
    @JsonKey(name: 'state_name') final String? stateName,
    @JsonKey(name: 'district_name') final String? districtName,
    @JsonKey(name: 'pincode') @_StringConverter() final String pincode,
    @JsonKey(name: 'profile_image') final String? profileImage,
    @JsonKey(name: 'aadhar_image') final String? aadharImage,
    @JsonKey(name: 'designation') final String? designation,
    @JsonKey(name: 'mentor_company_name') final String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') final String? mentorSkill,
    @JsonKey(name: 'mentor_experience') final String? mentorExperience,
    @JsonKey(name: 'mentor_education') final String? mentorEducation,
    @JsonKey(name: 'about_me') final String? aboutMe,
    @JsonKey(name: 'average_rating')
    @_StringConverter()
    final String averageRating,
    @JsonKey(name: 'total_mentees_count')
    @_StringConverter()
    final String totalMenteesCount,
    @JsonKey(name: 'mentor_document') final String? mentorDocument,
    @JsonKey(name: 'mentor_specialization') final String? mentorSpecialization,
    @JsonKey(name: 'mentor_main_category')
    final List<MentorMainCategory> mentorMainCategory,
    @JsonKey(name: 'category_id', fromJson: _toStringList)
    final List<String> categoryId,
    @JsonKey(name: 'sub_category_id') final List<String> subCategoryId,
    @JsonKey(name: 'gender_id') @_StringConverter() final String genderId,
    @JsonKey(name: 'created_at') final String? createdAt,
    @JsonKey(name: 'updated_at') final String? updatedAt,
    @JsonKey(name: 'is_join') final int? isJoin,
  }) = _$MentorDataImpl;

  factory _MentorData.fromJson(Map<String, dynamic> json) =
      _$MentorDataImpl.fromJson;

  //@JsonKey(name: 'id') String? id,
  @override
  @JsonKey(name: 'id')
  @_StringConverter()
  String get id;
  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'mobile_no')
  String? get mobileNo;
  @override
  @JsonKey(name: 'email')
  String? get email;
  @override
  @JsonKey(name: 'address')
  String? get address; //@JsonKey(name: 'role_id') String? roleId,
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId;
  @override
  @JsonKey(name: 'role_name')
  String? get roleName; //@JsonKey(name: 'state_id') String? stateId,
  @override
  @JsonKey(name: 'state_id')
  @_StringConverter()
  String get stateId; //@JsonKey(name: 'district_id') String? districtId,
  @override
  @JsonKey(name: 'district_id')
  @_StringConverter()
  String get districtId;
  @override
  @JsonKey(name: 'state_name')
  String? get stateName;
  @override
  @JsonKey(name: 'district_name')
  String? get districtName; //@JsonKey(name: 'pincode') String? pincode,
  @override
  @JsonKey(name: 'pincode')
  @_StringConverter()
  String get pincode;
  @override
  @JsonKey(name: 'profile_image')
  String? get profileImage;
  @override
  @JsonKey(name: 'aadhar_image')
  String? get aadharImage;
  @override
  @JsonKey(name: 'designation')
  String? get designation;
  @override
  @JsonKey(name: 'mentor_company_name')
  String? get mentorCompanyName;
  @override
  @JsonKey(name: 'mentor_skill')
  String? get mentorSkill;
  @override
  @JsonKey(name: 'mentor_experience')
  String? get mentorExperience;
  @override
  @JsonKey(name: 'mentor_education')
  String? get mentorEducation;
  @override
  @JsonKey(name: 'about_me')
  String? get aboutMe; //@JsonKey(name: 'average_rating') String? averageRating,
  @override
  @JsonKey(name: 'average_rating')
  @_StringConverter()
  String get averageRating;
  @override
  @JsonKey(name: 'total_mentees_count')
  @_StringConverter()
  String get totalMenteesCount;
  @override
  @JsonKey(name: 'mentor_document')
  String? get mentorDocument;
  @override
  @JsonKey(name: 'mentor_specialization')
  String? get mentorSpecialization; //@JsonKey(name: 'total_mentees_count') String? totalMenteesCount,
  @override
  @JsonKey(name: 'mentor_main_category')
  List<MentorMainCategory> get mentorMainCategory; //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
  @override
  @JsonKey(name: 'category_id', fromJson: _toStringList)
  List<String> get categoryId; // ArrayList<String> in Kotlin (not String? like employer version)
  @override
  @JsonKey(name: 'sub_category_id')
  List<String> get subCategoryId; //@JsonKey(name: 'gender_id') String? genderId,
  @override
  @JsonKey(name: 'gender_id')
  @_StringConverter()
  String get genderId;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @override
  @JsonKey(name: 'is_join')
  int? get isJoin;

  /// Create a copy of MentorData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MentorDataImplCopyWith<_$MentorDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MentorMainCategory _$MentorMainCategoryFromJson(Map<String, dynamic> json) {
  return _MentorMainCategory.fromJson(json);
}

/// @nodoc
mixin _$MentorMainCategory {
  //@JsonKey(name: 'id') String? id,
  @JsonKey(name: 'id')
  @_StringConverter()
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;

  /// Serializes this MentorMainCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MentorMainCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MentorMainCategoryCopyWith<MentorMainCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MentorMainCategoryCopyWith<$Res> {
  factory $MentorMainCategoryCopyWith(
    MentorMainCategory value,
    $Res Function(MentorMainCategory) then,
  ) = _$MentorMainCategoryCopyWithImpl<$Res, MentorMainCategory>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') @_StringConverter() String id,
    @JsonKey(name: 'name') String? name,
  });
}

/// @nodoc
class _$MentorMainCategoryCopyWithImpl<$Res, $Val extends MentorMainCategory>
    implements $MentorMainCategoryCopyWith<$Res> {
  _$MentorMainCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MentorMainCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = freezed}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MentorMainCategoryImplCopyWith<$Res>
    implements $MentorMainCategoryCopyWith<$Res> {
  factory _$$MentorMainCategoryImplCopyWith(
    _$MentorMainCategoryImpl value,
    $Res Function(_$MentorMainCategoryImpl) then,
  ) = __$$MentorMainCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') @_StringConverter() String id,
    @JsonKey(name: 'name') String? name,
  });
}

/// @nodoc
class __$$MentorMainCategoryImplCopyWithImpl<$Res>
    extends _$MentorMainCategoryCopyWithImpl<$Res, _$MentorMainCategoryImpl>
    implements _$$MentorMainCategoryImplCopyWith<$Res> {
  __$$MentorMainCategoryImplCopyWithImpl(
    _$MentorMainCategoryImpl _value,
    $Res Function(_$MentorMainCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MentorMainCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = freezed}) {
    return _then(
      _$MentorMainCategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MentorMainCategoryImpl implements _MentorMainCategory {
  const _$MentorMainCategoryImpl({
    @JsonKey(name: 'id') @_StringConverter() this.id = '',
    @JsonKey(name: 'name') this.name,
  });

  factory _$MentorMainCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$MentorMainCategoryImplFromJson(json);

  //@JsonKey(name: 'id') String? id,
  @override
  @JsonKey(name: 'id')
  @_StringConverter()
  final String id;
  @override
  @JsonKey(name: 'name')
  final String? name;

  @override
  String toString() {
    return 'MentorMainCategory(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MentorMainCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of MentorMainCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MentorMainCategoryImplCopyWith<_$MentorMainCategoryImpl> get copyWith =>
      __$$MentorMainCategoryImplCopyWithImpl<_$MentorMainCategoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MentorMainCategoryImplToJson(this);
  }
}

abstract class _MentorMainCategory implements MentorMainCategory {
  const factory _MentorMainCategory({
    @JsonKey(name: 'id') @_StringConverter() final String id,
    @JsonKey(name: 'name') final String? name,
  }) = _$MentorMainCategoryImpl;

  factory _MentorMainCategory.fromJson(Map<String, dynamic> json) =
      _$MentorMainCategoryImpl.fromJson;

  //@JsonKey(name: 'id') String? id,
  @override
  @JsonKey(name: 'id')
  @_StringConverter()
  String get id;
  @override
  @JsonKey(name: 'name')
  String? get name;

  /// Create a copy of MentorMainCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MentorMainCategoryImplCopyWith<_$MentorMainCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SectionData _$SectionDataFromJson(Map<String, dynamic> json) {
  return _SectionData.fromJson(json);
}

/// @nodoc
mixin _$SectionData {
  //@Default('') String id,
  //@Default('') String section_id,
  //@Default('') String main_category_id,
  @_StringConverter()
  String get id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get section_id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get main_category_id => throw _privateConstructorUsedError;
  String get section_name => throw _privateConstructorUsedError;
  String get section_status => throw _privateConstructorUsedError;
  String get main_category_name => throw _privateConstructorUsedError;
  List<CategoryDatas> get categories_data => throw _privateConstructorUsedError;

  /// Serializes this SectionData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SectionData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SectionDataCopyWith<SectionData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SectionDataCopyWith<$Res> {
  factory $SectionDataCopyWith(
    SectionData value,
    $Res Function(SectionData) then,
  ) = _$SectionDataCopyWithImpl<$Res, SectionData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String section_id,
    @_StringConverter() String main_category_id,
    String section_name,
    String section_status,
    String main_category_name,
    List<CategoryDatas> categories_data,
  });
}

/// @nodoc
class _$SectionDataCopyWithImpl<$Res, $Val extends SectionData>
    implements $SectionDataCopyWith<$Res> {
  _$SectionDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SectionData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? section_id = null,
    Object? main_category_id = null,
    Object? section_name = null,
    Object? section_status = null,
    Object? main_category_name = null,
    Object? categories_data = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            section_id: null == section_id
                ? _value.section_id
                : section_id // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            section_name: null == section_name
                ? _value.section_name
                : section_name // ignore: cast_nullable_to_non_nullable
                      as String,
            section_status: null == section_status
                ? _value.section_status
                : section_status // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_name: null == main_category_name
                ? _value.main_category_name
                : main_category_name // ignore: cast_nullable_to_non_nullable
                      as String,
            categories_data: null == categories_data
                ? _value.categories_data
                : categories_data // ignore: cast_nullable_to_non_nullable
                      as List<CategoryDatas>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SectionDataImplCopyWith<$Res>
    implements $SectionDataCopyWith<$Res> {
  factory _$$SectionDataImplCopyWith(
    _$SectionDataImpl value,
    $Res Function(_$SectionDataImpl) then,
  ) = __$$SectionDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String section_id,
    @_StringConverter() String main_category_id,
    String section_name,
    String section_status,
    String main_category_name,
    List<CategoryDatas> categories_data,
  });
}

/// @nodoc
class __$$SectionDataImplCopyWithImpl<$Res>
    extends _$SectionDataCopyWithImpl<$Res, _$SectionDataImpl>
    implements _$$SectionDataImplCopyWith<$Res> {
  __$$SectionDataImplCopyWithImpl(
    _$SectionDataImpl _value,
    $Res Function(_$SectionDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SectionData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? section_id = null,
    Object? main_category_id = null,
    Object? section_name = null,
    Object? section_status = null,
    Object? main_category_name = null,
    Object? categories_data = null,
  }) {
    return _then(
      _$SectionDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        section_id: null == section_id
            ? _value.section_id
            : section_id // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        section_name: null == section_name
            ? _value.section_name
            : section_name // ignore: cast_nullable_to_non_nullable
                  as String,
        section_status: null == section_status
            ? _value.section_status
            : section_status // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_name: null == main_category_name
            ? _value.main_category_name
            : main_category_name // ignore: cast_nullable_to_non_nullable
                  as String,
        categories_data: null == categories_data
            ? _value._categories_data
            : categories_data // ignore: cast_nullable_to_non_nullable
                  as List<CategoryDatas>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SectionDataImpl implements _SectionData {
  const _$SectionDataImpl({
    @_StringConverter() this.id = '',
    @_StringConverter() this.section_id = '',
    @_StringConverter() this.main_category_id = '',
    this.section_name = '',
    this.section_status = '',
    this.main_category_name = '',
    final List<CategoryDatas> categories_data = const [],
  }) : _categories_data = categories_data;

  factory _$SectionDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SectionDataImplFromJson(json);

  //@Default('') String id,
  //@Default('') String section_id,
  //@Default('') String main_category_id,
  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  @override
  @JsonKey()
  @_StringConverter()
  final String section_id;
  @override
  @JsonKey()
  @_StringConverter()
  final String main_category_id;
  @override
  @JsonKey()
  final String section_name;
  @override
  @JsonKey()
  final String section_status;
  @override
  @JsonKey()
  final String main_category_name;
  final List<CategoryDatas> _categories_data;
  @override
  @JsonKey()
  List<CategoryDatas> get categories_data {
    if (_categories_data is EqualUnmodifiableListView) return _categories_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories_data);
  }

  @override
  String toString() {
    return 'SectionData(id: $id, section_id: $section_id, main_category_id: $main_category_id, section_name: $section_name, section_status: $section_status, main_category_name: $main_category_name, categories_data: $categories_data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SectionDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.section_id, section_id) ||
                other.section_id == section_id) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.section_name, section_name) ||
                other.section_name == section_name) &&
            (identical(other.section_status, section_status) ||
                other.section_status == section_status) &&
            (identical(other.main_category_name, main_category_name) ||
                other.main_category_name == main_category_name) &&
            const DeepCollectionEquality().equals(
              other._categories_data,
              _categories_data,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    section_id,
    main_category_id,
    section_name,
    section_status,
    main_category_name,
    const DeepCollectionEquality().hash(_categories_data),
  );

  /// Create a copy of SectionData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SectionDataImplCopyWith<_$SectionDataImpl> get copyWith =>
      __$$SectionDataImplCopyWithImpl<_$SectionDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SectionDataImplToJson(this);
  }
}

abstract class _SectionData implements SectionData {
  const factory _SectionData({
    @_StringConverter() final String id,
    @_StringConverter() final String section_id,
    @_StringConverter() final String main_category_id,
    final String section_name,
    final String section_status,
    final String main_category_name,
    final List<CategoryDatas> categories_data,
  }) = _$SectionDataImpl;

  factory _SectionData.fromJson(Map<String, dynamic> json) =
      _$SectionDataImpl.fromJson;

  //@Default('') String id,
  //@Default('') String section_id,
  //@Default('') String main_category_id,
  @override
  @_StringConverter()
  String get id;
  @override
  @_StringConverter()
  String get section_id;
  @override
  @_StringConverter()
  String get main_category_id;
  @override
  String get section_name;
  @override
  String get section_status;
  @override
  String get main_category_name;
  @override
  List<CategoryDatas> get categories_data;

  /// Create a copy of SectionData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SectionDataImplCopyWith<_$SectionDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryDatas _$CategoryDatasFromJson(Map<String, dynamic> json) {
  return _CategoryDatas.fromJson(json);
}

/// @nodoc
mixin _$CategoryDatas {
  //@Default('') String main_category_id,
  //@Default('') String category_id,
  @_StringConverter()
  String get main_category_id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get category_id => throw _privateConstructorUsedError;
  String get category_name => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;

  /// Serializes this CategoryDatas to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryDatas
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryDatasCopyWith<CategoryDatas> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryDatasCopyWith<$Res> {
  factory $CategoryDatasCopyWith(
    CategoryDatas value,
    $Res Function(CategoryDatas) then,
  ) = _$CategoryDatasCopyWithImpl<$Res, CategoryDatas>;
  @useResult
  $Res call({
    @_StringConverter() String main_category_id,
    @_StringConverter() String category_id,
    String category_name,
    String image,
  });
}

/// @nodoc
class _$CategoryDatasCopyWithImpl<$Res, $Val extends CategoryDatas>
    implements $CategoryDatasCopyWith<$Res> {
  _$CategoryDatasCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryDatas
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? main_category_id = null,
    Object? category_id = null,
    Object? category_name = null,
    Object? image = null,
  }) {
    return _then(
      _value.copyWith(
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            category_name: null == category_name
                ? _value.category_name
                : category_name // ignore: cast_nullable_to_non_nullable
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
abstract class _$$CategoryDatasImplCopyWith<$Res>
    implements $CategoryDatasCopyWith<$Res> {
  factory _$$CategoryDatasImplCopyWith(
    _$CategoryDatasImpl value,
    $Res Function(_$CategoryDatasImpl) then,
  ) = __$$CategoryDatasImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String main_category_id,
    @_StringConverter() String category_id,
    String category_name,
    String image,
  });
}

/// @nodoc
class __$$CategoryDatasImplCopyWithImpl<$Res>
    extends _$CategoryDatasCopyWithImpl<$Res, _$CategoryDatasImpl>
    implements _$$CategoryDatasImplCopyWith<$Res> {
  __$$CategoryDatasImplCopyWithImpl(
    _$CategoryDatasImpl _value,
    $Res Function(_$CategoryDatasImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryDatas
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? main_category_id = null,
    Object? category_id = null,
    Object? category_name = null,
    Object? image = null,
  }) {
    return _then(
      _$CategoryDatasImpl(
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        category_id: null == category_id
            ? _value.category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        category_name: null == category_name
            ? _value.category_name
            : category_name // ignore: cast_nullable_to_non_nullable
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
class _$CategoryDatasImpl implements _CategoryDatas {
  const _$CategoryDatasImpl({
    @_StringConverter() this.main_category_id = '',
    @_StringConverter() this.category_id = '',
    this.category_name = '',
    this.image = '',
  });

  factory _$CategoryDatasImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryDatasImplFromJson(json);

  //@Default('') String main_category_id,
  //@Default('') String category_id,
  @override
  @JsonKey()
  @_StringConverter()
  final String main_category_id;
  @override
  @JsonKey()
  @_StringConverter()
  final String category_id;
  @override
  @JsonKey()
  final String category_name;
  @override
  @JsonKey()
  final String image;

  @override
  String toString() {
    return 'CategoryDatas(main_category_id: $main_category_id, category_id: $category_id, category_name: $category_name, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryDatasImpl &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.category_name, category_name) ||
                other.category_name == category_name) &&
            (identical(other.image, image) || other.image == image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    main_category_id,
    category_id,
    category_name,
    image,
  );

  /// Create a copy of CategoryDatas
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryDatasImplCopyWith<_$CategoryDatasImpl> get copyWith =>
      __$$CategoryDatasImplCopyWithImpl<_$CategoryDatasImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryDatasImplToJson(this);
  }
}

abstract class _CategoryDatas implements CategoryDatas {
  const factory _CategoryDatas({
    @_StringConverter() final String main_category_id,
    @_StringConverter() final String category_id,
    final String category_name,
    final String image,
  }) = _$CategoryDatasImpl;

  factory _CategoryDatas.fromJson(Map<String, dynamic> json) =
      _$CategoryDatasImpl.fromJson;

  //@Default('') String main_category_id,
  //@Default('') String category_id,
  @override
  @_StringConverter()
  String get main_category_id;
  @override
  @_StringConverter()
  String get category_id;
  @override
  String get category_name;
  @override
  String get image;

  /// Create a copy of CategoryDatas
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryDatasImplCopyWith<_$CategoryDatasImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobListData _$JobListDataFromJson(Map<String, dynamic> json) {
  return _JobListData.fromJson(json);
}

/// @nodoc
mixin _$JobListData {
  @_StringConverter()
  String get id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get user_id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get main_category_id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get salary_amount => throw _privateConstructorUsedError;
  @_StringConverter()
  String get salary => throw _privateConstructorUsedError;
  @_StringConverter()
  String get salary_type_id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get salary_range_id => throw _privateConstructorUsedError; //@Default('') String user_id,
  String get user_name => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get profile_image =>
      throw _privateConstructorUsedError; //@Default('') String main_category_id,
  String get main_category_name =>
      throw _privateConstructorUsedError; //@Default('') String id,
  String get available_status => throw _privateConstructorUsedError;
  String get selected_status => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get skill => throw _privateConstructorUsedError;
  String get job_role =>
      throw _privateConstructorUsedError; // var in Kotlin — mutable UI state
  String get cin_no => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get job_request_date => throw _privateConstructorUsedError;
  String get job_request_id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get created_date => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get company_name =>
      throw _privateConstructorUsedError; //@Default('') String salary_amount,
  //@Default('') String salary,
  //@Default('') String salary_type,
  //@Default('') String salary_type_id,
  //@Default('') String salary_range_id,
  String get created_at => throw _privateConstructorUsedError;
  List<JobTypes> get job_types => throw _privateConstructorUsedError;
  List<Categories> get categories => throw _privateConstructorUsedError;
  List<SubCategories> get sub_categories => throw _privateConstructorUsedError;
  String get job_title => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  String get apply_status => throw _privateConstructorUsedError;
  bool get recently_added => throw _privateConstructorUsedError;
  bool? get save_status => throw _privateConstructorUsedError;

  /// Serializes this JobListData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobListData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobListDataCopyWith<JobListData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobListDataCopyWith<$Res> {
  factory $JobListDataCopyWith(
    JobListData value,
    $Res Function(JobListData) then,
  ) = _$JobListDataCopyWithImpl<$Res, JobListData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String user_id,
    @_StringConverter() String main_category_id,
    @_StringConverter() String salary_amount,
    @_StringConverter() String salary,
    @_StringConverter() String salary_type_id,
    @_StringConverter() String salary_range_id,
    String user_name,
    String designation,
    String address,
    String profile_image,
    String main_category_name,
    String available_status,
    String selected_status,
    String mobile_no,
    String email,
    String skill,
    String job_role,
    String cin_no,
    String image,
    String job_request_date,
    String job_request_id,
    String title,
    String description,
    String location,
    String created_date,
    String name,
    String company_name,
    String created_at,
    List<JobTypes> job_types,
    List<Categories> categories,
    List<SubCategories> sub_categories,
    String job_title,
    String job_id,
    String apply_status,
    bool recently_added,
    bool? save_status,
  });
}

/// @nodoc
class _$JobListDataCopyWithImpl<$Res, $Val extends JobListData>
    implements $JobListDataCopyWith<$Res> {
  _$JobListDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobListData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? main_category_id = null,
    Object? salary_amount = null,
    Object? salary = null,
    Object? salary_type_id = null,
    Object? salary_range_id = null,
    Object? user_name = null,
    Object? designation = null,
    Object? address = null,
    Object? profile_image = null,
    Object? main_category_name = null,
    Object? available_status = null,
    Object? selected_status = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? skill = null,
    Object? job_role = null,
    Object? cin_no = null,
    Object? image = null,
    Object? job_request_date = null,
    Object? job_request_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? created_date = null,
    Object? name = null,
    Object? company_name = null,
    Object? created_at = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? job_title = null,
    Object? job_id = null,
    Object? apply_status = null,
    Object? recently_added = null,
    Object? save_status = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_amount: null == salary_amount
                ? _value.salary_amount
                : salary_amount // ignore: cast_nullable_to_non_nullable
                      as String,
            salary: null == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type_id: null == salary_type_id
                ? _value.salary_type_id
                : salary_type_id // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_range_id: null == salary_range_id
                ? _value.salary_range_id
                : salary_range_id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_name: null == main_category_name
                ? _value.main_category_name
                : main_category_name // ignore: cast_nullable_to_non_nullable
                      as String,
            available_status: null == available_status
                ? _value.available_status
                : available_status // ignore: cast_nullable_to_non_nullable
                      as String,
            selected_status: null == selected_status
                ? _value.selected_status
                : selected_status // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile_no: null == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            job_role: null == job_role
                ? _value.job_role
                : job_role // ignore: cast_nullable_to_non_nullable
                      as String,
            cin_no: null == cin_no
                ? _value.cin_no
                : cin_no // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            job_request_date: null == job_request_date
                ? _value.job_request_date
                : job_request_date // ignore: cast_nullable_to_non_nullable
                      as String,
            job_request_id: null == job_request_id
                ? _value.job_request_id
                : job_request_id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String,
            created_date: null == created_date
                ? _value.created_date
                : created_date // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            created_at: null == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String,
            job_types: null == job_types
                ? _value.job_types
                : job_types // ignore: cast_nullable_to_non_nullable
                      as List<JobTypes>,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<Categories>,
            sub_categories: null == sub_categories
                ? _value.sub_categories
                : sub_categories // ignore: cast_nullable_to_non_nullable
                      as List<SubCategories>,
            job_title: null == job_title
                ? _value.job_title
                : job_title // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            apply_status: null == apply_status
                ? _value.apply_status
                : apply_status // ignore: cast_nullable_to_non_nullable
                      as String,
            recently_added: null == recently_added
                ? _value.recently_added
                : recently_added // ignore: cast_nullable_to_non_nullable
                      as bool,
            save_status: freezed == save_status
                ? _value.save_status
                : save_status // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobListDataImplCopyWith<$Res>
    implements $JobListDataCopyWith<$Res> {
  factory _$$JobListDataImplCopyWith(
    _$JobListDataImpl value,
    $Res Function(_$JobListDataImpl) then,
  ) = __$$JobListDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String user_id,
    @_StringConverter() String main_category_id,
    @_StringConverter() String salary_amount,
    @_StringConverter() String salary,
    @_StringConverter() String salary_type_id,
    @_StringConverter() String salary_range_id,
    String user_name,
    String designation,
    String address,
    String profile_image,
    String main_category_name,
    String available_status,
    String selected_status,
    String mobile_no,
    String email,
    String skill,
    String job_role,
    String cin_no,
    String image,
    String job_request_date,
    String job_request_id,
    String title,
    String description,
    String location,
    String created_date,
    String name,
    String company_name,
    String created_at,
    List<JobTypes> job_types,
    List<Categories> categories,
    List<SubCategories> sub_categories,
    String job_title,
    String job_id,
    String apply_status,
    bool recently_added,
    bool? save_status,
  });
}

/// @nodoc
class __$$JobListDataImplCopyWithImpl<$Res>
    extends _$JobListDataCopyWithImpl<$Res, _$JobListDataImpl>
    implements _$$JobListDataImplCopyWith<$Res> {
  __$$JobListDataImplCopyWithImpl(
    _$JobListDataImpl _value,
    $Res Function(_$JobListDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobListData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? main_category_id = null,
    Object? salary_amount = null,
    Object? salary = null,
    Object? salary_type_id = null,
    Object? salary_range_id = null,
    Object? user_name = null,
    Object? designation = null,
    Object? address = null,
    Object? profile_image = null,
    Object? main_category_name = null,
    Object? available_status = null,
    Object? selected_status = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? skill = null,
    Object? job_role = null,
    Object? cin_no = null,
    Object? image = null,
    Object? job_request_date = null,
    Object? job_request_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? created_date = null,
    Object? name = null,
    Object? company_name = null,
    Object? created_at = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? job_title = null,
    Object? job_id = null,
    Object? apply_status = null,
    Object? recently_added = null,
    Object? save_status = freezed,
  }) {
    return _then(
      _$JobListDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_amount: null == salary_amount
            ? _value.salary_amount
            : salary_amount // ignore: cast_nullable_to_non_nullable
                  as String,
        salary: null == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type_id: null == salary_type_id
            ? _value.salary_type_id
            : salary_type_id // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_range_id: null == salary_range_id
            ? _value.salary_range_id
            : salary_range_id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_name: null == main_category_name
            ? _value.main_category_name
            : main_category_name // ignore: cast_nullable_to_non_nullable
                  as String,
        available_status: null == available_status
            ? _value.available_status
            : available_status // ignore: cast_nullable_to_non_nullable
                  as String,
        selected_status: null == selected_status
            ? _value.selected_status
            : selected_status // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile_no: null == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        job_role: null == job_role
            ? _value.job_role
            : job_role // ignore: cast_nullable_to_non_nullable
                  as String,
        cin_no: null == cin_no
            ? _value.cin_no
            : cin_no // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        job_request_date: null == job_request_date
            ? _value.job_request_date
            : job_request_date // ignore: cast_nullable_to_non_nullable
                  as String,
        job_request_id: null == job_request_id
            ? _value.job_request_id
            : job_request_id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String,
        created_date: null == created_date
            ? _value.created_date
            : created_date // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        created_at: null == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String,
        job_types: null == job_types
            ? _value._job_types
            : job_types // ignore: cast_nullable_to_non_nullable
                  as List<JobTypes>,
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<Categories>,
        sub_categories: null == sub_categories
            ? _value._sub_categories
            : sub_categories // ignore: cast_nullable_to_non_nullable
                  as List<SubCategories>,
        job_title: null == job_title
            ? _value.job_title
            : job_title // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        apply_status: null == apply_status
            ? _value.apply_status
            : apply_status // ignore: cast_nullable_to_non_nullable
                  as String,
        recently_added: null == recently_added
            ? _value.recently_added
            : recently_added // ignore: cast_nullable_to_non_nullable
                  as bool,
        save_status: freezed == save_status
            ? _value.save_status
            : save_status // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobListDataImpl implements _JobListData {
  const _$JobListDataImpl({
    @_StringConverter() this.id = '',
    @_StringConverter() this.user_id = '',
    @_StringConverter() this.main_category_id = '',
    @_StringConverter() this.salary_amount = '',
    @_StringConverter() this.salary = '',
    @_StringConverter() this.salary_type_id = '',
    @_StringConverter() this.salary_range_id = '',
    this.user_name = '',
    this.designation = '',
    this.address = '',
    this.profile_image = '',
    this.main_category_name = '',
    this.available_status = '',
    this.selected_status = '',
    this.mobile_no = '',
    this.email = '',
    this.skill = '',
    this.job_role = '',
    this.cin_no = '',
    this.image = '',
    this.job_request_date = '',
    this.job_request_id = '',
    this.title = '',
    this.description = '',
    this.location = '',
    this.created_date = '',
    this.name = '',
    this.company_name = '',
    this.created_at = '',
    final List<JobTypes> job_types = const [],
    final List<Categories> categories = const [],
    final List<SubCategories> sub_categories = const [],
    this.job_title = '',
    this.job_id = '',
    this.apply_status = '',
    this.recently_added = false,
    this.save_status,
  }) : _job_types = job_types,
       _categories = categories,
       _sub_categories = sub_categories;

  factory _$JobListDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobListDataImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  @override
  @JsonKey()
  @_StringConverter()
  final String user_id;
  @override
  @JsonKey()
  @_StringConverter()
  final String main_category_id;
  @override
  @JsonKey()
  @_StringConverter()
  final String salary_amount;
  @override
  @JsonKey()
  @_StringConverter()
  final String salary;
  @override
  @JsonKey()
  @_StringConverter()
  final String salary_type_id;
  @override
  @JsonKey()
  @_StringConverter()
  final String salary_range_id;
  //@Default('') String user_id,
  @override
  @JsonKey()
  final String user_name;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String profile_image;
  //@Default('') String main_category_id,
  @override
  @JsonKey()
  final String main_category_name;
  //@Default('') String id,
  @override
  @JsonKey()
  final String available_status;
  @override
  @JsonKey()
  final String selected_status;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String skill;
  @override
  @JsonKey()
  final String job_role;
  // var in Kotlin — mutable UI state
  @override
  @JsonKey()
  final String cin_no;
  @override
  @JsonKey()
  final String image;
  @override
  @JsonKey()
  final String job_request_date;
  @override
  @JsonKey()
  final String job_request_id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String location;
  @override
  @JsonKey()
  final String created_date;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String company_name;
  //@Default('') String salary_amount,
  //@Default('') String salary,
  //@Default('') String salary_type,
  //@Default('') String salary_type_id,
  //@Default('') String salary_range_id,
  @override
  @JsonKey()
  final String created_at;
  final List<JobTypes> _job_types;
  @override
  @JsonKey()
  List<JobTypes> get job_types {
    if (_job_types is EqualUnmodifiableListView) return _job_types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_job_types);
  }

  final List<Categories> _categories;
  @override
  @JsonKey()
  List<Categories> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<SubCategories> _sub_categories;
  @override
  @JsonKey()
  List<SubCategories> get sub_categories {
    if (_sub_categories is EqualUnmodifiableListView) return _sub_categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sub_categories);
  }

  @override
  @JsonKey()
  final String job_title;
  @override
  @JsonKey()
  final String job_id;
  @override
  @JsonKey()
  final String apply_status;
  @override
  @JsonKey()
  final bool recently_added;
  @override
  final bool? save_status;

  @override
  String toString() {
    return 'JobListData(id: $id, user_id: $user_id, main_category_id: $main_category_id, salary_amount: $salary_amount, salary: $salary, salary_type_id: $salary_type_id, salary_range_id: $salary_range_id, user_name: $user_name, designation: $designation, address: $address, profile_image: $profile_image, main_category_name: $main_category_name, available_status: $available_status, selected_status: $selected_status, mobile_no: $mobile_no, email: $email, skill: $skill, job_role: $job_role, cin_no: $cin_no, image: $image, job_request_date: $job_request_date, job_request_id: $job_request_id, title: $title, description: $description, location: $location, created_date: $created_date, name: $name, company_name: $company_name, created_at: $created_at, job_types: $job_types, categories: $categories, sub_categories: $sub_categories, job_title: $job_title, job_id: $job_id, apply_status: $apply_status, recently_added: $recently_added, save_status: $save_status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobListDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.salary_amount, salary_amount) ||
                other.salary_amount == salary_amount) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.salary_type_id, salary_type_id) ||
                other.salary_type_id == salary_type_id) &&
            (identical(other.salary_range_id, salary_range_id) ||
                other.salary_range_id == salary_range_id) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.main_category_name, main_category_name) ||
                other.main_category_name == main_category_name) &&
            (identical(other.available_status, available_status) ||
                other.available_status == available_status) &&
            (identical(other.selected_status, selected_status) ||
                other.selected_status == selected_status) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.job_role, job_role) ||
                other.job_role == job_role) &&
            (identical(other.cin_no, cin_no) || other.cin_no == cin_no) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.job_request_date, job_request_date) ||
                other.job_request_date == job_request_date) &&
            (identical(other.job_request_id, job_request_id) ||
                other.job_request_id == job_request_id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.created_date, created_date) ||
                other.created_date == created_date) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            const DeepCollectionEquality().equals(
              other._job_types,
              _job_types,
            ) &&
            const DeepCollectionEquality().equals(
              other._categories,
              _categories,
            ) &&
            const DeepCollectionEquality().equals(
              other._sub_categories,
              _sub_categories,
            ) &&
            (identical(other.job_title, job_title) ||
                other.job_title == job_title) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.apply_status, apply_status) ||
                other.apply_status == apply_status) &&
            (identical(other.recently_added, recently_added) ||
                other.recently_added == recently_added) &&
            (identical(other.save_status, save_status) ||
                other.save_status == save_status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    user_id,
    main_category_id,
    salary_amount,
    salary,
    salary_type_id,
    salary_range_id,
    user_name,
    designation,
    address,
    profile_image,
    main_category_name,
    available_status,
    selected_status,
    mobile_no,
    email,
    skill,
    job_role,
    cin_no,
    image,
    job_request_date,
    job_request_id,
    title,
    description,
    location,
    created_date,
    name,
    company_name,
    created_at,
    const DeepCollectionEquality().hash(_job_types),
    const DeepCollectionEquality().hash(_categories),
    const DeepCollectionEquality().hash(_sub_categories),
    job_title,
    job_id,
    apply_status,
    recently_added,
    save_status,
  ]);

  /// Create a copy of JobListData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobListDataImplCopyWith<_$JobListDataImpl> get copyWith =>
      __$$JobListDataImplCopyWithImpl<_$JobListDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobListDataImplToJson(this);
  }
}

abstract class _JobListData implements JobListData {
  const factory _JobListData({
    @_StringConverter() final String id,
    @_StringConverter() final String user_id,
    @_StringConverter() final String main_category_id,
    @_StringConverter() final String salary_amount,
    @_StringConverter() final String salary,
    @_StringConverter() final String salary_type_id,
    @_StringConverter() final String salary_range_id,
    final String user_name,
    final String designation,
    final String address,
    final String profile_image,
    final String main_category_name,
    final String available_status,
    final String selected_status,
    final String mobile_no,
    final String email,
    final String skill,
    final String job_role,
    final String cin_no,
    final String image,
    final String job_request_date,
    final String job_request_id,
    final String title,
    final String description,
    final String location,
    final String created_date,
    final String name,
    final String company_name,
    final String created_at,
    final List<JobTypes> job_types,
    final List<Categories> categories,
    final List<SubCategories> sub_categories,
    final String job_title,
    final String job_id,
    final String apply_status,
    final bool recently_added,
    final bool? save_status,
  }) = _$JobListDataImpl;

  factory _JobListData.fromJson(Map<String, dynamic> json) =
      _$JobListDataImpl.fromJson;

  @override
  @_StringConverter()
  String get id;
  @override
  @_StringConverter()
  String get user_id;
  @override
  @_StringConverter()
  String get main_category_id;
  @override
  @_StringConverter()
  String get salary_amount;
  @override
  @_StringConverter()
  String get salary;
  @override
  @_StringConverter()
  String get salary_type_id;
  @override
  @_StringConverter()
  String get salary_range_id; //@Default('') String user_id,
  @override
  String get user_name;
  @override
  String get designation;
  @override
  String get address;
  @override
  String get profile_image; //@Default('') String main_category_id,
  @override
  String get main_category_name; //@Default('') String id,
  @override
  String get available_status;
  @override
  String get selected_status;
  @override
  String get mobile_no;
  @override
  String get email;
  @override
  String get skill;
  @override
  String get job_role; // var in Kotlin — mutable UI state
  @override
  String get cin_no;
  @override
  String get image;
  @override
  String get job_request_date;
  @override
  String get job_request_id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get location;
  @override
  String get created_date;
  @override
  String get name;
  @override
  String get company_name; //@Default('') String salary_amount,
  //@Default('') String salary,
  //@Default('') String salary_type,
  //@Default('') String salary_type_id,
  //@Default('') String salary_range_id,
  @override
  String get created_at;
  @override
  List<JobTypes> get job_types;
  @override
  List<Categories> get categories;
  @override
  List<SubCategories> get sub_categories;
  @override
  String get job_title;
  @override
  String get job_id;
  @override
  String get apply_status;
  @override
  bool get recently_added;
  @override
  bool? get save_status;

  /// Create a copy of JobListData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobListDataImplCopyWith<_$JobListDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobTypes _$JobTypesFromJson(Map<String, dynamic> json) {
  return _JobTypes.fromJson(json);
}

/// @nodoc
mixin _$JobTypes {
  @_StringConverter()
  String get job_type_ids => throw _privateConstructorUsedError; //@Default(0) int job_type_ids,
  String get job_type_names => throw _privateConstructorUsedError;

  /// Serializes this JobTypes to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobTypes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobTypesCopyWith<JobTypes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobTypesCopyWith<$Res> {
  factory $JobTypesCopyWith(JobTypes value, $Res Function(JobTypes) then) =
      _$JobTypesCopyWithImpl<$Res, JobTypes>;
  @useResult
  $Res call({@_StringConverter() String job_type_ids, String job_type_names});
}

/// @nodoc
class _$JobTypesCopyWithImpl<$Res, $Val extends JobTypes>
    implements $JobTypesCopyWith<$Res> {
  _$JobTypesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobTypes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? job_type_ids = null, Object? job_type_names = null}) {
    return _then(
      _value.copyWith(
            job_type_ids: null == job_type_ids
                ? _value.job_type_ids
                : job_type_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            job_type_names: null == job_type_names
                ? _value.job_type_names
                : job_type_names // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobTypesImplCopyWith<$Res>
    implements $JobTypesCopyWith<$Res> {
  factory _$$JobTypesImplCopyWith(
    _$JobTypesImpl value,
    $Res Function(_$JobTypesImpl) then,
  ) = __$$JobTypesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@_StringConverter() String job_type_ids, String job_type_names});
}

/// @nodoc
class __$$JobTypesImplCopyWithImpl<$Res>
    extends _$JobTypesCopyWithImpl<$Res, _$JobTypesImpl>
    implements _$$JobTypesImplCopyWith<$Res> {
  __$$JobTypesImplCopyWithImpl(
    _$JobTypesImpl _value,
    $Res Function(_$JobTypesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobTypes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? job_type_ids = null, Object? job_type_names = null}) {
    return _then(
      _$JobTypesImpl(
        job_type_ids: null == job_type_ids
            ? _value.job_type_ids
            : job_type_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        job_type_names: null == job_type_names
            ? _value.job_type_names
            : job_type_names // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobTypesImpl implements _JobTypes {
  const _$JobTypesImpl({
    @_StringConverter() this.job_type_ids = '',
    this.job_type_names = '',
  });

  factory _$JobTypesImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobTypesImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String job_type_ids;
  //@Default(0) int job_type_ids,
  @override
  @JsonKey()
  final String job_type_names;

  @override
  String toString() {
    return 'JobTypes(job_type_ids: $job_type_ids, job_type_names: $job_type_names)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobTypesImpl &&
            (identical(other.job_type_ids, job_type_ids) ||
                other.job_type_ids == job_type_ids) &&
            (identical(other.job_type_names, job_type_names) ||
                other.job_type_names == job_type_names));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, job_type_ids, job_type_names);

  /// Create a copy of JobTypes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobTypesImplCopyWith<_$JobTypesImpl> get copyWith =>
      __$$JobTypesImplCopyWithImpl<_$JobTypesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobTypesImplToJson(this);
  }
}

abstract class _JobTypes implements JobTypes {
  const factory _JobTypes({
    @_StringConverter() final String job_type_ids,
    final String job_type_names,
  }) = _$JobTypesImpl;

  factory _JobTypes.fromJson(Map<String, dynamic> json) =
      _$JobTypesImpl.fromJson;

  @override
  @_StringConverter()
  String get job_type_ids; //@Default(0) int job_type_ids,
  @override
  String get job_type_names;

  /// Create a copy of JobTypes
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobTypesImplCopyWith<_$JobTypesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Categories _$CategoriesFromJson(Map<String, dynamic> json) {
  return _Categories.fromJson(json);
}

/// @nodoc
mixin _$Categories {
  @_StringConverter()
  String get category_ids => throw _privateConstructorUsedError; // Categories & Category
  @_StringConverter()
  String get vacancies => throw _privateConstructorUsedError; // Categories & Category
  //@Default(0) int category_ids,
  String get category_names =>
      throw _privateConstructorUsedError; //@Default('') String vacancies, // String in Kotlin
  String get name => throw _privateConstructorUsedError;

  /// Serializes this Categories to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Categories
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoriesCopyWith<Categories> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoriesCopyWith<$Res> {
  factory $CategoriesCopyWith(
    Categories value,
    $Res Function(Categories) then,
  ) = _$CategoriesCopyWithImpl<$Res, Categories>;
  @useResult
  $Res call({
    @_StringConverter() String category_ids,
    @_StringConverter() String vacancies,
    String category_names,
    String name,
  });
}

/// @nodoc
class _$CategoriesCopyWithImpl<$Res, $Val extends Categories>
    implements $CategoriesCopyWith<$Res> {
  _$CategoriesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Categories
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category_ids = null,
    Object? vacancies = null,
    Object? category_names = null,
    Object? name = null,
  }) {
    return _then(
      _value.copyWith(
            category_ids: null == category_ids
                ? _value.category_ids
                : category_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as String,
            category_names: null == category_names
                ? _value.category_names
                : category_names // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoriesImplCopyWith<$Res>
    implements $CategoriesCopyWith<$Res> {
  factory _$$CategoriesImplCopyWith(
    _$CategoriesImpl value,
    $Res Function(_$CategoriesImpl) then,
  ) = __$$CategoriesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String category_ids,
    @_StringConverter() String vacancies,
    String category_names,
    String name,
  });
}

/// @nodoc
class __$$CategoriesImplCopyWithImpl<$Res>
    extends _$CategoriesCopyWithImpl<$Res, _$CategoriesImpl>
    implements _$$CategoriesImplCopyWith<$Res> {
  __$$CategoriesImplCopyWithImpl(
    _$CategoriesImpl _value,
    $Res Function(_$CategoriesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Categories
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category_ids = null,
    Object? vacancies = null,
    Object? category_names = null,
    Object? name = null,
  }) {
    return _then(
      _$CategoriesImpl(
        category_ids: null == category_ids
            ? _value.category_ids
            : category_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as String,
        category_names: null == category_names
            ? _value.category_names
            : category_names // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoriesImpl implements _Categories {
  const _$CategoriesImpl({
    @_StringConverter() this.category_ids = '',
    @_StringConverter() this.vacancies = '',
    this.category_names = '',
    this.name = '',
  });

  factory _$CategoriesImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoriesImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String category_ids;
  // Categories & Category
  @override
  @JsonKey()
  @_StringConverter()
  final String vacancies;
  // Categories & Category
  //@Default(0) int category_ids,
  @override
  @JsonKey()
  final String category_names;
  //@Default('') String vacancies, // String in Kotlin
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'Categories(category_ids: $category_ids, vacancies: $vacancies, category_names: $category_names, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoriesImpl &&
            (identical(other.category_ids, category_ids) ||
                other.category_ids == category_ids) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies) &&
            (identical(other.category_names, category_names) ||
                other.category_names == category_names) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category_ids, vacancies, category_names, name);

  /// Create a copy of Categories
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoriesImplCopyWith<_$CategoriesImpl> get copyWith =>
      __$$CategoriesImplCopyWithImpl<_$CategoriesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoriesImplToJson(this);
  }
}

abstract class _Categories implements Categories {
  const factory _Categories({
    @_StringConverter() final String category_ids,
    @_StringConverter() final String vacancies,
    final String category_names,
    final String name,
  }) = _$CategoriesImpl;

  factory _Categories.fromJson(Map<String, dynamic> json) =
      _$CategoriesImpl.fromJson;

  @override
  @_StringConverter()
  String get category_ids; // Categories & Category
  @override
  @_StringConverter()
  String get vacancies; // Categories & Category
  //@Default(0) int category_ids,
  @override
  String get category_names; //@Default('') String vacancies, // String in Kotlin
  @override
  String get name;

  /// Create a copy of Categories
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoriesImplCopyWith<_$CategoriesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubCategories _$SubCategoriesFromJson(Map<String, dynamic> json) {
  return _SubCategories.fromJson(json);
}

/// @nodoc
mixin _$SubCategories {
  @_StringConverter()
  String get sub_category_ids => throw _privateConstructorUsedError; // SubCategories & SubCategory
  //@Default(0) int sub_category_ids,
  String get sub_category_names => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this SubCategories to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubCategories
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubCategoriesCopyWith<SubCategories> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubCategoriesCopyWith<$Res> {
  factory $SubCategoriesCopyWith(
    SubCategories value,
    $Res Function(SubCategories) then,
  ) = _$SubCategoriesCopyWithImpl<$Res, SubCategories>;
  @useResult
  $Res call({
    @_StringConverter() String sub_category_ids,
    String sub_category_names,
    String name,
  });
}

/// @nodoc
class _$SubCategoriesCopyWithImpl<$Res, $Val extends SubCategories>
    implements $SubCategoriesCopyWith<$Res> {
  _$SubCategoriesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubCategories
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sub_category_ids = null,
    Object? sub_category_names = null,
    Object? name = null,
  }) {
    return _then(
      _value.copyWith(
            sub_category_ids: null == sub_category_ids
                ? _value.sub_category_ids
                : sub_category_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            sub_category_names: null == sub_category_names
                ? _value.sub_category_names
                : sub_category_names // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubCategoriesImplCopyWith<$Res>
    implements $SubCategoriesCopyWith<$Res> {
  factory _$$SubCategoriesImplCopyWith(
    _$SubCategoriesImpl value,
    $Res Function(_$SubCategoriesImpl) then,
  ) = __$$SubCategoriesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String sub_category_ids,
    String sub_category_names,
    String name,
  });
}

/// @nodoc
class __$$SubCategoriesImplCopyWithImpl<$Res>
    extends _$SubCategoriesCopyWithImpl<$Res, _$SubCategoriesImpl>
    implements _$$SubCategoriesImplCopyWith<$Res> {
  __$$SubCategoriesImplCopyWithImpl(
    _$SubCategoriesImpl _value,
    $Res Function(_$SubCategoriesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubCategories
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sub_category_ids = null,
    Object? sub_category_names = null,
    Object? name = null,
  }) {
    return _then(
      _$SubCategoriesImpl(
        sub_category_ids: null == sub_category_ids
            ? _value.sub_category_ids
            : sub_category_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        sub_category_names: null == sub_category_names
            ? _value.sub_category_names
            : sub_category_names // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCategoriesImpl implements _SubCategories {
  const _$SubCategoriesImpl({
    @_StringConverter() this.sub_category_ids = '',
    this.sub_category_names = '',
    this.name = '',
  });

  factory _$SubCategoriesImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoriesImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String sub_category_ids;
  // SubCategories & SubCategory
  //@Default(0) int sub_category_ids,
  @override
  @JsonKey()
  final String sub_category_names;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'SubCategories(sub_category_ids: $sub_category_ids, sub_category_names: $sub_category_names, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCategoriesImpl &&
            (identical(other.sub_category_ids, sub_category_ids) ||
                other.sub_category_ids == sub_category_ids) &&
            (identical(other.sub_category_names, sub_category_names) ||
                other.sub_category_names == sub_category_names) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sub_category_ids, sub_category_names, name);

  /// Create a copy of SubCategories
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubCategoriesImplCopyWith<_$SubCategoriesImpl> get copyWith =>
      __$$SubCategoriesImplCopyWithImpl<_$SubCategoriesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubCategoriesImplToJson(this);
  }
}

abstract class _SubCategories implements SubCategories {
  const factory _SubCategories({
    @_StringConverter() final String sub_category_ids,
    final String sub_category_names,
    final String name,
  }) = _$SubCategoriesImpl;

  factory _SubCategories.fromJson(Map<String, dynamic> json) =
      _$SubCategoriesImpl.fromJson;

  @override
  @_StringConverter()
  String get sub_category_ids; // SubCategories & SubCategory
  //@Default(0) int sub_category_ids,
  @override
  String get sub_category_names;
  @override
  String get name;

  /// Create a copy of SubCategories
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoriesImplCopyWith<_$SubCategoriesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GotJobData _$GotJobDataFromJson(Map<String, dynamic> json) {
  return _GotJobData.fromJson(json);
}

/// @nodoc
mixin _$GotJobData {
  String get id => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  String get employee_id => throw _privateConstructorUsedError;
  String get employer_id => throw _privateConstructorUsedError;
  String get employee_name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get job_title => throw _privateConstructorUsedError;
  String get salary => throw _privateConstructorUsedError;
  String get salary_type => throw _privateConstructorUsedError;
  String get salary_amount => throw _privateConstructorUsedError;
  String get select_status => throw _privateConstructorUsedError;
  String get selection_id => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;

  /// Serializes this GotJobData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GotJobData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GotJobDataCopyWith<GotJobData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GotJobDataCopyWith<$Res> {
  factory $GotJobDataCopyWith(
    GotJobData value,
    $Res Function(GotJobData) then,
  ) = _$GotJobDataCopyWithImpl<$Res, GotJobData>;
  @useResult
  $Res call({
    String id,
    String job_id,
    String employee_id,
    String employer_id,
    String employee_name,
    String address,
    String designation,
    String profile_image,
    String job_title,
    String salary,
    String salary_type,
    String salary_amount,
    String select_status,
    String selection_id,
    String company_name,
  });
}

/// @nodoc
class _$GotJobDataCopyWithImpl<$Res, $Val extends GotJobData>
    implements $GotJobDataCopyWith<$Res> {
  _$GotJobDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GotJobData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? job_id = null,
    Object? employee_id = null,
    Object? employer_id = null,
    Object? employee_name = null,
    Object? address = null,
    Object? designation = null,
    Object? profile_image = null,
    Object? job_title = null,
    Object? salary = null,
    Object? salary_type = null,
    Object? salary_amount = null,
    Object? select_status = null,
    Object? selection_id = null,
    Object? company_name = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            employee_id: null == employee_id
                ? _value.employee_id
                : employee_id // ignore: cast_nullable_to_non_nullable
                      as String,
            employer_id: null == employer_id
                ? _value.employer_id
                : employer_id // ignore: cast_nullable_to_non_nullable
                      as String,
            employee_name: null == employee_name
                ? _value.employee_name
                : employee_name // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            job_title: null == job_title
                ? _value.job_title
                : job_title // ignore: cast_nullable_to_non_nullable
                      as String,
            salary: null == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type: null == salary_type
                ? _value.salary_type
                : salary_type // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_amount: null == salary_amount
                ? _value.salary_amount
                : salary_amount // ignore: cast_nullable_to_non_nullable
                      as String,
            select_status: null == select_status
                ? _value.select_status
                : select_status // ignore: cast_nullable_to_non_nullable
                      as String,
            selection_id: null == selection_id
                ? _value.selection_id
                : selection_id // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GotJobDataImplCopyWith<$Res>
    implements $GotJobDataCopyWith<$Res> {
  factory _$$GotJobDataImplCopyWith(
    _$GotJobDataImpl value,
    $Res Function(_$GotJobDataImpl) then,
  ) = __$$GotJobDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String job_id,
    String employee_id,
    String employer_id,
    String employee_name,
    String address,
    String designation,
    String profile_image,
    String job_title,
    String salary,
    String salary_type,
    String salary_amount,
    String select_status,
    String selection_id,
    String company_name,
  });
}

/// @nodoc
class __$$GotJobDataImplCopyWithImpl<$Res>
    extends _$GotJobDataCopyWithImpl<$Res, _$GotJobDataImpl>
    implements _$$GotJobDataImplCopyWith<$Res> {
  __$$GotJobDataImplCopyWithImpl(
    _$GotJobDataImpl _value,
    $Res Function(_$GotJobDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GotJobData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? job_id = null,
    Object? employee_id = null,
    Object? employer_id = null,
    Object? employee_name = null,
    Object? address = null,
    Object? designation = null,
    Object? profile_image = null,
    Object? job_title = null,
    Object? salary = null,
    Object? salary_type = null,
    Object? salary_amount = null,
    Object? select_status = null,
    Object? selection_id = null,
    Object? company_name = null,
  }) {
    return _then(
      _$GotJobDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        employee_id: null == employee_id
            ? _value.employee_id
            : employee_id // ignore: cast_nullable_to_non_nullable
                  as String,
        employer_id: null == employer_id
            ? _value.employer_id
            : employer_id // ignore: cast_nullable_to_non_nullable
                  as String,
        employee_name: null == employee_name
            ? _value.employee_name
            : employee_name // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        job_title: null == job_title
            ? _value.job_title
            : job_title // ignore: cast_nullable_to_non_nullable
                  as String,
        salary: null == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type: null == salary_type
            ? _value.salary_type
            : salary_type // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_amount: null == salary_amount
            ? _value.salary_amount
            : salary_amount // ignore: cast_nullable_to_non_nullable
                  as String,
        select_status: null == select_status
            ? _value.select_status
            : select_status // ignore: cast_nullable_to_non_nullable
                  as String,
        selection_id: null == selection_id
            ? _value.selection_id
            : selection_id // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GotJobDataImpl implements _GotJobData {
  const _$GotJobDataImpl({
    this.id = '',
    this.job_id = '',
    this.employee_id = '',
    this.employer_id = '',
    this.employee_name = '',
    this.address = '',
    this.designation = '',
    this.profile_image = '',
    this.job_title = '',
    this.salary = '',
    this.salary_type = '',
    this.salary_amount = '',
    this.select_status = '',
    this.selection_id = '',
    this.company_name = '',
  });

  factory _$GotJobDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$GotJobDataImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String job_id;
  @override
  @JsonKey()
  final String employee_id;
  @override
  @JsonKey()
  final String employer_id;
  @override
  @JsonKey()
  final String employee_name;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String profile_image;
  @override
  @JsonKey()
  final String job_title;
  @override
  @JsonKey()
  final String salary;
  @override
  @JsonKey()
  final String salary_type;
  @override
  @JsonKey()
  final String salary_amount;
  @override
  @JsonKey()
  final String select_status;
  @override
  @JsonKey()
  final String selection_id;
  @override
  @JsonKey()
  final String company_name;

  @override
  String toString() {
    return 'GotJobData(id: $id, job_id: $job_id, employee_id: $employee_id, employer_id: $employer_id, employee_name: $employee_name, address: $address, designation: $designation, profile_image: $profile_image, job_title: $job_title, salary: $salary, salary_type: $salary_type, salary_amount: $salary_amount, select_status: $select_status, selection_id: $selection_id, company_name: $company_name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GotJobDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.employee_id, employee_id) ||
                other.employee_id == employee_id) &&
            (identical(other.employer_id, employer_id) ||
                other.employer_id == employer_id) &&
            (identical(other.employee_name, employee_name) ||
                other.employee_name == employee_name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.job_title, job_title) ||
                other.job_title == job_title) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.salary_type, salary_type) ||
                other.salary_type == salary_type) &&
            (identical(other.salary_amount, salary_amount) ||
                other.salary_amount == salary_amount) &&
            (identical(other.select_status, select_status) ||
                other.select_status == select_status) &&
            (identical(other.selection_id, selection_id) ||
                other.selection_id == selection_id) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    job_id,
    employee_id,
    employer_id,
    employee_name,
    address,
    designation,
    profile_image,
    job_title,
    salary,
    salary_type,
    salary_amount,
    select_status,
    selection_id,
    company_name,
  );

  /// Create a copy of GotJobData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GotJobDataImplCopyWith<_$GotJobDataImpl> get copyWith =>
      __$$GotJobDataImplCopyWithImpl<_$GotJobDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GotJobDataImplToJson(this);
  }
}

abstract class _GotJobData implements GotJobData {
  const factory _GotJobData({
    final String id,
    final String job_id,
    final String employee_id,
    final String employer_id,
    final String employee_name,
    final String address,
    final String designation,
    final String profile_image,
    final String job_title,
    final String salary,
    final String salary_type,
    final String salary_amount,
    final String select_status,
    final String selection_id,
    final String company_name,
  }) = _$GotJobDataImpl;

  factory _GotJobData.fromJson(Map<String, dynamic> json) =
      _$GotJobDataImpl.fromJson;

  @override
  String get id;
  @override
  String get job_id;
  @override
  String get employee_id;
  @override
  String get employer_id;
  @override
  String get employee_name;
  @override
  String get address;
  @override
  String get designation;
  @override
  String get profile_image;
  @override
  String get job_title;
  @override
  String get salary;
  @override
  String get salary_type;
  @override
  String get salary_amount;
  @override
  String get select_status;
  @override
  String get selection_id;
  @override
  String get company_name;

  /// Create a copy of GotJobData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GotJobDataImplCopyWith<_$GotJobDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobType _$JobTypeFromJson(Map<String, dynamic> json) {
  return _JobType.fromJson(json);
}

/// @nodoc
mixin _$JobType {
  //@Default(0) int job_type_ids,
  @_StringConverter()
  String get job_type_ids => throw _privateConstructorUsedError;
  String get job_type_names => throw _privateConstructorUsedError;

  /// Serializes this JobType to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobTypeCopyWith<JobType> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobTypeCopyWith<$Res> {
  factory $JobTypeCopyWith(JobType value, $Res Function(JobType) then) =
      _$JobTypeCopyWithImpl<$Res, JobType>;
  @useResult
  $Res call({@_StringConverter() String job_type_ids, String job_type_names});
}

/// @nodoc
class _$JobTypeCopyWithImpl<$Res, $Val extends JobType>
    implements $JobTypeCopyWith<$Res> {
  _$JobTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? job_type_ids = null, Object? job_type_names = null}) {
    return _then(
      _value.copyWith(
            job_type_ids: null == job_type_ids
                ? _value.job_type_ids
                : job_type_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            job_type_names: null == job_type_names
                ? _value.job_type_names
                : job_type_names // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobTypeImplCopyWith<$Res> implements $JobTypeCopyWith<$Res> {
  factory _$$JobTypeImplCopyWith(
    _$JobTypeImpl value,
    $Res Function(_$JobTypeImpl) then,
  ) = __$$JobTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@_StringConverter() String job_type_ids, String job_type_names});
}

/// @nodoc
class __$$JobTypeImplCopyWithImpl<$Res>
    extends _$JobTypeCopyWithImpl<$Res, _$JobTypeImpl>
    implements _$$JobTypeImplCopyWith<$Res> {
  __$$JobTypeImplCopyWithImpl(
    _$JobTypeImpl _value,
    $Res Function(_$JobTypeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? job_type_ids = null, Object? job_type_names = null}) {
    return _then(
      _$JobTypeImpl(
        job_type_ids: null == job_type_ids
            ? _value.job_type_ids
            : job_type_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        job_type_names: null == job_type_names
            ? _value.job_type_names
            : job_type_names // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobTypeImpl implements _JobType {
  const _$JobTypeImpl({
    @_StringConverter() this.job_type_ids = '',
    this.job_type_names = '',
  });

  factory _$JobTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobTypeImplFromJson(json);

  //@Default(0) int job_type_ids,
  @override
  @JsonKey()
  @_StringConverter()
  final String job_type_ids;
  @override
  @JsonKey()
  final String job_type_names;

  @override
  String toString() {
    return 'JobType(job_type_ids: $job_type_ids, job_type_names: $job_type_names)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobTypeImpl &&
            (identical(other.job_type_ids, job_type_ids) ||
                other.job_type_ids == job_type_ids) &&
            (identical(other.job_type_names, job_type_names) ||
                other.job_type_names == job_type_names));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, job_type_ids, job_type_names);

  /// Create a copy of JobType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobTypeImplCopyWith<_$JobTypeImpl> get copyWith =>
      __$$JobTypeImplCopyWithImpl<_$JobTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobTypeImplToJson(this);
  }
}

abstract class _JobType implements JobType {
  const factory _JobType({
    @_StringConverter() final String job_type_ids,
    final String job_type_names,
  }) = _$JobTypeImpl;

  factory _JobType.fromJson(Map<String, dynamic> json) = _$JobTypeImpl.fromJson;

  //@Default(0) int job_type_ids,
  @override
  @_StringConverter()
  String get job_type_ids;
  @override
  String get job_type_names;

  /// Create a copy of JobType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobTypeImplCopyWith<_$JobTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Category _$CategoryFromJson(Map<String, dynamic> json) {
  return _Category.fromJson(json);
}

/// @nodoc
mixin _$Category {
  @_StringConverter()
  String get category_ids => throw _privateConstructorUsedError; // Categories & Category
  @_StringConverter()
  String get vacancies => throw _privateConstructorUsedError; //@Default(0) int category_ids,
  String get category_names =>
      throw _privateConstructorUsedError; //@Default('') String vacancies,
  String get name => throw _privateConstructorUsedError;

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryCopyWith<Category> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryCopyWith<$Res> {
  factory $CategoryCopyWith(Category value, $Res Function(Category) then) =
      _$CategoryCopyWithImpl<$Res, Category>;
  @useResult
  $Res call({
    @_StringConverter() String category_ids,
    @_StringConverter() String vacancies,
    String category_names,
    String name,
  });
}

/// @nodoc
class _$CategoryCopyWithImpl<$Res, $Val extends Category>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category_ids = null,
    Object? vacancies = null,
    Object? category_names = null,
    Object? name = null,
  }) {
    return _then(
      _value.copyWith(
            category_ids: null == category_ids
                ? _value.category_ids
                : category_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as String,
            category_names: null == category_names
                ? _value.category_names
                : category_names // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryImplCopyWith<$Res>
    implements $CategoryCopyWith<$Res> {
  factory _$$CategoryImplCopyWith(
    _$CategoryImpl value,
    $Res Function(_$CategoryImpl) then,
  ) = __$$CategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String category_ids,
    @_StringConverter() String vacancies,
    String category_names,
    String name,
  });
}

/// @nodoc
class __$$CategoryImplCopyWithImpl<$Res>
    extends _$CategoryCopyWithImpl<$Res, _$CategoryImpl>
    implements _$$CategoryImplCopyWith<$Res> {
  __$$CategoryImplCopyWithImpl(
    _$CategoryImpl _value,
    $Res Function(_$CategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category_ids = null,
    Object? vacancies = null,
    Object? category_names = null,
    Object? name = null,
  }) {
    return _then(
      _$CategoryImpl(
        category_ids: null == category_ids
            ? _value.category_ids
            : category_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as String,
        category_names: null == category_names
            ? _value.category_names
            : category_names // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryImpl implements _Category {
  const _$CategoryImpl({
    @_StringConverter() this.category_ids = '',
    @_StringConverter() this.vacancies = '',
    this.category_names = '',
    this.name = '',
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String category_ids;
  // Categories & Category
  @override
  @JsonKey()
  @_StringConverter()
  final String vacancies;
  //@Default(0) int category_ids,
  @override
  @JsonKey()
  final String category_names;
  //@Default('') String vacancies,
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'Category(category_ids: $category_ids, vacancies: $vacancies, category_names: $category_names, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.category_ids, category_ids) ||
                other.category_ids == category_ids) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies) &&
            (identical(other.category_names, category_names) ||
                other.category_names == category_names) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category_ids, vacancies, category_names, name);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      __$$CategoryImplCopyWithImpl<_$CategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryImplToJson(this);
  }
}

abstract class _Category implements Category {
  const factory _Category({
    @_StringConverter() final String category_ids,
    @_StringConverter() final String vacancies,
    final String category_names,
    final String name,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  @_StringConverter()
  String get category_ids; // Categories & Category
  @override
  @_StringConverter()
  String get vacancies; //@Default(0) int category_ids,
  @override
  String get category_names; //@Default('') String vacancies,
  @override
  String get name;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubCategory _$SubCategoryFromJson(Map<String, dynamic> json) {
  return _SubCategory.fromJson(json);
}

/// @nodoc
mixin _$SubCategory {
  @_StringConverter()
  String get sub_category_ids => throw _privateConstructorUsedError; // SubCategories & SubCategory
  //@Default(0) int sub_category_ids,
  String get sub_category_names => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this SubCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubCategoryCopyWith<SubCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubCategoryCopyWith<$Res> {
  factory $SubCategoryCopyWith(
    SubCategory value,
    $Res Function(SubCategory) then,
  ) = _$SubCategoryCopyWithImpl<$Res, SubCategory>;
  @useResult
  $Res call({
    @_StringConverter() String sub_category_ids,
    String sub_category_names,
    String name,
  });
}

/// @nodoc
class _$SubCategoryCopyWithImpl<$Res, $Val extends SubCategory>
    implements $SubCategoryCopyWith<$Res> {
  _$SubCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sub_category_ids = null,
    Object? sub_category_names = null,
    Object? name = null,
  }) {
    return _then(
      _value.copyWith(
            sub_category_ids: null == sub_category_ids
                ? _value.sub_category_ids
                : sub_category_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            sub_category_names: null == sub_category_names
                ? _value.sub_category_names
                : sub_category_names // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubCategoryImplCopyWith<$Res>
    implements $SubCategoryCopyWith<$Res> {
  factory _$$SubCategoryImplCopyWith(
    _$SubCategoryImpl value,
    $Res Function(_$SubCategoryImpl) then,
  ) = __$$SubCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String sub_category_ids,
    String sub_category_names,
    String name,
  });
}

/// @nodoc
class __$$SubCategoryImplCopyWithImpl<$Res>
    extends _$SubCategoryCopyWithImpl<$Res, _$SubCategoryImpl>
    implements _$$SubCategoryImplCopyWith<$Res> {
  __$$SubCategoryImplCopyWithImpl(
    _$SubCategoryImpl _value,
    $Res Function(_$SubCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sub_category_ids = null,
    Object? sub_category_names = null,
    Object? name = null,
  }) {
    return _then(
      _$SubCategoryImpl(
        sub_category_ids: null == sub_category_ids
            ? _value.sub_category_ids
            : sub_category_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        sub_category_names: null == sub_category_names
            ? _value.sub_category_names
            : sub_category_names // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCategoryImpl implements _SubCategory {
  const _$SubCategoryImpl({
    @_StringConverter() this.sub_category_ids = '',
    this.sub_category_names = '',
    this.name = '',
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String sub_category_ids;
  // SubCategories & SubCategory
  //@Default(0) int sub_category_ids,
  @override
  @JsonKey()
  final String sub_category_names;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'SubCategory(sub_category_ids: $sub_category_ids, sub_category_names: $sub_category_names, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCategoryImpl &&
            (identical(other.sub_category_ids, sub_category_ids) ||
                other.sub_category_ids == sub_category_ids) &&
            (identical(other.sub_category_names, sub_category_names) ||
                other.sub_category_names == sub_category_names) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sub_category_ids, sub_category_names, name);

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      __$$SubCategoryImplCopyWithImpl<_$SubCategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubCategoryImplToJson(this);
  }
}

abstract class _SubCategory implements SubCategory {
  const factory _SubCategory({
    @_StringConverter() final String sub_category_ids,
    final String sub_category_names,
    final String name,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  @override
  @_StringConverter()
  String get sub_category_ids; // SubCategories & SubCategory
  //@Default(0) int sub_category_ids,
  @override
  String get sub_category_names;
  @override
  String get name;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmpData _$EmpDataFromJson(Map<String, dynamic> json) {
  return _EmpData.fromJson(json);
}

/// @nodoc
mixin _$EmpData {
  String? get job_request_id => throw _privateConstructorUsedError;
  String? get job_id => throw _privateConstructorUsedError;
  String? get job_request_status => throw _privateConstructorUsedError;
  String? get job_request_date => throw _privateConstructorUsedError;
  String? get status_date => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get user_name => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get select_status => throw _privateConstructorUsedError;
  String? get apply_status => throw _privateConstructorUsedError;
  String? get apply_date => throw _privateConstructorUsedError;

  /// Serializes this EmpData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmpData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmpDataCopyWith<EmpData> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmpDataCopyWith<$Res> {
  factory $EmpDataCopyWith(EmpData value, $Res Function(EmpData) then) =
      _$EmpDataCopyWithImpl<$Res, EmpData>;
  @useResult
  $Res call({
    String? job_request_id,
    String? job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    String user_id,
    String user_name,
    String mobile_no,
    String email,
    String? select_status,
    String? apply_status,
    String? apply_date,
  });
}

/// @nodoc
class _$EmpDataCopyWithImpl<$Res, $Val extends EmpData>
    implements $EmpDataCopyWith<$Res> {
  _$EmpDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmpData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? job_request_id = freezed,
    Object? job_id = freezed,
    Object? job_request_status = freezed,
    Object? job_request_date = freezed,
    Object? status_date = freezed,
    Object? user_id = null,
    Object? user_name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? select_status = freezed,
    Object? apply_status = freezed,
    Object? apply_date = freezed,
  }) {
    return _then(
      _value.copyWith(
            job_request_id: freezed == job_request_id
                ? _value.job_request_id
                : job_request_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_id: freezed == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_request_status: freezed == job_request_status
                ? _value.job_request_status
                : job_request_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_request_date: freezed == job_request_date
                ? _value.job_request_date
                : job_request_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            status_date: freezed == status_date
                ? _value.status_date
                : status_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile_no: null == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            select_status: freezed == select_status
                ? _value.select_status
                : select_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            apply_status: freezed == apply_status
                ? _value.apply_status
                : apply_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            apply_date: freezed == apply_date
                ? _value.apply_date
                : apply_date // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmpDataImplCopyWith<$Res> implements $EmpDataCopyWith<$Res> {
  factory _$$EmpDataImplCopyWith(
    _$EmpDataImpl value,
    $Res Function(_$EmpDataImpl) then,
  ) = __$$EmpDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? job_request_id,
    String? job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    String user_id,
    String user_name,
    String mobile_no,
    String email,
    String? select_status,
    String? apply_status,
    String? apply_date,
  });
}

/// @nodoc
class __$$EmpDataImplCopyWithImpl<$Res>
    extends _$EmpDataCopyWithImpl<$Res, _$EmpDataImpl>
    implements _$$EmpDataImplCopyWith<$Res> {
  __$$EmpDataImplCopyWithImpl(
    _$EmpDataImpl _value,
    $Res Function(_$EmpDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmpData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? job_request_id = freezed,
    Object? job_id = freezed,
    Object? job_request_status = freezed,
    Object? job_request_date = freezed,
    Object? status_date = freezed,
    Object? user_id = null,
    Object? user_name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? select_status = freezed,
    Object? apply_status = freezed,
    Object? apply_date = freezed,
  }) {
    return _then(
      _$EmpDataImpl(
        job_request_id: freezed == job_request_id
            ? _value.job_request_id
            : job_request_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_id: freezed == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_request_status: freezed == job_request_status
            ? _value.job_request_status
            : job_request_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_request_date: freezed == job_request_date
            ? _value.job_request_date
            : job_request_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        status_date: freezed == status_date
            ? _value.status_date
            : status_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile_no: null == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        select_status: freezed == select_status
            ? _value.select_status
            : select_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        apply_status: freezed == apply_status
            ? _value.apply_status
            : apply_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        apply_date: freezed == apply_date
            ? _value.apply_date
            : apply_date // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmpDataImpl implements _EmpData {
  const _$EmpDataImpl({
    this.job_request_id,
    this.job_id,
    this.job_request_status,
    this.job_request_date,
    this.status_date,
    this.user_id = '',
    this.user_name = '',
    this.mobile_no = '',
    this.email = '',
    this.select_status,
    this.apply_status,
    this.apply_date,
  });

  factory _$EmpDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmpDataImplFromJson(json);

  @override
  final String? job_request_id;
  @override
  final String? job_id;
  @override
  final String? job_request_status;
  @override
  final String? job_request_date;
  @override
  final String? status_date;
  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String user_name;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  @JsonKey()
  final String email;
  @override
  final String? select_status;
  @override
  final String? apply_status;
  @override
  final String? apply_date;

  @override
  String toString() {
    return 'EmpData(job_request_id: $job_request_id, job_id: $job_id, job_request_status: $job_request_status, job_request_date: $job_request_date, status_date: $status_date, user_id: $user_id, user_name: $user_name, mobile_no: $mobile_no, email: $email, select_status: $select_status, apply_status: $apply_status, apply_date: $apply_date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmpDataImpl &&
            (identical(other.job_request_id, job_request_id) ||
                other.job_request_id == job_request_id) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.job_request_status, job_request_status) ||
                other.job_request_status == job_request_status) &&
            (identical(other.job_request_date, job_request_date) ||
                other.job_request_date == job_request_date) &&
            (identical(other.status_date, status_date) ||
                other.status_date == status_date) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.select_status, select_status) ||
                other.select_status == select_status) &&
            (identical(other.apply_status, apply_status) ||
                other.apply_status == apply_status) &&
            (identical(other.apply_date, apply_date) ||
                other.apply_date == apply_date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    job_request_id,
    job_id,
    job_request_status,
    job_request_date,
    status_date,
    user_id,
    user_name,
    mobile_no,
    email,
    select_status,
    apply_status,
    apply_date,
  );

  /// Create a copy of EmpData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmpDataImplCopyWith<_$EmpDataImpl> get copyWith =>
      __$$EmpDataImplCopyWithImpl<_$EmpDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmpDataImplToJson(this);
  }
}

abstract class _EmpData implements EmpData {
  const factory _EmpData({
    final String? job_request_id,
    final String? job_id,
    final String? job_request_status,
    final String? job_request_date,
    final String? status_date,
    final String user_id,
    final String user_name,
    final String mobile_no,
    final String email,
    final String? select_status,
    final String? apply_status,
    final String? apply_date,
  }) = _$EmpDataImpl;

  factory _EmpData.fromJson(Map<String, dynamic> json) = _$EmpDataImpl.fromJson;

  @override
  String? get job_request_id;
  @override
  String? get job_id;
  @override
  String? get job_request_status;
  @override
  String? get job_request_date;
  @override
  String? get status_date;
  @override
  String get user_id;
  @override
  String get user_name;
  @override
  String get mobile_no;
  @override
  String get email;
  @override
  String? get select_status;
  @override
  String? get apply_status;
  @override
  String? get apply_date;

  /// Create a copy of EmpData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmpDataImplCopyWith<_$EmpDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SkillData _$SkillDataFromJson(Map<String, dynamic> json) {
  return _SkillData.fromJson(json);
}

/// @nodoc
mixin _$SkillData {
  @_StringConverter()
  String get id => throw _privateConstructorUsedError; //@Default(0) int id,
  String get training_partner_name => throw _privateConstructorUsedError;
  String get training_center_name => throw _privateConstructorUsedError;
  String get training_center_address => throw _privateConstructorUsedError;
  String get district => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get sector_name => throw _privateConstructorUsedError;
  String get sector => throw _privateConstructorUsedError;
  String get skill_image => throw _privateConstructorUsedError;

  /// Serializes this SkillData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SkillData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SkillDataCopyWith<SkillData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SkillDataCopyWith<$Res> {
  factory $SkillDataCopyWith(SkillData value, $Res Function(SkillData) then) =
      _$SkillDataCopyWithImpl<$Res, SkillData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    String training_partner_name,
    String training_center_name,
    String training_center_address,
    String district,
    String state,
    String sector_name,
    String sector,
    String skill_image,
  });
}

/// @nodoc
class _$SkillDataCopyWithImpl<$Res, $Val extends SkillData>
    implements $SkillDataCopyWith<$Res> {
  _$SkillDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SkillData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? training_partner_name = null,
    Object? training_center_name = null,
    Object? training_center_address = null,
    Object? district = null,
    Object? state = null,
    Object? sector_name = null,
    Object? sector = null,
    Object? skill_image = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            training_partner_name: null == training_partner_name
                ? _value.training_partner_name
                : training_partner_name // ignore: cast_nullable_to_non_nullable
                      as String,
            training_center_name: null == training_center_name
                ? _value.training_center_name
                : training_center_name // ignore: cast_nullable_to_non_nullable
                      as String,
            training_center_address: null == training_center_address
                ? _value.training_center_address
                : training_center_address // ignore: cast_nullable_to_non_nullable
                      as String,
            district: null == district
                ? _value.district
                : district // ignore: cast_nullable_to_non_nullable
                      as String,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
            sector_name: null == sector_name
                ? _value.sector_name
                : sector_name // ignore: cast_nullable_to_non_nullable
                      as String,
            sector: null == sector
                ? _value.sector
                : sector // ignore: cast_nullable_to_non_nullable
                      as String,
            skill_image: null == skill_image
                ? _value.skill_image
                : skill_image // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SkillDataImplCopyWith<$Res>
    implements $SkillDataCopyWith<$Res> {
  factory _$$SkillDataImplCopyWith(
    _$SkillDataImpl value,
    $Res Function(_$SkillDataImpl) then,
  ) = __$$SkillDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    String training_partner_name,
    String training_center_name,
    String training_center_address,
    String district,
    String state,
    String sector_name,
    String sector,
    String skill_image,
  });
}

/// @nodoc
class __$$SkillDataImplCopyWithImpl<$Res>
    extends _$SkillDataCopyWithImpl<$Res, _$SkillDataImpl>
    implements _$$SkillDataImplCopyWith<$Res> {
  __$$SkillDataImplCopyWithImpl(
    _$SkillDataImpl _value,
    $Res Function(_$SkillDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SkillData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? training_partner_name = null,
    Object? training_center_name = null,
    Object? training_center_address = null,
    Object? district = null,
    Object? state = null,
    Object? sector_name = null,
    Object? sector = null,
    Object? skill_image = null,
  }) {
    return _then(
      _$SkillDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        training_partner_name: null == training_partner_name
            ? _value.training_partner_name
            : training_partner_name // ignore: cast_nullable_to_non_nullable
                  as String,
        training_center_name: null == training_center_name
            ? _value.training_center_name
            : training_center_name // ignore: cast_nullable_to_non_nullable
                  as String,
        training_center_address: null == training_center_address
            ? _value.training_center_address
            : training_center_address // ignore: cast_nullable_to_non_nullable
                  as String,
        district: null == district
            ? _value.district
            : district // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
        sector_name: null == sector_name
            ? _value.sector_name
            : sector_name // ignore: cast_nullable_to_non_nullable
                  as String,
        sector: null == sector
            ? _value.sector
            : sector // ignore: cast_nullable_to_non_nullable
                  as String,
        skill_image: null == skill_image
            ? _value.skill_image
            : skill_image // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SkillDataImpl implements _SkillData {
  const _$SkillDataImpl({
    @_StringConverter() this.id = '',
    this.training_partner_name = '',
    this.training_center_name = '',
    this.training_center_address = '',
    this.district = '',
    this.state = '',
    this.sector_name = '',
    this.sector = '',
    this.skill_image = '',
  });

  factory _$SkillDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SkillDataImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  //@Default(0) int id,
  @override
  @JsonKey()
  final String training_partner_name;
  @override
  @JsonKey()
  final String training_center_name;
  @override
  @JsonKey()
  final String training_center_address;
  @override
  @JsonKey()
  final String district;
  @override
  @JsonKey()
  final String state;
  @override
  @JsonKey()
  final String sector_name;
  @override
  @JsonKey()
  final String sector;
  @override
  @JsonKey()
  final String skill_image;

  @override
  String toString() {
    return 'SkillData(id: $id, training_partner_name: $training_partner_name, training_center_name: $training_center_name, training_center_address: $training_center_address, district: $district, state: $state, sector_name: $sector_name, sector: $sector, skill_image: $skill_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SkillDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.training_partner_name, training_partner_name) ||
                other.training_partner_name == training_partner_name) &&
            (identical(other.training_center_name, training_center_name) ||
                other.training_center_name == training_center_name) &&
            (identical(
                  other.training_center_address,
                  training_center_address,
                ) ||
                other.training_center_address == training_center_address) &&
            (identical(other.district, district) ||
                other.district == district) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.sector_name, sector_name) ||
                other.sector_name == sector_name) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.skill_image, skill_image) ||
                other.skill_image == skill_image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    training_partner_name,
    training_center_name,
    training_center_address,
    district,
    state,
    sector_name,
    sector,
    skill_image,
  );

  /// Create a copy of SkillData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SkillDataImplCopyWith<_$SkillDataImpl> get copyWith =>
      __$$SkillDataImplCopyWithImpl<_$SkillDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SkillDataImplToJson(this);
  }
}

abstract class _SkillData implements SkillData {
  const factory _SkillData({
    @_StringConverter() final String id,
    final String training_partner_name,
    final String training_center_name,
    final String training_center_address,
    final String district,
    final String state,
    final String sector_name,
    final String sector,
    final String skill_image,
  }) = _$SkillDataImpl;

  factory _SkillData.fromJson(Map<String, dynamic> json) =
      _$SkillDataImpl.fromJson;

  @override
  @_StringConverter()
  String get id; //@Default(0) int id,
  @override
  String get training_partner_name;
  @override
  String get training_center_name;
  @override
  String get training_center_address;
  @override
  String get district;
  @override
  String get state;
  @override
  String get sector_name;
  @override
  String get sector;
  @override
  String get skill_image;

  /// Create a copy of SkillData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SkillDataImplCopyWith<_$SkillDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AdsData _$AdsDataFromJson(Map<String, dynamic> json) {
  return _AdsData.fromJson(json);
}

/// @nodoc
mixin _$AdsData {
  @_StringConverter()
  String get id => throw _privateConstructorUsedError; //@Default(0) int id,
  String get section_name => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this AdsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdsDataCopyWith<AdsData> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdsDataCopyWith<$Res> {
  factory $AdsDataCopyWith(AdsData value, $Res Function(AdsData) then) =
      _$AdsDataCopyWithImpl<$Res, AdsData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    String section_name,
    String name,
    String image,
    String url,
    String status,
  });
}

/// @nodoc
class _$AdsDataCopyWithImpl<$Res, $Val extends AdsData>
    implements $AdsDataCopyWith<$Res> {
  _$AdsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? section_name = null,
    Object? name = null,
    Object? image = null,
    Object? url = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            section_name: null == section_name
                ? _value.section_name
                : section_name // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdsDataImplCopyWith<$Res> implements $AdsDataCopyWith<$Res> {
  factory _$$AdsDataImplCopyWith(
    _$AdsDataImpl value,
    $Res Function(_$AdsDataImpl) then,
  ) = __$$AdsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    String section_name,
    String name,
    String image,
    String url,
    String status,
  });
}

/// @nodoc
class __$$AdsDataImplCopyWithImpl<$Res>
    extends _$AdsDataCopyWithImpl<$Res, _$AdsDataImpl>
    implements _$$AdsDataImplCopyWith<$Res> {
  __$$AdsDataImplCopyWithImpl(
    _$AdsDataImpl _value,
    $Res Function(_$AdsDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? section_name = null,
    Object? name = null,
    Object? image = null,
    Object? url = null,
    Object? status = null,
  }) {
    return _then(
      _$AdsDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        section_name: null == section_name
            ? _value.section_name
            : section_name // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdsDataImpl implements _AdsData {
  const _$AdsDataImpl({
    @_StringConverter() this.id = '',
    this.section_name = '',
    this.name = '',
    this.image = '',
    this.url = '',
    this.status = '',
  });

  factory _$AdsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdsDataImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  //@Default(0) int id,
  @override
  @JsonKey()
  final String section_name;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String image;
  @override
  @JsonKey()
  final String url;
  @override
  @JsonKey()
  final String status;

  @override
  String toString() {
    return 'AdsData(id: $id, section_name: $section_name, name: $name, image: $image, url: $url, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdsDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.section_name, section_name) ||
                other.section_name == section_name) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, section_name, name, image, url, status);

  /// Create a copy of AdsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdsDataImplCopyWith<_$AdsDataImpl> get copyWith =>
      __$$AdsDataImplCopyWithImpl<_$AdsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdsDataImplToJson(this);
  }
}

abstract class _AdsData implements AdsData {
  const factory _AdsData({
    @_StringConverter() final String id,
    final String section_name,
    final String name,
    final String image,
    final String url,
    final String status,
  }) = _$AdsDataImpl;

  factory _AdsData.fromJson(Map<String, dynamic> json) = _$AdsDataImpl.fromJson;

  @override
  @_StringConverter()
  String get id; //@Default(0) int id,
  @override
  String get section_name;
  @override
  String get name;
  @override
  String get image;
  @override
  String get url;
  @override
  String get status;

  /// Create a copy of AdsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdsDataImplCopyWith<_$AdsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReelsData _$ReelsDataFromJson(Map<String, dynamic> json) {
  return _ReelsData.fromJson(json);
}

/// @nodoc
mixin _$ReelsData {
  @_StringConverter()
  String get id => throw _privateConstructorUsedError; //@Default(0) int id,
  String get thumbnail => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get videoLow => throw _privateConstructorUsedError;
  String get videoHigh => throw _privateConstructorUsedError;
  String get video => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this ReelsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReelsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReelsDataCopyWith<ReelsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReelsDataCopyWith<$Res> {
  factory $ReelsDataCopyWith(ReelsData value, $Res Function(ReelsData) then) =
      _$ReelsDataCopyWithImpl<$Res, ReelsData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    String thumbnail,
    String title,
    String videoLow,
    String videoHigh,
    String video,
    String status,
  });
}

/// @nodoc
class _$ReelsDataCopyWithImpl<$Res, $Val extends ReelsData>
    implements $ReelsDataCopyWith<$Res> {
  _$ReelsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReelsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? thumbnail = null,
    Object? title = null,
    Object? videoLow = null,
    Object? videoHigh = null,
    Object? video = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            thumbnail: null == thumbnail
                ? _value.thumbnail
                : thumbnail // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            videoLow: null == videoLow
                ? _value.videoLow
                : videoLow // ignore: cast_nullable_to_non_nullable
                      as String,
            videoHigh: null == videoHigh
                ? _value.videoHigh
                : videoHigh // ignore: cast_nullable_to_non_nullable
                      as String,
            video: null == video
                ? _value.video
                : video // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReelsDataImplCopyWith<$Res>
    implements $ReelsDataCopyWith<$Res> {
  factory _$$ReelsDataImplCopyWith(
    _$ReelsDataImpl value,
    $Res Function(_$ReelsDataImpl) then,
  ) = __$$ReelsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    String thumbnail,
    String title,
    String videoLow,
    String videoHigh,
    String video,
    String status,
  });
}

/// @nodoc
class __$$ReelsDataImplCopyWithImpl<$Res>
    extends _$ReelsDataCopyWithImpl<$Res, _$ReelsDataImpl>
    implements _$$ReelsDataImplCopyWith<$Res> {
  __$$ReelsDataImplCopyWithImpl(
    _$ReelsDataImpl _value,
    $Res Function(_$ReelsDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReelsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? thumbnail = null,
    Object? title = null,
    Object? videoLow = null,
    Object? videoHigh = null,
    Object? video = null,
    Object? status = null,
  }) {
    return _then(
      _$ReelsDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        thumbnail: null == thumbnail
            ? _value.thumbnail
            : thumbnail // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        videoLow: null == videoLow
            ? _value.videoLow
            : videoLow // ignore: cast_nullable_to_non_nullable
                  as String,
        videoHigh: null == videoHigh
            ? _value.videoHigh
            : videoHigh // ignore: cast_nullable_to_non_nullable
                  as String,
        video: null == video
            ? _value.video
            : video // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReelsDataImpl implements _ReelsData {
  const _$ReelsDataImpl({
    @_StringConverter() this.id = '',
    this.thumbnail = '',
    this.title = '',
    this.videoLow = '',
    this.videoHigh = '',
    this.video = '',
    this.status = '',
  });

  factory _$ReelsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReelsDataImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  //@Default(0) int id,
  @override
  @JsonKey()
  final String thumbnail;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String videoLow;
  @override
  @JsonKey()
  final String videoHigh;
  @override
  @JsonKey()
  final String video;
  @override
  @JsonKey()
  final String status;

  @override
  String toString() {
    return 'ReelsData(id: $id, thumbnail: $thumbnail, title: $title, videoLow: $videoLow, videoHigh: $videoHigh, video: $video, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReelsDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.thumbnail, thumbnail) ||
                other.thumbnail == thumbnail) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.videoLow, videoLow) ||
                other.videoLow == videoLow) &&
            (identical(other.videoHigh, videoHigh) ||
                other.videoHigh == videoHigh) &&
            (identical(other.video, video) || other.video == video) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    thumbnail,
    title,
    videoLow,
    videoHigh,
    video,
    status,
  );

  /// Create a copy of ReelsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReelsDataImplCopyWith<_$ReelsDataImpl> get copyWith =>
      __$$ReelsDataImplCopyWithImpl<_$ReelsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReelsDataImplToJson(this);
  }
}

abstract class _ReelsData implements ReelsData {
  const factory _ReelsData({
    @_StringConverter() final String id,
    final String thumbnail,
    final String title,
    final String videoLow,
    final String videoHigh,
    final String video,
    final String status,
  }) = _$ReelsDataImpl;

  factory _ReelsData.fromJson(Map<String, dynamic> json) =
      _$ReelsDataImpl.fromJson;

  @override
  @_StringConverter()
  String get id; //@Default(0) int id,
  @override
  String get thumbnail;
  @override
  String get title;
  @override
  String get videoLow;
  @override
  String get videoHigh;
  @override
  String get video;
  @override
  String get status;

  /// Create a copy of ReelsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReelsDataImplCopyWith<_$ReelsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuizData _$QuizDataFromJson(Map<String, dynamic> json) {
  return _QuizData.fromJson(json);
}

/// @nodoc
mixin _$QuizData {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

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
  $Res call({String id, String title, String image, String url});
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
    Object? id = null,
    Object? title = null,
    Object? image = null,
    Object? url = null,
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
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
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
  $Res call({String id, String title, String image, String url});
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
    Object? id = null,
    Object? title = null,
    Object? image = null,
    Object? url = null,
  }) {
    return _then(
      _$QuizDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizDataImpl implements _QuizData {
  const _$QuizDataImpl({
    this.id = '',
    this.title = '',
    this.image = '',
    this.url = '',
  });

  factory _$QuizDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizDataImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String image;
  @override
  @JsonKey()
  final String url;

  @override
  String toString() {
    return 'QuizData(id: $id, title: $title, image: $image, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, image, url);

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
    final String id,
    final String title,
    final String image,
    final String url,
  }) = _$QuizDataImpl;

  factory _QuizData.fromJson(Map<String, dynamic> json) =
      _$QuizDataImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get image;
  @override
  String get url;

  /// Create a copy of QuizData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizDataImplCopyWith<_$QuizDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ELearnData _$ELearnDataFromJson(Map<String, dynamic> json) {
  return _ELearnData.fromJson(json);
}

/// @nodoc
mixin _$ELearnData {
  @_StringConverter()
  String get id => throw _privateConstructorUsedError; //@Default(0) int id,
  String get e_learn_category_name => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get video_url => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this ELearnData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ELearnData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ELearnDataCopyWith<ELearnData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ELearnDataCopyWith<$Res> {
  factory $ELearnDataCopyWith(
    ELearnData value,
    $Res Function(ELearnData) then,
  ) = _$ELearnDataCopyWithImpl<$Res, ELearnData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    String e_learn_category_name,
    String title,
    String video_url,
    String status,
  });
}

/// @nodoc
class _$ELearnDataCopyWithImpl<$Res, $Val extends ELearnData>
    implements $ELearnDataCopyWith<$Res> {
  _$ELearnDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ELearnData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? e_learn_category_name = null,
    Object? title = null,
    Object? video_url = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            e_learn_category_name: null == e_learn_category_name
                ? _value.e_learn_category_name
                : e_learn_category_name // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            video_url: null == video_url
                ? _value.video_url
                : video_url // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ELearnDataImplCopyWith<$Res>
    implements $ELearnDataCopyWith<$Res> {
  factory _$$ELearnDataImplCopyWith(
    _$ELearnDataImpl value,
    $Res Function(_$ELearnDataImpl) then,
  ) = __$$ELearnDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    String e_learn_category_name,
    String title,
    String video_url,
    String status,
  });
}

/// @nodoc
class __$$ELearnDataImplCopyWithImpl<$Res>
    extends _$ELearnDataCopyWithImpl<$Res, _$ELearnDataImpl>
    implements _$$ELearnDataImplCopyWith<$Res> {
  __$$ELearnDataImplCopyWithImpl(
    _$ELearnDataImpl _value,
    $Res Function(_$ELearnDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ELearnData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? e_learn_category_name = null,
    Object? title = null,
    Object? video_url = null,
    Object? status = null,
  }) {
    return _then(
      _$ELearnDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        e_learn_category_name: null == e_learn_category_name
            ? _value.e_learn_category_name
            : e_learn_category_name // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        video_url: null == video_url
            ? _value.video_url
            : video_url // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ELearnDataImpl implements _ELearnData {
  const _$ELearnDataImpl({
    @_StringConverter() this.id = '',
    this.e_learn_category_name = '',
    this.title = '',
    this.video_url = '',
    this.status = '',
  });

  factory _$ELearnDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ELearnDataImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  //@Default(0) int id,
  @override
  @JsonKey()
  final String e_learn_category_name;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String video_url;
  @override
  @JsonKey()
  final String status;

  @override
  String toString() {
    return 'ELearnData(id: $id, e_learn_category_name: $e_learn_category_name, title: $title, video_url: $video_url, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ELearnDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.e_learn_category_name, e_learn_category_name) ||
                other.e_learn_category_name == e_learn_category_name) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.video_url, video_url) ||
                other.video_url == video_url) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    e_learn_category_name,
    title,
    video_url,
    status,
  );

  /// Create a copy of ELearnData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ELearnDataImplCopyWith<_$ELearnDataImpl> get copyWith =>
      __$$ELearnDataImplCopyWithImpl<_$ELearnDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ELearnDataImplToJson(this);
  }
}

abstract class _ELearnData implements ELearnData {
  const factory _ELearnData({
    @_StringConverter() final String id,
    final String e_learn_category_name,
    final String title,
    final String video_url,
    final String status,
  }) = _$ELearnDataImpl;

  factory _ELearnData.fromJson(Map<String, dynamic> json) =
      _$ELearnDataImpl.fromJson;

  @override
  @_StringConverter()
  String get id; //@Default(0) int id,
  @override
  String get e_learn_category_name;
  @override
  String get title;
  @override
  String get video_url;
  @override
  String get status;

  /// Create a copy of ELearnData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ELearnDataImplCopyWith<_$ELearnDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ELearnVideoResponse _$ELearnVideoResponseFromJson(Map<String, dynamic> json) {
  return _ELearnVideoResponse.fromJson(json);
}

/// @nodoc
mixin _$ELearnVideoResponse {
  @JsonKey(name: 'code')
  int? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  List<ELearnVideoData> get data => throw _privateConstructorUsedError;

  /// Serializes this ELearnVideoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ELearnVideoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ELearnVideoResponseCopyWith<ELearnVideoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ELearnVideoResponseCopyWith<$Res> {
  factory $ELearnVideoResponseCopyWith(
    ELearnVideoResponse value,
    $Res Function(ELearnVideoResponse) then,
  ) = _$ELearnVideoResponseCopyWithImpl<$Res, ELearnVideoResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<ELearnVideoData> data,
  });
}

/// @nodoc
class _$ELearnVideoResponseCopyWithImpl<$Res, $Val extends ELearnVideoResponse>
    implements $ELearnVideoResponseCopyWith<$Res> {
  _$ELearnVideoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ELearnVideoResponse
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
                      as List<ELearnVideoData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ELearnVideoResponseImplCopyWith<$Res>
    implements $ELearnVideoResponseCopyWith<$Res> {
  factory _$$ELearnVideoResponseImplCopyWith(
    _$ELearnVideoResponseImpl value,
    $Res Function(_$ELearnVideoResponseImpl) then,
  ) = __$$ELearnVideoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<ELearnVideoData> data,
  });
}

/// @nodoc
class __$$ELearnVideoResponseImplCopyWithImpl<$Res>
    extends _$ELearnVideoResponseCopyWithImpl<$Res, _$ELearnVideoResponseImpl>
    implements _$$ELearnVideoResponseImplCopyWith<$Res> {
  __$$ELearnVideoResponseImplCopyWithImpl(
    _$ELearnVideoResponseImpl _value,
    $Res Function(_$ELearnVideoResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ELearnVideoResponse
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
      _$ELearnVideoResponseImpl(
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
                  as List<ELearnVideoData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ELearnVideoResponseImpl implements _ELearnVideoResponse {
  const _$ELearnVideoResponseImpl({
    @JsonKey(name: 'code') this.code,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'message') this.message,
    @JsonKey(name: 'data') final List<ELearnVideoData> data = const [],
  }) : _data = data;

  factory _$ELearnVideoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ELearnVideoResponseImplFromJson(json);

  @override
  @JsonKey(name: 'code')
  final int? code;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'message')
  final String? message;
  final List<ELearnVideoData> _data;
  @override
  @JsonKey(name: 'data')
  List<ELearnVideoData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ELearnVideoResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ELearnVideoResponseImpl &&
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

  /// Create a copy of ELearnVideoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ELearnVideoResponseImplCopyWith<_$ELearnVideoResponseImpl> get copyWith =>
      __$$ELearnVideoResponseImplCopyWithImpl<_$ELearnVideoResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ELearnVideoResponseImplToJson(this);
  }
}

abstract class _ELearnVideoResponse implements ELearnVideoResponse {
  const factory _ELearnVideoResponse({
    @JsonKey(name: 'code') final int? code,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'message') final String? message,
    @JsonKey(name: 'data') final List<ELearnVideoData> data,
  }) = _$ELearnVideoResponseImpl;

  factory _ELearnVideoResponse.fromJson(Map<String, dynamic> json) =
      _$ELearnVideoResponseImpl.fromJson;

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
  List<ELearnVideoData> get data;

  /// Create a copy of ELearnVideoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ELearnVideoResponseImplCopyWith<_$ELearnVideoResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ELearnVideoData _$ELearnVideoDataFromJson(Map<String, dynamic> json) {
  return _ELearnVideoData.fromJson(json);
}

/// @nodoc
mixin _$ELearnVideoData {
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_name')
  String? get categoryName => throw _privateConstructorUsedError;
  @JsonKey(name: 'shorts')
  List<ShortsVideoData> get shorts => throw _privateConstructorUsedError;

  /// Serializes this ELearnVideoData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ELearnVideoData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ELearnVideoDataCopyWith<ELearnVideoData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ELearnVideoDataCopyWith<$Res> {
  factory $ELearnVideoDataCopyWith(
    ELearnVideoData value,
    $Res Function(ELearnVideoData) then,
  ) = _$ELearnVideoDataCopyWithImpl<$Res, ELearnVideoData>;
  @useResult
  $Res call({
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'shorts') List<ShortsVideoData> shorts,
  });
}

/// @nodoc
class _$ELearnVideoDataCopyWithImpl<$Res, $Val extends ELearnVideoData>
    implements $ELearnVideoDataCopyWith<$Res> {
  _$ELearnVideoDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ELearnVideoData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? categoryName = freezed,
    Object? shorts = null,
  }) {
    return _then(
      _value.copyWith(
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryName: freezed == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String?,
            shorts: null == shorts
                ? _value.shorts
                : shorts // ignore: cast_nullable_to_non_nullable
                      as List<ShortsVideoData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ELearnVideoDataImplCopyWith<$Res>
    implements $ELearnVideoDataCopyWith<$Res> {
  factory _$$ELearnVideoDataImplCopyWith(
    _$ELearnVideoDataImpl value,
    $Res Function(_$ELearnVideoDataImpl) then,
  ) = __$$ELearnVideoDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'shorts') List<ShortsVideoData> shorts,
  });
}

/// @nodoc
class __$$ELearnVideoDataImplCopyWithImpl<$Res>
    extends _$ELearnVideoDataCopyWithImpl<$Res, _$ELearnVideoDataImpl>
    implements _$$ELearnVideoDataImplCopyWith<$Res> {
  __$$ELearnVideoDataImplCopyWithImpl(
    _$ELearnVideoDataImpl _value,
    $Res Function(_$ELearnVideoDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ELearnVideoData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? categoryName = freezed,
    Object? shorts = null,
  }) {
    return _then(
      _$ELearnVideoDataImpl(
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryName: freezed == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String?,
        shorts: null == shorts
            ? _value._shorts
            : shorts // ignore: cast_nullable_to_non_nullable
                  as List<ShortsVideoData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ELearnVideoDataImpl implements _ELearnVideoData {
  const _$ELearnVideoDataImpl({
    @JsonKey(name: 'category_id') this.categoryId,
    @JsonKey(name: 'category_name') this.categoryName,
    @JsonKey(name: 'shorts') final List<ShortsVideoData> shorts = const [],
  }) : _shorts = shorts;

  factory _$ELearnVideoDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ELearnVideoDataImplFromJson(json);

  @override
  @JsonKey(name: 'category_id')
  final String? categoryId;
  @override
  @JsonKey(name: 'category_name')
  final String? categoryName;
  final List<ShortsVideoData> _shorts;
  @override
  @JsonKey(name: 'shorts')
  List<ShortsVideoData> get shorts {
    if (_shorts is EqualUnmodifiableListView) return _shorts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_shorts);
  }

  @override
  String toString() {
    return 'ELearnVideoData(categoryId: $categoryId, categoryName: $categoryName, shorts: $shorts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ELearnVideoDataImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            const DeepCollectionEquality().equals(other._shorts, _shorts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    categoryId,
    categoryName,
    const DeepCollectionEquality().hash(_shorts),
  );

  /// Create a copy of ELearnVideoData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ELearnVideoDataImplCopyWith<_$ELearnVideoDataImpl> get copyWith =>
      __$$ELearnVideoDataImplCopyWithImpl<_$ELearnVideoDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ELearnVideoDataImplToJson(this);
  }
}

abstract class _ELearnVideoData implements ELearnVideoData {
  const factory _ELearnVideoData({
    @JsonKey(name: 'category_id') final String? categoryId,
    @JsonKey(name: 'category_name') final String? categoryName,
    @JsonKey(name: 'shorts') final List<ShortsVideoData> shorts,
  }) = _$ELearnVideoDataImpl;

  factory _ELearnVideoData.fromJson(Map<String, dynamic> json) =
      _$ELearnVideoDataImpl.fromJson;

  @override
  @JsonKey(name: 'category_id')
  String? get categoryId;
  @override
  @JsonKey(name: 'category_name')
  String? get categoryName;
  @override
  @JsonKey(name: 'shorts')
  List<ShortsVideoData> get shorts;

  /// Create a copy of ELearnVideoData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ELearnVideoDataImplCopyWith<_$ELearnVideoDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShortsVideoData _$ShortsVideoDataFromJson(Map<String, dynamic> json) {
  return _ShortsVideoData.fromJson(json);
}

/// @nodoc
mixin _$ShortsVideoData {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'title')
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'video_url')
  String? get videoUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;

  /// Serializes this ShortsVideoData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShortsVideoData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShortsVideoDataCopyWith<ShortsVideoData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShortsVideoDataCopyWith<$Res> {
  factory $ShortsVideoDataCopyWith(
    ShortsVideoData value,
    $Res Function(ShortsVideoData) then,
  ) = _$ShortsVideoDataCopyWithImpl<$Res, ShortsVideoData>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'video_url') String? videoUrl,
    @JsonKey(name: 'status') String? status,
  });
}

/// @nodoc
class _$ShortsVideoDataCopyWithImpl<$Res, $Val extends ShortsVideoData>
    implements $ShortsVideoDataCopyWith<$Res> {
  _$ShortsVideoDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShortsVideoData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? videoUrl = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            videoUrl: freezed == videoUrl
                ? _value.videoUrl
                : videoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShortsVideoDataImplCopyWith<$Res>
    implements $ShortsVideoDataCopyWith<$Res> {
  factory _$$ShortsVideoDataImplCopyWith(
    _$ShortsVideoDataImpl value,
    $Res Function(_$ShortsVideoDataImpl) then,
  ) = __$$ShortsVideoDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'video_url') String? videoUrl,
    @JsonKey(name: 'status') String? status,
  });
}

/// @nodoc
class __$$ShortsVideoDataImplCopyWithImpl<$Res>
    extends _$ShortsVideoDataCopyWithImpl<$Res, _$ShortsVideoDataImpl>
    implements _$$ShortsVideoDataImplCopyWith<$Res> {
  __$$ShortsVideoDataImplCopyWithImpl(
    _$ShortsVideoDataImpl _value,
    $Res Function(_$ShortsVideoDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShortsVideoData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? videoUrl = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _$ShortsVideoDataImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        videoUrl: freezed == videoUrl
            ? _value.videoUrl
            : videoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShortsVideoDataImpl implements _ShortsVideoData {
  const _$ShortsVideoDataImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'title') this.title,
    @JsonKey(name: 'video_url') this.videoUrl,
    @JsonKey(name: 'status') this.status,
  });

  factory _$ShortsVideoDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShortsVideoDataImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'title')
  final String? title;
  @override
  @JsonKey(name: 'video_url')
  final String? videoUrl;
  @override
  @JsonKey(name: 'status')
  final String? status;

  @override
  String toString() {
    return 'ShortsVideoData(id: $id, title: $title, videoUrl: $videoUrl, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShortsVideoDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, videoUrl, status);

  /// Create a copy of ShortsVideoData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShortsVideoDataImplCopyWith<_$ShortsVideoDataImpl> get copyWith =>
      __$$ShortsVideoDataImplCopyWithImpl<_$ShortsVideoDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShortsVideoDataImplToJson(this);
  }
}

abstract class _ShortsVideoData implements ShortsVideoData {
  const factory _ShortsVideoData({
    @JsonKey(name: 'id') final String? id,
    @JsonKey(name: 'title') final String? title,
    @JsonKey(name: 'video_url') final String? videoUrl,
    @JsonKey(name: 'status') final String? status,
  }) = _$ShortsVideoDataImpl;

  factory _ShortsVideoData.fromJson(Map<String, dynamic> json) =
      _$ShortsVideoDataImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  @JsonKey(name: 'title')
  String? get title;
  @override
  @JsonKey(name: 'video_url')
  String? get videoUrl;
  @override
  @JsonKey(name: 'status')
  String? get status;

  /// Create a copy of ShortsVideoData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShortsVideoDataImplCopyWith<_$ShortsVideoDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CommunityData _$CommunityDataFromJson(Map<String, dynamic> json) {
  return _CommunityData.fromJson(json);
}

/// @nodoc
mixin _$CommunityData {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get join_count =>
      throw _privateConstructorUsedError; // var in Kotlin — mutable UI state
  String get image => throw _privateConstructorUsedError;
  int get is_community_join =>
      throw _privateConstructorUsedError; // var in Kotlin — mutable UI state
  String get is_active => throw _privateConstructorUsedError;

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
    String id,
    String title,
    String description,
    int join_count,
    String image,
    int is_community_join,
    String is_active,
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
    Object? join_count = null,
    Object? image = null,
    Object? is_community_join = null,
    Object? is_active = null,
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
            join_count: null == join_count
                ? _value.join_count
                : join_count // ignore: cast_nullable_to_non_nullable
                      as int,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            is_community_join: null == is_community_join
                ? _value.is_community_join
                : is_community_join // ignore: cast_nullable_to_non_nullable
                      as int,
            is_active: null == is_active
                ? _value.is_active
                : is_active // ignore: cast_nullable_to_non_nullable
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
    String id,
    String title,
    String description,
    int join_count,
    String image,
    int is_community_join,
    String is_active,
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
    Object? join_count = null,
    Object? image = null,
    Object? is_community_join = null,
    Object? is_active = null,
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
        join_count: null == join_count
            ? _value.join_count
            : join_count // ignore: cast_nullable_to_non_nullable
                  as int,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        is_community_join: null == is_community_join
            ? _value.is_community_join
            : is_community_join // ignore: cast_nullable_to_non_nullable
                  as int,
        is_active: null == is_active
            ? _value.is_active
            : is_active // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityDataImpl implements _CommunityData {
  const _$CommunityDataImpl({
    this.id = '',
    this.title = '',
    this.description = '',
    this.join_count = 0,
    this.image = '',
    this.is_community_join = 0,
    this.is_active = '',
  });

  factory _$CommunityDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityDataImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final int join_count;
  // var in Kotlin — mutable UI state
  @override
  @JsonKey()
  final String image;
  @override
  @JsonKey()
  final int is_community_join;
  // var in Kotlin — mutable UI state
  @override
  @JsonKey()
  final String is_active;

  @override
  String toString() {
    return 'CommunityData(id: $id, title: $title, description: $description, join_count: $join_count, image: $image, is_community_join: $is_community_join, is_active: $is_active)';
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
            (identical(other.join_count, join_count) ||
                other.join_count == join_count) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.is_community_join, is_community_join) ||
                other.is_community_join == is_community_join) &&
            (identical(other.is_active, is_active) ||
                other.is_active == is_active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    join_count,
    image,
    is_community_join,
    is_active,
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
    final String id,
    final String title,
    final String description,
    final int join_count,
    final String image,
    final int is_community_join,
    final String is_active,
  }) = _$CommunityDataImpl;

  factory _CommunityData.fromJson(Map<String, dynamic> json) =
      _$CommunityDataImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  int get join_count; // var in Kotlin — mutable UI state
  @override
  String get image;
  @override
  int get is_community_join; // var in Kotlin — mutable UI state
  @override
  String get is_active;

  /// Create a copy of CommunityData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommunityDataImplCopyWith<_$CommunityDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChallenegeTypeData _$ChallenegeTypeDataFromJson(Map<String, dynamic> json) {
  return _ChallenegeTypeData.fromJson(json);
}

/// @nodoc
mixin _$ChallenegeTypeData {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get challenge_image => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  /// Serializes this ChallenegeTypeData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallenegeTypeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallenegeTypeDataCopyWith<ChallenegeTypeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallenegeTypeDataCopyWith<$Res> {
  factory $ChallenegeTypeDataCopyWith(
    ChallenegeTypeData value,
    $Res Function(ChallenegeTypeData) then,
  ) = _$ChallenegeTypeDataCopyWithImpl<$Res, ChallenegeTypeData>;
  @useResult
  $Res call({
    String id,
    String title,
    String challenge_image,
    String description,
  });
}

/// @nodoc
class _$ChallenegeTypeDataCopyWithImpl<$Res, $Val extends ChallenegeTypeData>
    implements $ChallenegeTypeDataCopyWith<$Res> {
  _$ChallenegeTypeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallenegeTypeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? challenge_image = null,
    Object? description = null,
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
            challenge_image: null == challenge_image
                ? _value.challenge_image
                : challenge_image // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ChallenegeTypeDataImplCopyWith<$Res>
    implements $ChallenegeTypeDataCopyWith<$Res> {
  factory _$$ChallenegeTypeDataImplCopyWith(
    _$ChallenegeTypeDataImpl value,
    $Res Function(_$ChallenegeTypeDataImpl) then,
  ) = __$$ChallenegeTypeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String challenge_image,
    String description,
  });
}

/// @nodoc
class __$$ChallenegeTypeDataImplCopyWithImpl<$Res>
    extends _$ChallenegeTypeDataCopyWithImpl<$Res, _$ChallenegeTypeDataImpl>
    implements _$$ChallenegeTypeDataImplCopyWith<$Res> {
  __$$ChallenegeTypeDataImplCopyWithImpl(
    _$ChallenegeTypeDataImpl _value,
    $Res Function(_$ChallenegeTypeDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallenegeTypeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? challenge_image = null,
    Object? description = null,
  }) {
    return _then(
      _$ChallenegeTypeDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        challenge_image: null == challenge_image
            ? _value.challenge_image
            : challenge_image // ignore: cast_nullable_to_non_nullable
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
class _$ChallenegeTypeDataImpl implements _ChallenegeTypeData {
  const _$ChallenegeTypeDataImpl({
    this.id = '',
    this.title = '',
    this.challenge_image = '',
    this.description = '',
  });

  factory _$ChallenegeTypeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallenegeTypeDataImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String challenge_image;
  @override
  @JsonKey()
  final String description;

  @override
  String toString() {
    return 'ChallenegeTypeData(id: $id, title: $title, challenge_image: $challenge_image, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallenegeTypeDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.challenge_image, challenge_image) ||
                other.challenge_image == challenge_image) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, challenge_image, description);

  /// Create a copy of ChallenegeTypeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallenegeTypeDataImplCopyWith<_$ChallenegeTypeDataImpl> get copyWith =>
      __$$ChallenegeTypeDataImplCopyWithImpl<_$ChallenegeTypeDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallenegeTypeDataImplToJson(this);
  }
}

abstract class _ChallenegeTypeData implements ChallenegeTypeData {
  const factory _ChallenegeTypeData({
    final String id,
    final String title,
    final String challenge_image,
    final String description,
  }) = _$ChallenegeTypeDataImpl;

  factory _ChallenegeTypeData.fromJson(Map<String, dynamic> json) =
      _$ChallenegeTypeDataImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get challenge_image;
  @override
  String get description;

  /// Create a copy of ChallenegeTypeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallenegeTypeDataImplCopyWith<_$ChallenegeTypeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

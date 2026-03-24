// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_job_post_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UpdateJobPostResponse _$UpdateJobPostResponseFromJson(
  Map<String, dynamic> json,
) {
  return _UpdateJobPostResponse.fromJson(json);
}

/// @nodoc
mixin _$UpdateJobPostResponse {
  int get code => throw _privateConstructorUsedError;
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this UpdateJobPostResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateJobPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateJobPostResponseCopyWith<UpdateJobPostResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateJobPostResponseCopyWith<$Res> {
  factory $UpdateJobPostResponseCopyWith(
    UpdateJobPostResponse value,
    $Res Function(UpdateJobPostResponse) then,
  ) = _$UpdateJobPostResponseCopyWithImpl<$Res, UpdateJobPostResponse>;
  @useResult
  $Res call({int code, bool status, String message});
}

/// @nodoc
class _$UpdateJobPostResponseCopyWithImpl<
  $Res,
  $Val extends UpdateJobPostResponse
>
    implements $UpdateJobPostResponseCopyWith<$Res> {
  _$UpdateJobPostResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateJobPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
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
                      as bool,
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
abstract class _$$UpdateJobPostResponseImplCopyWith<$Res>
    implements $UpdateJobPostResponseCopyWith<$Res> {
  factory _$$UpdateJobPostResponseImplCopyWith(
    _$UpdateJobPostResponseImpl value,
    $Res Function(_$UpdateJobPostResponseImpl) then,
  ) = __$$UpdateJobPostResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, bool status, String message});
}

/// @nodoc
class __$$UpdateJobPostResponseImplCopyWithImpl<$Res>
    extends
        _$UpdateJobPostResponseCopyWithImpl<$Res, _$UpdateJobPostResponseImpl>
    implements _$$UpdateJobPostResponseImplCopyWith<$Res> {
  __$$UpdateJobPostResponseImplCopyWithImpl(
    _$UpdateJobPostResponseImpl _value,
    $Res Function(_$UpdateJobPostResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateJobPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _$UpdateJobPostResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$UpdateJobPostResponseImpl implements _UpdateJobPostResponse {
  const _$UpdateJobPostResponseImpl({
    this.code = 0,
    this.status = false,
    this.message = '',
  });

  factory _$UpdateJobPostResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateJobPostResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'UpdateJobPostResponse(code: $code, status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateJobPostResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, status, message);

  /// Create a copy of UpdateJobPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateJobPostResponseImplCopyWith<_$UpdateJobPostResponseImpl>
  get copyWith =>
      __$$UpdateJobPostResponseImplCopyWithImpl<_$UpdateJobPostResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateJobPostResponseImplToJson(this);
  }
}

abstract class _UpdateJobPostResponse implements UpdateJobPostResponse {
  const factory _UpdateJobPostResponse({
    final int code,
    final bool status,
    final String message,
  }) = _$UpdateJobPostResponseImpl;

  factory _UpdateJobPostResponse.fromJson(Map<String, dynamic> json) =
      _$UpdateJobPostResponseImpl.fromJson;

  @override
  int get code;
  @override
  bool get status;
  @override
  String get message;

  /// Create a copy of UpdateJobPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateJobPostResponseImplCopyWith<_$UpdateJobPostResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UpdateJobPostRequest _$UpdateJobPostRequestFromJson(Map<String, dynamic> json) {
  return _UpdateJobPostRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateJobPostRequest {
  String get job_id => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get job_role_id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  List<int> get job_type_ids => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;
  String get cin_no => throw _privateConstructorUsedError;
  int get salary_type_id => throw _privateConstructorUsedError;
  int get salary_range_id => throw _privateConstructorUsedError;
  String get salary_amount => throw _privateConstructorUsedError;
  String get main_category_id => throw _privateConstructorUsedError;
  List<CategoryVacancy> get categories =>
      throw _privateConstructorUsedError; // Now using categories with vacancies
  List<SubCategoryVacancy> get sub_categories =>
      throw _privateConstructorUsedError; // Now using sub_categories with vacancies
  String get key_responsibilities => throw _privateConstructorUsedError;
  String get skill => throw _privateConstructorUsedError;
  String get qualification => throw _privateConstructorUsedError;
  String get company_description => throw _privateConstructorUsedError;
  String get job_expiry_date => throw _privateConstructorUsedError;
  int get state_id => throw _privateConstructorUsedError;
  int get district_id => throw _privateConstructorUsedError;
  int get gender_id => throw _privateConstructorUsedError;
  int get education_id => throw _privateConstructorUsedError;
  String get experience => throw _privateConstructorUsedError;
  String get job_post_image => throw _privateConstructorUsedError;

  /// Serializes this UpdateJobPostRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateJobPostRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateJobPostRequestCopyWith<UpdateJobPostRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateJobPostRequestCopyWith<$Res> {
  factory $UpdateJobPostRequestCopyWith(
    UpdateJobPostRequest value,
    $Res Function(UpdateJobPostRequest) then,
  ) = _$UpdateJobPostRequestCopyWithImpl<$Res, UpdateJobPostRequest>;
  @useResult
  $Res call({
    String job_id,
    String user_id,
    String job_role_id,
    String title,
    String description,
    String location,
    List<int> job_type_ids,
    String company_name,
    String cin_no,
    int salary_type_id,
    int salary_range_id,
    String salary_amount,
    String main_category_id,
    List<CategoryVacancy> categories,
    List<SubCategoryVacancy> sub_categories,
    String key_responsibilities,
    String skill,
    String qualification,
    String company_description,
    String job_expiry_date,
    int state_id,
    int district_id,
    int gender_id,
    int education_id,
    String experience,
    String job_post_image,
  });
}

/// @nodoc
class _$UpdateJobPostRequestCopyWithImpl<
  $Res,
  $Val extends UpdateJobPostRequest
>
    implements $UpdateJobPostRequestCopyWith<$Res> {
  _$UpdateJobPostRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateJobPostRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? job_id = null,
    Object? user_id = null,
    Object? job_role_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? job_type_ids = null,
    Object? company_name = null,
    Object? cin_no = null,
    Object? salary_type_id = null,
    Object? salary_range_id = null,
    Object? salary_amount = null,
    Object? main_category_id = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? key_responsibilities = null,
    Object? skill = null,
    Object? qualification = null,
    Object? company_description = null,
    Object? job_expiry_date = null,
    Object? state_id = null,
    Object? district_id = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? experience = null,
    Object? job_post_image = null,
  }) {
    return _then(
      _value.copyWith(
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_role_id: null == job_role_id
                ? _value.job_role_id
                : job_role_id // ignore: cast_nullable_to_non_nullable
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
            job_type_ids: null == job_type_ids
                ? _value.job_type_ids
                : job_type_ids // ignore: cast_nullable_to_non_nullable
                      as List<int>,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            cin_no: null == cin_no
                ? _value.cin_no
                : cin_no // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type_id: null == salary_type_id
                ? _value.salary_type_id
                : salary_type_id // ignore: cast_nullable_to_non_nullable
                      as int,
            salary_range_id: null == salary_range_id
                ? _value.salary_range_id
                : salary_range_id // ignore: cast_nullable_to_non_nullable
                      as int,
            salary_amount: null == salary_amount
                ? _value.salary_amount
                : salary_amount // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<CategoryVacancy>,
            sub_categories: null == sub_categories
                ? _value.sub_categories
                : sub_categories // ignore: cast_nullable_to_non_nullable
                      as List<SubCategoryVacancy>,
            key_responsibilities: null == key_responsibilities
                ? _value.key_responsibilities
                : key_responsibilities // ignore: cast_nullable_to_non_nullable
                      as String,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            qualification: null == qualification
                ? _value.qualification
                : qualification // ignore: cast_nullable_to_non_nullable
                      as String,
            company_description: null == company_description
                ? _value.company_description
                : company_description // ignore: cast_nullable_to_non_nullable
                      as String,
            job_expiry_date: null == job_expiry_date
                ? _value.job_expiry_date
                : job_expiry_date // ignore: cast_nullable_to_non_nullable
                      as String,
            state_id: null == state_id
                ? _value.state_id
                : state_id // ignore: cast_nullable_to_non_nullable
                      as int,
            district_id: null == district_id
                ? _value.district_id
                : district_id // ignore: cast_nullable_to_non_nullable
                      as int,
            gender_id: null == gender_id
                ? _value.gender_id
                : gender_id // ignore: cast_nullable_to_non_nullable
                      as int,
            education_id: null == education_id
                ? _value.education_id
                : education_id // ignore: cast_nullable_to_non_nullable
                      as int,
            experience: null == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as String,
            job_post_image: null == job_post_image
                ? _value.job_post_image
                : job_post_image // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UpdateJobPostRequestImplCopyWith<$Res>
    implements $UpdateJobPostRequestCopyWith<$Res> {
  factory _$$UpdateJobPostRequestImplCopyWith(
    _$UpdateJobPostRequestImpl value,
    $Res Function(_$UpdateJobPostRequestImpl) then,
  ) = __$$UpdateJobPostRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String job_id,
    String user_id,
    String job_role_id,
    String title,
    String description,
    String location,
    List<int> job_type_ids,
    String company_name,
    String cin_no,
    int salary_type_id,
    int salary_range_id,
    String salary_amount,
    String main_category_id,
    List<CategoryVacancy> categories,
    List<SubCategoryVacancy> sub_categories,
    String key_responsibilities,
    String skill,
    String qualification,
    String company_description,
    String job_expiry_date,
    int state_id,
    int district_id,
    int gender_id,
    int education_id,
    String experience,
    String job_post_image,
  });
}

/// @nodoc
class __$$UpdateJobPostRequestImplCopyWithImpl<$Res>
    extends _$UpdateJobPostRequestCopyWithImpl<$Res, _$UpdateJobPostRequestImpl>
    implements _$$UpdateJobPostRequestImplCopyWith<$Res> {
  __$$UpdateJobPostRequestImplCopyWithImpl(
    _$UpdateJobPostRequestImpl _value,
    $Res Function(_$UpdateJobPostRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateJobPostRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? job_id = null,
    Object? user_id = null,
    Object? job_role_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? job_type_ids = null,
    Object? company_name = null,
    Object? cin_no = null,
    Object? salary_type_id = null,
    Object? salary_range_id = null,
    Object? salary_amount = null,
    Object? main_category_id = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? key_responsibilities = null,
    Object? skill = null,
    Object? qualification = null,
    Object? company_description = null,
    Object? job_expiry_date = null,
    Object? state_id = null,
    Object? district_id = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? experience = null,
    Object? job_post_image = null,
  }) {
    return _then(
      _$UpdateJobPostRequestImpl(
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_role_id: null == job_role_id
            ? _value.job_role_id
            : job_role_id // ignore: cast_nullable_to_non_nullable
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
        job_type_ids: null == job_type_ids
            ? _value._job_type_ids
            : job_type_ids // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        cin_no: null == cin_no
            ? _value.cin_no
            : cin_no // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type_id: null == salary_type_id
            ? _value.salary_type_id
            : salary_type_id // ignore: cast_nullable_to_non_nullable
                  as int,
        salary_range_id: null == salary_range_id
            ? _value.salary_range_id
            : salary_range_id // ignore: cast_nullable_to_non_nullable
                  as int,
        salary_amount: null == salary_amount
            ? _value.salary_amount
            : salary_amount // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<CategoryVacancy>,
        sub_categories: null == sub_categories
            ? _value._sub_categories
            : sub_categories // ignore: cast_nullable_to_non_nullable
                  as List<SubCategoryVacancy>,
        key_responsibilities: null == key_responsibilities
            ? _value.key_responsibilities
            : key_responsibilities // ignore: cast_nullable_to_non_nullable
                  as String,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        qualification: null == qualification
            ? _value.qualification
            : qualification // ignore: cast_nullable_to_non_nullable
                  as String,
        company_description: null == company_description
            ? _value.company_description
            : company_description // ignore: cast_nullable_to_non_nullable
                  as String,
        job_expiry_date: null == job_expiry_date
            ? _value.job_expiry_date
            : job_expiry_date // ignore: cast_nullable_to_non_nullable
                  as String,
        state_id: null == state_id
            ? _value.state_id
            : state_id // ignore: cast_nullable_to_non_nullable
                  as int,
        district_id: null == district_id
            ? _value.district_id
            : district_id // ignore: cast_nullable_to_non_nullable
                  as int,
        gender_id: null == gender_id
            ? _value.gender_id
            : gender_id // ignore: cast_nullable_to_non_nullable
                  as int,
        education_id: null == education_id
            ? _value.education_id
            : education_id // ignore: cast_nullable_to_non_nullable
                  as int,
        experience: null == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as String,
        job_post_image: null == job_post_image
            ? _value.job_post_image
            : job_post_image // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateJobPostRequestImpl implements _UpdateJobPostRequest {
  const _$UpdateJobPostRequestImpl({
    this.job_id = '',
    this.user_id = '',
    this.job_role_id = '',
    this.title = '',
    this.description = '',
    this.location = '',
    final List<int> job_type_ids = const [],
    this.company_name = '',
    this.cin_no = '',
    this.salary_type_id = 0,
    this.salary_range_id = 0,
    this.salary_amount = '',
    this.main_category_id = '',
    final List<CategoryVacancy> categories = const [],
    final List<SubCategoryVacancy> sub_categories = const [],
    this.key_responsibilities = '',
    this.skill = '',
    this.qualification = '',
    this.company_description = '',
    this.job_expiry_date = '',
    this.state_id = 0,
    this.district_id = 0,
    this.gender_id = 0,
    this.education_id = 0,
    this.experience = '',
    this.job_post_image = '',
  }) : _job_type_ids = job_type_ids,
       _categories = categories,
       _sub_categories = sub_categories;

  factory _$UpdateJobPostRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateJobPostRequestImplFromJson(json);

  @override
  @JsonKey()
  final String job_id;
  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String job_role_id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String location;
  final List<int> _job_type_ids;
  @override
  @JsonKey()
  List<int> get job_type_ids {
    if (_job_type_ids is EqualUnmodifiableListView) return _job_type_ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_job_type_ids);
  }

  @override
  @JsonKey()
  final String company_name;
  @override
  @JsonKey()
  final String cin_no;
  @override
  @JsonKey()
  final int salary_type_id;
  @override
  @JsonKey()
  final int salary_range_id;
  @override
  @JsonKey()
  final String salary_amount;
  @override
  @JsonKey()
  final String main_category_id;
  final List<CategoryVacancy> _categories;
  @override
  @JsonKey()
  List<CategoryVacancy> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  // Now using categories with vacancies
  final List<SubCategoryVacancy> _sub_categories;
  // Now using categories with vacancies
  @override
  @JsonKey()
  List<SubCategoryVacancy> get sub_categories {
    if (_sub_categories is EqualUnmodifiableListView) return _sub_categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sub_categories);
  }

  // Now using sub_categories with vacancies
  @override
  @JsonKey()
  final String key_responsibilities;
  @override
  @JsonKey()
  final String skill;
  @override
  @JsonKey()
  final String qualification;
  @override
  @JsonKey()
  final String company_description;
  @override
  @JsonKey()
  final String job_expiry_date;
  @override
  @JsonKey()
  final int state_id;
  @override
  @JsonKey()
  final int district_id;
  @override
  @JsonKey()
  final int gender_id;
  @override
  @JsonKey()
  final int education_id;
  @override
  @JsonKey()
  final String experience;
  @override
  @JsonKey()
  final String job_post_image;

  @override
  String toString() {
    return 'UpdateJobPostRequest(job_id: $job_id, user_id: $user_id, job_role_id: $job_role_id, title: $title, description: $description, location: $location, job_type_ids: $job_type_ids, company_name: $company_name, cin_no: $cin_no, salary_type_id: $salary_type_id, salary_range_id: $salary_range_id, salary_amount: $salary_amount, main_category_id: $main_category_id, categories: $categories, sub_categories: $sub_categories, key_responsibilities: $key_responsibilities, skill: $skill, qualification: $qualification, company_description: $company_description, job_expiry_date: $job_expiry_date, state_id: $state_id, district_id: $district_id, gender_id: $gender_id, education_id: $education_id, experience: $experience, job_post_image: $job_post_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateJobPostRequestImpl &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.job_role_id, job_role_id) ||
                other.job_role_id == job_role_id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(
              other._job_type_ids,
              _job_type_ids,
            ) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.cin_no, cin_no) || other.cin_no == cin_no) &&
            (identical(other.salary_type_id, salary_type_id) ||
                other.salary_type_id == salary_type_id) &&
            (identical(other.salary_range_id, salary_range_id) ||
                other.salary_range_id == salary_range_id) &&
            (identical(other.salary_amount, salary_amount) ||
                other.salary_amount == salary_amount) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            const DeepCollectionEquality().equals(
              other._categories,
              _categories,
            ) &&
            const DeepCollectionEquality().equals(
              other._sub_categories,
              _sub_categories,
            ) &&
            (identical(other.key_responsibilities, key_responsibilities) ||
                other.key_responsibilities == key_responsibilities) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.qualification, qualification) ||
                other.qualification == qualification) &&
            (identical(other.company_description, company_description) ||
                other.company_description == company_description) &&
            (identical(other.job_expiry_date, job_expiry_date) ||
                other.job_expiry_date == job_expiry_date) &&
            (identical(other.state_id, state_id) ||
                other.state_id == state_id) &&
            (identical(other.district_id, district_id) ||
                other.district_id == district_id) &&
            (identical(other.gender_id, gender_id) ||
                other.gender_id == gender_id) &&
            (identical(other.education_id, education_id) ||
                other.education_id == education_id) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.job_post_image, job_post_image) ||
                other.job_post_image == job_post_image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    job_id,
    user_id,
    job_role_id,
    title,
    description,
    location,
    const DeepCollectionEquality().hash(_job_type_ids),
    company_name,
    cin_no,
    salary_type_id,
    salary_range_id,
    salary_amount,
    main_category_id,
    const DeepCollectionEquality().hash(_categories),
    const DeepCollectionEquality().hash(_sub_categories),
    key_responsibilities,
    skill,
    qualification,
    company_description,
    job_expiry_date,
    state_id,
    district_id,
    gender_id,
    education_id,
    experience,
    job_post_image,
  ]);

  /// Create a copy of UpdateJobPostRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateJobPostRequestImplCopyWith<_$UpdateJobPostRequestImpl>
  get copyWith =>
      __$$UpdateJobPostRequestImplCopyWithImpl<_$UpdateJobPostRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateJobPostRequestImplToJson(this);
  }
}

abstract class _UpdateJobPostRequest implements UpdateJobPostRequest {
  const factory _UpdateJobPostRequest({
    final String job_id,
    final String user_id,
    final String job_role_id,
    final String title,
    final String description,
    final String location,
    final List<int> job_type_ids,
    final String company_name,
    final String cin_no,
    final int salary_type_id,
    final int salary_range_id,
    final String salary_amount,
    final String main_category_id,
    final List<CategoryVacancy> categories,
    final List<SubCategoryVacancy> sub_categories,
    final String key_responsibilities,
    final String skill,
    final String qualification,
    final String company_description,
    final String job_expiry_date,
    final int state_id,
    final int district_id,
    final int gender_id,
    final int education_id,
    final String experience,
    final String job_post_image,
  }) = _$UpdateJobPostRequestImpl;

  factory _UpdateJobPostRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateJobPostRequestImpl.fromJson;

  @override
  String get job_id;
  @override
  String get user_id;
  @override
  String get job_role_id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get location;
  @override
  List<int> get job_type_ids;
  @override
  String get company_name;
  @override
  String get cin_no;
  @override
  int get salary_type_id;
  @override
  int get salary_range_id;
  @override
  String get salary_amount;
  @override
  String get main_category_id;
  @override
  List<CategoryVacancy> get categories; // Now using categories with vacancies
  @override
  List<SubCategoryVacancy> get sub_categories; // Now using sub_categories with vacancies
  @override
  String get key_responsibilities;
  @override
  String get skill;
  @override
  String get qualification;
  @override
  String get company_description;
  @override
  String get job_expiry_date;
  @override
  int get state_id;
  @override
  int get district_id;
  @override
  int get gender_id;
  @override
  int get education_id;
  @override
  String get experience;
  @override
  String get job_post_image;

  /// Create a copy of UpdateJobPostRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateJobPostRequestImplCopyWith<_$UpdateJobPostRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CategoryVacancy _$CategoryVacancyFromJson(Map<String, dynamic> json) {
  return _CategoryVacancy.fromJson(json);
}

/// @nodoc
mixin _$CategoryVacancy {
  int get category_id => throw _privateConstructorUsedError;
  int get vacancies => throw _privateConstructorUsedError;

  /// Serializes this CategoryVacancy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryVacancyCopyWith<CategoryVacancy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryVacancyCopyWith<$Res> {
  factory $CategoryVacancyCopyWith(
    CategoryVacancy value,
    $Res Function(CategoryVacancy) then,
  ) = _$CategoryVacancyCopyWithImpl<$Res, CategoryVacancy>;
  @useResult
  $Res call({int category_id, int vacancies});
}

/// @nodoc
class _$CategoryVacancyCopyWithImpl<$Res, $Val extends CategoryVacancy>
    implements $CategoryVacancyCopyWith<$Res> {
  _$CategoryVacancyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? category_id = null, Object? vacancies = null}) {
    return _then(
      _value.copyWith(
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as int,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryVacancyImplCopyWith<$Res>
    implements $CategoryVacancyCopyWith<$Res> {
  factory _$$CategoryVacancyImplCopyWith(
    _$CategoryVacancyImpl value,
    $Res Function(_$CategoryVacancyImpl) then,
  ) = __$$CategoryVacancyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int category_id, int vacancies});
}

/// @nodoc
class __$$CategoryVacancyImplCopyWithImpl<$Res>
    extends _$CategoryVacancyCopyWithImpl<$Res, _$CategoryVacancyImpl>
    implements _$$CategoryVacancyImplCopyWith<$Res> {
  __$$CategoryVacancyImplCopyWithImpl(
    _$CategoryVacancyImpl _value,
    $Res Function(_$CategoryVacancyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? category_id = null, Object? vacancies = null}) {
    return _then(
      _$CategoryVacancyImpl(
        category_id: null == category_id
            ? _value.category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as int,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryVacancyImpl implements _CategoryVacancy {
  const _$CategoryVacancyImpl({this.category_id = 0, this.vacancies = 0});

  factory _$CategoryVacancyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryVacancyImplFromJson(json);

  @override
  @JsonKey()
  final int category_id;
  @override
  @JsonKey()
  final int vacancies;

  @override
  String toString() {
    return 'CategoryVacancy(category_id: $category_id, vacancies: $vacancies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryVacancyImpl &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, category_id, vacancies);

  /// Create a copy of CategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryVacancyImplCopyWith<_$CategoryVacancyImpl> get copyWith =>
      __$$CategoryVacancyImplCopyWithImpl<_$CategoryVacancyImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryVacancyImplToJson(this);
  }
}

abstract class _CategoryVacancy implements CategoryVacancy {
  const factory _CategoryVacancy({final int category_id, final int vacancies}) =
      _$CategoryVacancyImpl;

  factory _CategoryVacancy.fromJson(Map<String, dynamic> json) =
      _$CategoryVacancyImpl.fromJson;

  @override
  int get category_id;
  @override
  int get vacancies;

  /// Create a copy of CategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryVacancyImplCopyWith<_$CategoryVacancyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubCategoryVacancy _$SubCategoryVacancyFromJson(Map<String, dynamic> json) {
  return _SubCategoryVacancy.fromJson(json);
}

/// @nodoc
mixin _$SubCategoryVacancy {
  int get sub_category_id => throw _privateConstructorUsedError;
  int get vacancies => throw _privateConstructorUsedError;

  /// Serializes this SubCategoryVacancy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubCategoryVacancyCopyWith<SubCategoryVacancy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubCategoryVacancyCopyWith<$Res> {
  factory $SubCategoryVacancyCopyWith(
    SubCategoryVacancy value,
    $Res Function(SubCategoryVacancy) then,
  ) = _$SubCategoryVacancyCopyWithImpl<$Res, SubCategoryVacancy>;
  @useResult
  $Res call({int sub_category_id, int vacancies});
}

/// @nodoc
class _$SubCategoryVacancyCopyWithImpl<$Res, $Val extends SubCategoryVacancy>
    implements $SubCategoryVacancyCopyWith<$Res> {
  _$SubCategoryVacancyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sub_category_id = null, Object? vacancies = null}) {
    return _then(
      _value.copyWith(
            sub_category_id: null == sub_category_id
                ? _value.sub_category_id
                : sub_category_id // ignore: cast_nullable_to_non_nullable
                      as int,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubCategoryVacancyImplCopyWith<$Res>
    implements $SubCategoryVacancyCopyWith<$Res> {
  factory _$$SubCategoryVacancyImplCopyWith(
    _$SubCategoryVacancyImpl value,
    $Res Function(_$SubCategoryVacancyImpl) then,
  ) = __$$SubCategoryVacancyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int sub_category_id, int vacancies});
}

/// @nodoc
class __$$SubCategoryVacancyImplCopyWithImpl<$Res>
    extends _$SubCategoryVacancyCopyWithImpl<$Res, _$SubCategoryVacancyImpl>
    implements _$$SubCategoryVacancyImplCopyWith<$Res> {
  __$$SubCategoryVacancyImplCopyWithImpl(
    _$SubCategoryVacancyImpl _value,
    $Res Function(_$SubCategoryVacancyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sub_category_id = null, Object? vacancies = null}) {
    return _then(
      _$SubCategoryVacancyImpl(
        sub_category_id: null == sub_category_id
            ? _value.sub_category_id
            : sub_category_id // ignore: cast_nullable_to_non_nullable
                  as int,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCategoryVacancyImpl implements _SubCategoryVacancy {
  const _$SubCategoryVacancyImpl({
    this.sub_category_id = 0,
    this.vacancies = 0,
  });

  factory _$SubCategoryVacancyImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryVacancyImplFromJson(json);

  @override
  @JsonKey()
  final int sub_category_id;
  @override
  @JsonKey()
  final int vacancies;

  @override
  String toString() {
    return 'SubCategoryVacancy(sub_category_id: $sub_category_id, vacancies: $vacancies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCategoryVacancyImpl &&
            (identical(other.sub_category_id, sub_category_id) ||
                other.sub_category_id == sub_category_id) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sub_category_id, vacancies);

  /// Create a copy of SubCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubCategoryVacancyImplCopyWith<_$SubCategoryVacancyImpl> get copyWith =>
      __$$SubCategoryVacancyImplCopyWithImpl<_$SubCategoryVacancyImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SubCategoryVacancyImplToJson(this);
  }
}

abstract class _SubCategoryVacancy implements SubCategoryVacancy {
  const factory _SubCategoryVacancy({
    final int sub_category_id,
    final int vacancies,
  }) = _$SubCategoryVacancyImpl;

  factory _SubCategoryVacancy.fromJson(Map<String, dynamic> json) =
      _$SubCategoryVacancyImpl.fromJson;

  @override
  int get sub_category_id;
  @override
  int get vacancies;

  /// Create a copy of SubCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoryVacancyImplCopyWith<_$SubCategoryVacancyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProfileResponse _$ProfileResponseFromJson(Map<String, dynamic> json) {
  return _ProfileResponse.fromJson(json);
}

/// @nodoc
mixin _$ProfileResponse {
  // code arrives as int 200 from get_profile
  @JsonKey(fromJson: _toStr)
  String get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<ProfileData> get data => throw _privateConstructorUsedError;

  /// Serializes this ProfileResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfileResponseCopyWith<ProfileResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileResponseCopyWith<$Res> {
  factory $ProfileResponseCopyWith(
    ProfileResponse value,
    $Res Function(ProfileResponse) then,
  ) = _$ProfileResponseCopyWithImpl<$Res, ProfileResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _toStr) String code,
    String status,
    String message,
    List<ProfileData> data,
  });
}

/// @nodoc
class _$ProfileResponseCopyWithImpl<$Res, $Val extends ProfileResponse>
    implements $ProfileResponseCopyWith<$Res> {
  _$ProfileResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileResponse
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
                      as String,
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
                      as List<ProfileData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProfileResponseImplCopyWith<$Res>
    implements $ProfileResponseCopyWith<$Res> {
  factory _$$ProfileResponseImplCopyWith(
    _$ProfileResponseImpl value,
    $Res Function(_$ProfileResponseImpl) then,
  ) = __$$ProfileResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _toStr) String code,
    String status,
    String message,
    List<ProfileData> data,
  });
}

/// @nodoc
class __$$ProfileResponseImplCopyWithImpl<$Res>
    extends _$ProfileResponseCopyWithImpl<$Res, _$ProfileResponseImpl>
    implements _$$ProfileResponseImplCopyWith<$Res> {
  __$$ProfileResponseImplCopyWithImpl(
    _$ProfileResponseImpl _value,
    $Res Function(_$ProfileResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileResponse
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
      _$ProfileResponseImpl(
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
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<ProfileData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfileResponseImpl implements _ProfileResponse {
  const _$ProfileResponseImpl({
    @JsonKey(fromJson: _toStr) this.code = '',
    this.status = '',
    this.message = '',
    final List<ProfileData> data = const [],
  }) : _data = data;

  factory _$ProfileResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileResponseImplFromJson(json);

  // code arrives as int 200 from get_profile
  @override
  @JsonKey(fromJson: _toStr)
  final String code;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  final List<ProfileData> _data;
  @override
  @JsonKey()
  List<ProfileData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ProfileResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileResponseImpl &&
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

  /// Create a copy of ProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileResponseImplCopyWith<_$ProfileResponseImpl> get copyWith =>
      __$$ProfileResponseImplCopyWithImpl<_$ProfileResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileResponseImplToJson(this);
  }
}

abstract class _ProfileResponse implements ProfileResponse {
  const factory _ProfileResponse({
    @JsonKey(fromJson: _toStr) final String code,
    final String status,
    final String message,
    final List<ProfileData> data,
  }) = _$ProfileResponseImpl;

  factory _ProfileResponse.fromJson(Map<String, dynamic> json) =
      _$ProfileResponseImpl.fromJson;

  // code arrives as int 200 from get_profile
  @override
  @JsonKey(fromJson: _toStr)
  String get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<ProfileData> get data;

  /// Create a copy of ProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileResponseImplCopyWith<_$ProfileResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfileData _$ProfileDataFromJson(Map<String, dynamic> json) {
  return _ProfileData.fromJson(json);
}

/// @nodoc
mixin _$ProfileData {
  bool get profile_completed_status => throw _privateConstructorUsedError;
  String get redirect_page =>
      throw _privateConstructorUsedError; // id: int in get_profile response (not in original model — added)
  @JsonKey(fromJson: _toInt)
  int get id => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get user_name =>
      throw _privateConstructorUsedError; // profile_image / aadhar_image can be null from API
  @JsonKey(fromJson: _toStr)
  String get profile_image => throw _privateConstructorUsedError;
  String get total_columns => throw _privateConstructorUsedError;
  String get filled_columns => throw _privateConstructorUsedError;
  String get completion_percentage => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get state_name => throw _privateConstructorUsedError;
  String get district_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get state_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get state => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get district_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get district => throw _privateConstructorUsedError;
  String get pincode => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get gender_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get education_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get work_experience_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get current_year_id => throw _privateConstructorUsedError;
  String get current_year => throw _privateConstructorUsedError;
  String get work_experience => throw _privateConstructorUsedError;
  String get education => throw _privateConstructorUsedError;
  String get university_name => throw _privateConstructorUsedError;
  String get college_name => throw _privateConstructorUsedError;
  String get experience => throw _privateConstructorUsedError;
  String get emp_company_name =>
      throw _privateConstructorUsedError; // main_category_id arrives as int 0 from API
  @JsonKey(fromJson: _toStr)
  String get main_category_id => throw _privateConstructorUsedError;
  String get main_category_name =>
      throw _privateConstructorUsedError; // category_id in API = raw int list, mapped to List<Category>
  @JsonKey(name: 'category_id', fromJson: _toCategoryList)
  List<Category> get categories => throw _privateConstructorUsedError;
  List<MentorCategory> get mentor_main_categories =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
  List<SubCategory> get sub_categories => throw _privateConstructorUsedError;
  String get skill => throw _privateConstructorUsedError;
  String get mentor_skill => throw _privateConstructorUsedError;
  String get about_me => throw _privateConstructorUsedError;
  String get mentor_education => throw _privateConstructorUsedError;
  String get mentor_experience => throw _privateConstructorUsedError;
  String get role =>
      throw _privateConstructorUsedError; // role_id arrives as int 4 from API
  @JsonKey(fromJson: _toStr)
  String get role_id => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;
  String get company_description => throw _privateConstructorUsedError;
  String get cin_no => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get aadhar_image => throw _privateConstructorUsedError;
  String get aadhar_name => throw _privateConstructorUsedError;
  String get aadhar_no =>
      throw _privateConstructorUsedError; // ── Extra fields present in get_profile response ──────────────────────
  String get resume => throw _privateConstructorUsedError;
  String get job_title => throw _privateConstructorUsedError;
  String get mentor_company_name =>
      throw _privateConstructorUsedError; // latitude / longitude: double in API — must declare or json_serializable
  // tries to infer type and crashes on cast
  @JsonKey(fromJson: _toDouble)
  double get latitude => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toDouble)
  double get longitude => throw _privateConstructorUsedError;

  /// Serializes this ProfileData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProfileData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfileDataCopyWith<ProfileData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileDataCopyWith<$Res> {
  factory $ProfileDataCopyWith(
    ProfileData value,
    $Res Function(ProfileData) then,
  ) = _$ProfileDataCopyWithImpl<$Res, ProfileData>;
  @useResult
  $Res call({
    bool profile_completed_status,
    String redirect_page,
    @JsonKey(fromJson: _toInt) int id,
    String user_id,
    String user_name,
    @JsonKey(fromJson: _toStr) String profile_image,
    String total_columns,
    String filled_columns,
    String completion_percentage,
    String name,
    String mobile_no,
    String email,
    String address,
    String state_name,
    String district_name,
    @JsonKey(fromJson: _toInt) int state_id,
    @JsonKey(fromJson: _toInt) int state,
    @JsonKey(fromJson: _toInt) int district_id,
    @JsonKey(fromJson: _toInt) int district,
    String pincode,
    String gender,
    @JsonKey(fromJson: _toInt) int gender_id,
    @JsonKey(fromJson: _toInt) int education_id,
    @JsonKey(fromJson: _toInt) int work_experience_id,
    @JsonKey(fromJson: _toInt) int current_year_id,
    String current_year,
    String work_experience,
    String education,
    String university_name,
    String college_name,
    String experience,
    String emp_company_name,
    @JsonKey(fromJson: _toStr) String main_category_id,
    String main_category_name,
    @JsonKey(name: 'category_id', fromJson: _toCategoryList)
    List<Category> categories,
    List<MentorCategory> mentor_main_categories,
    @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
    List<SubCategory> sub_categories,
    String skill,
    String mentor_skill,
    String about_me,
    String mentor_education,
    String mentor_experience,
    String role,
    @JsonKey(fromJson: _toStr) String role_id,
    String company_name,
    String company_description,
    String cin_no,
    String designation,
    @JsonKey(fromJson: _toStr) String aadhar_image,
    String aadhar_name,
    String aadhar_no,
    String resume,
    String job_title,
    String mentor_company_name,
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
  });
}

/// @nodoc
class _$ProfileDataCopyWithImpl<$Res, $Val extends ProfileData>
    implements $ProfileDataCopyWith<$Res> {
  _$ProfileDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile_completed_status = null,
    Object? redirect_page = null,
    Object? id = null,
    Object? user_id = null,
    Object? user_name = null,
    Object? profile_image = null,
    Object? total_columns = null,
    Object? filled_columns = null,
    Object? completion_percentage = null,
    Object? name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? address = null,
    Object? state_name = null,
    Object? district_name = null,
    Object? state_id = null,
    Object? state = null,
    Object? district_id = null,
    Object? district = null,
    Object? pincode = null,
    Object? gender = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? work_experience_id = null,
    Object? current_year_id = null,
    Object? current_year = null,
    Object? work_experience = null,
    Object? education = null,
    Object? university_name = null,
    Object? college_name = null,
    Object? experience = null,
    Object? emp_company_name = null,
    Object? main_category_id = null,
    Object? main_category_name = null,
    Object? categories = null,
    Object? mentor_main_categories = null,
    Object? sub_categories = null,
    Object? skill = null,
    Object? mentor_skill = null,
    Object? about_me = null,
    Object? mentor_education = null,
    Object? mentor_experience = null,
    Object? role = null,
    Object? role_id = null,
    Object? company_name = null,
    Object? company_description = null,
    Object? cin_no = null,
    Object? designation = null,
    Object? aadhar_image = null,
    Object? aadhar_name = null,
    Object? aadhar_no = null,
    Object? resume = null,
    Object? job_title = null,
    Object? mentor_company_name = null,
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(
      _value.copyWith(
            profile_completed_status: null == profile_completed_status
                ? _value.profile_completed_status
                : profile_completed_status // ignore: cast_nullable_to_non_nullable
                      as bool,
            redirect_page: null == redirect_page
                ? _value.redirect_page
                : redirect_page // ignore: cast_nullable_to_non_nullable
                      as String,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            total_columns: null == total_columns
                ? _value.total_columns
                : total_columns // ignore: cast_nullable_to_non_nullable
                      as String,
            filled_columns: null == filled_columns
                ? _value.filled_columns
                : filled_columns // ignore: cast_nullable_to_non_nullable
                      as String,
            completion_percentage: null == completion_percentage
                ? _value.completion_percentage
                : completion_percentage // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile_no: null == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            state_name: null == state_name
                ? _value.state_name
                : state_name // ignore: cast_nullable_to_non_nullable
                      as String,
            district_name: null == district_name
                ? _value.district_name
                : district_name // ignore: cast_nullable_to_non_nullable
                      as String,
            state_id: null == state_id
                ? _value.state_id
                : state_id // ignore: cast_nullable_to_non_nullable
                      as int,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as int,
            district_id: null == district_id
                ? _value.district_id
                : district_id // ignore: cast_nullable_to_non_nullable
                      as int,
            district: null == district
                ? _value.district
                : district // ignore: cast_nullable_to_non_nullable
                      as int,
            pincode: null == pincode
                ? _value.pincode
                : pincode // ignore: cast_nullable_to_non_nullable
                      as String,
            gender: null == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String,
            gender_id: null == gender_id
                ? _value.gender_id
                : gender_id // ignore: cast_nullable_to_non_nullable
                      as int,
            education_id: null == education_id
                ? _value.education_id
                : education_id // ignore: cast_nullable_to_non_nullable
                      as int,
            work_experience_id: null == work_experience_id
                ? _value.work_experience_id
                : work_experience_id // ignore: cast_nullable_to_non_nullable
                      as int,
            current_year_id: null == current_year_id
                ? _value.current_year_id
                : current_year_id // ignore: cast_nullable_to_non_nullable
                      as int,
            current_year: null == current_year
                ? _value.current_year
                : current_year // ignore: cast_nullable_to_non_nullable
                      as String,
            work_experience: null == work_experience
                ? _value.work_experience
                : work_experience // ignore: cast_nullable_to_non_nullable
                      as String,
            education: null == education
                ? _value.education
                : education // ignore: cast_nullable_to_non_nullable
                      as String,
            university_name: null == university_name
                ? _value.university_name
                : university_name // ignore: cast_nullable_to_non_nullable
                      as String,
            college_name: null == college_name
                ? _value.college_name
                : college_name // ignore: cast_nullable_to_non_nullable
                      as String,
            experience: null == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as String,
            emp_company_name: null == emp_company_name
                ? _value.emp_company_name
                : emp_company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_name: null == main_category_name
                ? _value.main_category_name
                : main_category_name // ignore: cast_nullable_to_non_nullable
                      as String,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<Category>,
            mentor_main_categories: null == mentor_main_categories
                ? _value.mentor_main_categories
                : mentor_main_categories // ignore: cast_nullable_to_non_nullable
                      as List<MentorCategory>,
            sub_categories: null == sub_categories
                ? _value.sub_categories
                : sub_categories // ignore: cast_nullable_to_non_nullable
                      as List<SubCategory>,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_skill: null == mentor_skill
                ? _value.mentor_skill
                : mentor_skill // ignore: cast_nullable_to_non_nullable
                      as String,
            about_me: null == about_me
                ? _value.about_me
                : about_me // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_education: null == mentor_education
                ? _value.mentor_education
                : mentor_education // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_experience: null == mentor_experience
                ? _value.mentor_experience
                : mentor_experience // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            role_id: null == role_id
                ? _value.role_id
                : role_id // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            company_description: null == company_description
                ? _value.company_description
                : company_description // ignore: cast_nullable_to_non_nullable
                      as String,
            cin_no: null == cin_no
                ? _value.cin_no
                : cin_no // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_image: null == aadhar_image
                ? _value.aadhar_image
                : aadhar_image // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_name: null == aadhar_name
                ? _value.aadhar_name
                : aadhar_name // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_no: null == aadhar_no
                ? _value.aadhar_no
                : aadhar_no // ignore: cast_nullable_to_non_nullable
                      as String,
            resume: null == resume
                ? _value.resume
                : resume // ignore: cast_nullable_to_non_nullable
                      as String,
            job_title: null == job_title
                ? _value.job_title
                : job_title // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_company_name: null == mentor_company_name
                ? _value.mentor_company_name
                : mentor_company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProfileDataImplCopyWith<$Res>
    implements $ProfileDataCopyWith<$Res> {
  factory _$$ProfileDataImplCopyWith(
    _$ProfileDataImpl value,
    $Res Function(_$ProfileDataImpl) then,
  ) = __$$ProfileDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool profile_completed_status,
    String redirect_page,
    @JsonKey(fromJson: _toInt) int id,
    String user_id,
    String user_name,
    @JsonKey(fromJson: _toStr) String profile_image,
    String total_columns,
    String filled_columns,
    String completion_percentage,
    String name,
    String mobile_no,
    String email,
    String address,
    String state_name,
    String district_name,
    @JsonKey(fromJson: _toInt) int state_id,
    @JsonKey(fromJson: _toInt) int state,
    @JsonKey(fromJson: _toInt) int district_id,
    @JsonKey(fromJson: _toInt) int district,
    String pincode,
    String gender,
    @JsonKey(fromJson: _toInt) int gender_id,
    @JsonKey(fromJson: _toInt) int education_id,
    @JsonKey(fromJson: _toInt) int work_experience_id,
    @JsonKey(fromJson: _toInt) int current_year_id,
    String current_year,
    String work_experience,
    String education,
    String university_name,
    String college_name,
    String experience,
    String emp_company_name,
    @JsonKey(fromJson: _toStr) String main_category_id,
    String main_category_name,
    @JsonKey(name: 'category_id', fromJson: _toCategoryList)
    List<Category> categories,
    List<MentorCategory> mentor_main_categories,
    @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
    List<SubCategory> sub_categories,
    String skill,
    String mentor_skill,
    String about_me,
    String mentor_education,
    String mentor_experience,
    String role,
    @JsonKey(fromJson: _toStr) String role_id,
    String company_name,
    String company_description,
    String cin_no,
    String designation,
    @JsonKey(fromJson: _toStr) String aadhar_image,
    String aadhar_name,
    String aadhar_no,
    String resume,
    String job_title,
    String mentor_company_name,
    @JsonKey(fromJson: _toDouble) double latitude,
    @JsonKey(fromJson: _toDouble) double longitude,
  });
}

/// @nodoc
class __$$ProfileDataImplCopyWithImpl<$Res>
    extends _$ProfileDataCopyWithImpl<$Res, _$ProfileDataImpl>
    implements _$$ProfileDataImplCopyWith<$Res> {
  __$$ProfileDataImplCopyWithImpl(
    _$ProfileDataImpl _value,
    $Res Function(_$ProfileDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile_completed_status = null,
    Object? redirect_page = null,
    Object? id = null,
    Object? user_id = null,
    Object? user_name = null,
    Object? profile_image = null,
    Object? total_columns = null,
    Object? filled_columns = null,
    Object? completion_percentage = null,
    Object? name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? address = null,
    Object? state_name = null,
    Object? district_name = null,
    Object? state_id = null,
    Object? state = null,
    Object? district_id = null,
    Object? district = null,
    Object? pincode = null,
    Object? gender = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? work_experience_id = null,
    Object? current_year_id = null,
    Object? current_year = null,
    Object? work_experience = null,
    Object? education = null,
    Object? university_name = null,
    Object? college_name = null,
    Object? experience = null,
    Object? emp_company_name = null,
    Object? main_category_id = null,
    Object? main_category_name = null,
    Object? categories = null,
    Object? mentor_main_categories = null,
    Object? sub_categories = null,
    Object? skill = null,
    Object? mentor_skill = null,
    Object? about_me = null,
    Object? mentor_education = null,
    Object? mentor_experience = null,
    Object? role = null,
    Object? role_id = null,
    Object? company_name = null,
    Object? company_description = null,
    Object? cin_no = null,
    Object? designation = null,
    Object? aadhar_image = null,
    Object? aadhar_name = null,
    Object? aadhar_no = null,
    Object? resume = null,
    Object? job_title = null,
    Object? mentor_company_name = null,
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(
      _$ProfileDataImpl(
        profile_completed_status: null == profile_completed_status
            ? _value.profile_completed_status
            : profile_completed_status // ignore: cast_nullable_to_non_nullable
                  as bool,
        redirect_page: null == redirect_page
            ? _value.redirect_page
            : redirect_page // ignore: cast_nullable_to_non_nullable
                  as String,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        total_columns: null == total_columns
            ? _value.total_columns
            : total_columns // ignore: cast_nullable_to_non_nullable
                  as String,
        filled_columns: null == filled_columns
            ? _value.filled_columns
            : filled_columns // ignore: cast_nullable_to_non_nullable
                  as String,
        completion_percentage: null == completion_percentage
            ? _value.completion_percentage
            : completion_percentage // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile_no: null == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        state_name: null == state_name
            ? _value.state_name
            : state_name // ignore: cast_nullable_to_non_nullable
                  as String,
        district_name: null == district_name
            ? _value.district_name
            : district_name // ignore: cast_nullable_to_non_nullable
                  as String,
        state_id: null == state_id
            ? _value.state_id
            : state_id // ignore: cast_nullable_to_non_nullable
                  as int,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as int,
        district_id: null == district_id
            ? _value.district_id
            : district_id // ignore: cast_nullable_to_non_nullable
                  as int,
        district: null == district
            ? _value.district
            : district // ignore: cast_nullable_to_non_nullable
                  as int,
        pincode: null == pincode
            ? _value.pincode
            : pincode // ignore: cast_nullable_to_non_nullable
                  as String,
        gender: null == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String,
        gender_id: null == gender_id
            ? _value.gender_id
            : gender_id // ignore: cast_nullable_to_non_nullable
                  as int,
        education_id: null == education_id
            ? _value.education_id
            : education_id // ignore: cast_nullable_to_non_nullable
                  as int,
        work_experience_id: null == work_experience_id
            ? _value.work_experience_id
            : work_experience_id // ignore: cast_nullable_to_non_nullable
                  as int,
        current_year_id: null == current_year_id
            ? _value.current_year_id
            : current_year_id // ignore: cast_nullable_to_non_nullable
                  as int,
        current_year: null == current_year
            ? _value.current_year
            : current_year // ignore: cast_nullable_to_non_nullable
                  as String,
        work_experience: null == work_experience
            ? _value.work_experience
            : work_experience // ignore: cast_nullable_to_non_nullable
                  as String,
        education: null == education
            ? _value.education
            : education // ignore: cast_nullable_to_non_nullable
                  as String,
        university_name: null == university_name
            ? _value.university_name
            : university_name // ignore: cast_nullable_to_non_nullable
                  as String,
        college_name: null == college_name
            ? _value.college_name
            : college_name // ignore: cast_nullable_to_non_nullable
                  as String,
        experience: null == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as String,
        emp_company_name: null == emp_company_name
            ? _value.emp_company_name
            : emp_company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_name: null == main_category_name
            ? _value.main_category_name
            : main_category_name // ignore: cast_nullable_to_non_nullable
                  as String,
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<Category>,
        mentor_main_categories: null == mentor_main_categories
            ? _value._mentor_main_categories
            : mentor_main_categories // ignore: cast_nullable_to_non_nullable
                  as List<MentorCategory>,
        sub_categories: null == sub_categories
            ? _value._sub_categories
            : sub_categories // ignore: cast_nullable_to_non_nullable
                  as List<SubCategory>,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_skill: null == mentor_skill
            ? _value.mentor_skill
            : mentor_skill // ignore: cast_nullable_to_non_nullable
                  as String,
        about_me: null == about_me
            ? _value.about_me
            : about_me // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_education: null == mentor_education
            ? _value.mentor_education
            : mentor_education // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_experience: null == mentor_experience
            ? _value.mentor_experience
            : mentor_experience // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        role_id: null == role_id
            ? _value.role_id
            : role_id // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        company_description: null == company_description
            ? _value.company_description
            : company_description // ignore: cast_nullable_to_non_nullable
                  as String,
        cin_no: null == cin_no
            ? _value.cin_no
            : cin_no // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_image: null == aadhar_image
            ? _value.aadhar_image
            : aadhar_image // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_name: null == aadhar_name
            ? _value.aadhar_name
            : aadhar_name // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_no: null == aadhar_no
            ? _value.aadhar_no
            : aadhar_no // ignore: cast_nullable_to_non_nullable
                  as String,
        resume: null == resume
            ? _value.resume
            : resume // ignore: cast_nullable_to_non_nullable
                  as String,
        job_title: null == job_title
            ? _value.job_title
            : job_title // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_company_name: null == mentor_company_name
            ? _value.mentor_company_name
            : mentor_company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfileDataImpl implements _ProfileData {
  const _$ProfileDataImpl({
    this.profile_completed_status = false,
    this.redirect_page = '',
    @JsonKey(fromJson: _toInt) this.id = 0,
    this.user_id = '',
    this.user_name = '',
    @JsonKey(fromJson: _toStr) this.profile_image = '',
    this.total_columns = '',
    this.filled_columns = '',
    this.completion_percentage = '',
    this.name = '',
    this.mobile_no = '',
    this.email = '',
    this.address = '',
    this.state_name = '',
    this.district_name = '',
    @JsonKey(fromJson: _toInt) this.state_id = 0,
    @JsonKey(fromJson: _toInt) this.state = 0,
    @JsonKey(fromJson: _toInt) this.district_id = 0,
    @JsonKey(fromJson: _toInt) this.district = 0,
    this.pincode = '',
    this.gender = '',
    @JsonKey(fromJson: _toInt) this.gender_id = 0,
    @JsonKey(fromJson: _toInt) this.education_id = 0,
    @JsonKey(fromJson: _toInt) this.work_experience_id = 0,
    @JsonKey(fromJson: _toInt) this.current_year_id = 0,
    this.current_year = '',
    this.work_experience = '',
    this.education = '',
    this.university_name = '',
    this.college_name = '',
    this.experience = '',
    this.emp_company_name = '',
    @JsonKey(fromJson: _toStr) this.main_category_id = '',
    this.main_category_name = '',
    @JsonKey(name: 'category_id', fromJson: _toCategoryList)
    final List<Category> categories = const [],
    final List<MentorCategory> mentor_main_categories = const [],
    @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
    final List<SubCategory> sub_categories = const [],
    this.skill = '',
    this.mentor_skill = '',
    this.about_me = '',
    this.mentor_education = '',
    this.mentor_experience = '',
    this.role = '',
    @JsonKey(fromJson: _toStr) this.role_id = '',
    this.company_name = '',
    this.company_description = '',
    this.cin_no = '',
    this.designation = '',
    @JsonKey(fromJson: _toStr) this.aadhar_image = '',
    this.aadhar_name = '',
    this.aadhar_no = '',
    this.resume = '',
    this.job_title = '',
    this.mentor_company_name = '',
    @JsonKey(fromJson: _toDouble) this.latitude = 0.0,
    @JsonKey(fromJson: _toDouble) this.longitude = 0.0,
  }) : _categories = categories,
       _mentor_main_categories = mentor_main_categories,
       _sub_categories = sub_categories;

  factory _$ProfileDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileDataImplFromJson(json);

  @override
  @JsonKey()
  final bool profile_completed_status;
  @override
  @JsonKey()
  final String redirect_page;
  // id: int in get_profile response (not in original model — added)
  @override
  @JsonKey(fromJson: _toInt)
  final int id;
  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String user_name;
  // profile_image / aadhar_image can be null from API
  @override
  @JsonKey(fromJson: _toStr)
  final String profile_image;
  @override
  @JsonKey()
  final String total_columns;
  @override
  @JsonKey()
  final String filled_columns;
  @override
  @JsonKey()
  final String completion_percentage;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String state_name;
  @override
  @JsonKey()
  final String district_name;
  @override
  @JsonKey(fromJson: _toInt)
  final int state_id;
  @override
  @JsonKey(fromJson: _toInt)
  final int state;
  @override
  @JsonKey(fromJson: _toInt)
  final int district_id;
  @override
  @JsonKey(fromJson: _toInt)
  final int district;
  @override
  @JsonKey()
  final String pincode;
  @override
  @JsonKey()
  final String gender;
  @override
  @JsonKey(fromJson: _toInt)
  final int gender_id;
  @override
  @JsonKey(fromJson: _toInt)
  final int education_id;
  @override
  @JsonKey(fromJson: _toInt)
  final int work_experience_id;
  @override
  @JsonKey(fromJson: _toInt)
  final int current_year_id;
  @override
  @JsonKey()
  final String current_year;
  @override
  @JsonKey()
  final String work_experience;
  @override
  @JsonKey()
  final String education;
  @override
  @JsonKey()
  final String university_name;
  @override
  @JsonKey()
  final String college_name;
  @override
  @JsonKey()
  final String experience;
  @override
  @JsonKey()
  final String emp_company_name;
  // main_category_id arrives as int 0 from API
  @override
  @JsonKey(fromJson: _toStr)
  final String main_category_id;
  @override
  @JsonKey()
  final String main_category_name;
  // category_id in API = raw int list, mapped to List<Category>
  final List<Category> _categories;
  // category_id in API = raw int list, mapped to List<Category>
  @override
  @JsonKey(name: 'category_id', fromJson: _toCategoryList)
  List<Category> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<MentorCategory> _mentor_main_categories;
  @override
  @JsonKey()
  List<MentorCategory> get mentor_main_categories {
    if (_mentor_main_categories is EqualUnmodifiableListView)
      return _mentor_main_categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mentor_main_categories);
  }

  final List<SubCategory> _sub_categories;
  @override
  @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
  List<SubCategory> get sub_categories {
    if (_sub_categories is EqualUnmodifiableListView) return _sub_categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sub_categories);
  }

  @override
  @JsonKey()
  final String skill;
  @override
  @JsonKey()
  final String mentor_skill;
  @override
  @JsonKey()
  final String about_me;
  @override
  @JsonKey()
  final String mentor_education;
  @override
  @JsonKey()
  final String mentor_experience;
  @override
  @JsonKey()
  final String role;
  // role_id arrives as int 4 from API
  @override
  @JsonKey(fromJson: _toStr)
  final String role_id;
  @override
  @JsonKey()
  final String company_name;
  @override
  @JsonKey()
  final String company_description;
  @override
  @JsonKey()
  final String cin_no;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey(fromJson: _toStr)
  final String aadhar_image;
  @override
  @JsonKey()
  final String aadhar_name;
  @override
  @JsonKey()
  final String aadhar_no;
  // ── Extra fields present in get_profile response ──────────────────────
  @override
  @JsonKey()
  final String resume;
  @override
  @JsonKey()
  final String job_title;
  @override
  @JsonKey()
  final String mentor_company_name;
  // latitude / longitude: double in API — must declare or json_serializable
  // tries to infer type and crashes on cast
  @override
  @JsonKey(fromJson: _toDouble)
  final double latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  final double longitude;

  @override
  String toString() {
    return 'ProfileData(profile_completed_status: $profile_completed_status, redirect_page: $redirect_page, id: $id, user_id: $user_id, user_name: $user_name, profile_image: $profile_image, total_columns: $total_columns, filled_columns: $filled_columns, completion_percentage: $completion_percentage, name: $name, mobile_no: $mobile_no, email: $email, address: $address, state_name: $state_name, district_name: $district_name, state_id: $state_id, state: $state, district_id: $district_id, district: $district, pincode: $pincode, gender: $gender, gender_id: $gender_id, education_id: $education_id, work_experience_id: $work_experience_id, current_year_id: $current_year_id, current_year: $current_year, work_experience: $work_experience, education: $education, university_name: $university_name, college_name: $college_name, experience: $experience, emp_company_name: $emp_company_name, main_category_id: $main_category_id, main_category_name: $main_category_name, categories: $categories, mentor_main_categories: $mentor_main_categories, sub_categories: $sub_categories, skill: $skill, mentor_skill: $mentor_skill, about_me: $about_me, mentor_education: $mentor_education, mentor_experience: $mentor_experience, role: $role, role_id: $role_id, company_name: $company_name, company_description: $company_description, cin_no: $cin_no, designation: $designation, aadhar_image: $aadhar_image, aadhar_name: $aadhar_name, aadhar_no: $aadhar_no, resume: $resume, job_title: $job_title, mentor_company_name: $mentor_company_name, latitude: $latitude, longitude: $longitude)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileDataImpl &&
            (identical(
                  other.profile_completed_status,
                  profile_completed_status,
                ) ||
                other.profile_completed_status == profile_completed_status) &&
            (identical(other.redirect_page, redirect_page) ||
                other.redirect_page == redirect_page) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.total_columns, total_columns) ||
                other.total_columns == total_columns) &&
            (identical(other.filled_columns, filled_columns) ||
                other.filled_columns == filled_columns) &&
            (identical(other.completion_percentage, completion_percentage) ||
                other.completion_percentage == completion_percentage) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.state_name, state_name) ||
                other.state_name == state_name) &&
            (identical(other.district_name, district_name) ||
                other.district_name == district_name) &&
            (identical(other.state_id, state_id) ||
                other.state_id == state_id) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.district_id, district_id) ||
                other.district_id == district_id) &&
            (identical(other.district, district) ||
                other.district == district) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.gender_id, gender_id) ||
                other.gender_id == gender_id) &&
            (identical(other.education_id, education_id) ||
                other.education_id == education_id) &&
            (identical(other.work_experience_id, work_experience_id) ||
                other.work_experience_id == work_experience_id) &&
            (identical(other.current_year_id, current_year_id) ||
                other.current_year_id == current_year_id) &&
            (identical(other.current_year, current_year) ||
                other.current_year == current_year) &&
            (identical(other.work_experience, work_experience) ||
                other.work_experience == work_experience) &&
            (identical(other.education, education) ||
                other.education == education) &&
            (identical(other.university_name, university_name) ||
                other.university_name == university_name) &&
            (identical(other.college_name, college_name) ||
                other.college_name == college_name) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.emp_company_name, emp_company_name) ||
                other.emp_company_name == emp_company_name) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.main_category_name, main_category_name) ||
                other.main_category_name == main_category_name) &&
            const DeepCollectionEquality().equals(
              other._categories,
              _categories,
            ) &&
            const DeepCollectionEquality().equals(
              other._mentor_main_categories,
              _mentor_main_categories,
            ) &&
            const DeepCollectionEquality().equals(
              other._sub_categories,
              _sub_categories,
            ) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.mentor_skill, mentor_skill) ||
                other.mentor_skill == mentor_skill) &&
            (identical(other.about_me, about_me) ||
                other.about_me == about_me) &&
            (identical(other.mentor_education, mentor_education) ||
                other.mentor_education == mentor_education) &&
            (identical(other.mentor_experience, mentor_experience) ||
                other.mentor_experience == mentor_experience) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.role_id, role_id) || other.role_id == role_id) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.company_description, company_description) ||
                other.company_description == company_description) &&
            (identical(other.cin_no, cin_no) || other.cin_no == cin_no) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.aadhar_image, aadhar_image) ||
                other.aadhar_image == aadhar_image) &&
            (identical(other.aadhar_name, aadhar_name) ||
                other.aadhar_name == aadhar_name) &&
            (identical(other.aadhar_no, aadhar_no) ||
                other.aadhar_no == aadhar_no) &&
            (identical(other.resume, resume) || other.resume == resume) &&
            (identical(other.job_title, job_title) ||
                other.job_title == job_title) &&
            (identical(other.mentor_company_name, mentor_company_name) ||
                other.mentor_company_name == mentor_company_name) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    profile_completed_status,
    redirect_page,
    id,
    user_id,
    user_name,
    profile_image,
    total_columns,
    filled_columns,
    completion_percentage,
    name,
    mobile_no,
    email,
    address,
    state_name,
    district_name,
    state_id,
    state,
    district_id,
    district,
    pincode,
    gender,
    gender_id,
    education_id,
    work_experience_id,
    current_year_id,
    current_year,
    work_experience,
    education,
    university_name,
    college_name,
    experience,
    emp_company_name,
    main_category_id,
    main_category_name,
    const DeepCollectionEquality().hash(_categories),
    const DeepCollectionEquality().hash(_mentor_main_categories),
    const DeepCollectionEquality().hash(_sub_categories),
    skill,
    mentor_skill,
    about_me,
    mentor_education,
    mentor_experience,
    role,
    role_id,
    company_name,
    company_description,
    cin_no,
    designation,
    aadhar_image,
    aadhar_name,
    aadhar_no,
    resume,
    job_title,
    mentor_company_name,
    latitude,
    longitude,
  ]);

  /// Create a copy of ProfileData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileDataImplCopyWith<_$ProfileDataImpl> get copyWith =>
      __$$ProfileDataImplCopyWithImpl<_$ProfileDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileDataImplToJson(this);
  }
}

abstract class _ProfileData implements ProfileData {
  const factory _ProfileData({
    final bool profile_completed_status,
    final String redirect_page,
    @JsonKey(fromJson: _toInt) final int id,
    final String user_id,
    final String user_name,
    @JsonKey(fromJson: _toStr) final String profile_image,
    final String total_columns,
    final String filled_columns,
    final String completion_percentage,
    final String name,
    final String mobile_no,
    final String email,
    final String address,
    final String state_name,
    final String district_name,
    @JsonKey(fromJson: _toInt) final int state_id,
    @JsonKey(fromJson: _toInt) final int state,
    @JsonKey(fromJson: _toInt) final int district_id,
    @JsonKey(fromJson: _toInt) final int district,
    final String pincode,
    final String gender,
    @JsonKey(fromJson: _toInt) final int gender_id,
    @JsonKey(fromJson: _toInt) final int education_id,
    @JsonKey(fromJson: _toInt) final int work_experience_id,
    @JsonKey(fromJson: _toInt) final int current_year_id,
    final String current_year,
    final String work_experience,
    final String education,
    final String university_name,
    final String college_name,
    final String experience,
    final String emp_company_name,
    @JsonKey(fromJson: _toStr) final String main_category_id,
    final String main_category_name,
    @JsonKey(name: 'category_id', fromJson: _toCategoryList)
    final List<Category> categories,
    final List<MentorCategory> mentor_main_categories,
    @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
    final List<SubCategory> sub_categories,
    final String skill,
    final String mentor_skill,
    final String about_me,
    final String mentor_education,
    final String mentor_experience,
    final String role,
    @JsonKey(fromJson: _toStr) final String role_id,
    final String company_name,
    final String company_description,
    final String cin_no,
    final String designation,
    @JsonKey(fromJson: _toStr) final String aadhar_image,
    final String aadhar_name,
    final String aadhar_no,
    final String resume,
    final String job_title,
    final String mentor_company_name,
    @JsonKey(fromJson: _toDouble) final double latitude,
    @JsonKey(fromJson: _toDouble) final double longitude,
  }) = _$ProfileDataImpl;

  factory _ProfileData.fromJson(Map<String, dynamic> json) =
      _$ProfileDataImpl.fromJson;

  @override
  bool get profile_completed_status;
  @override
  String get redirect_page; // id: int in get_profile response (not in original model — added)
  @override
  @JsonKey(fromJson: _toInt)
  int get id;
  @override
  String get user_id;
  @override
  String get user_name; // profile_image / aadhar_image can be null from API
  @override
  @JsonKey(fromJson: _toStr)
  String get profile_image;
  @override
  String get total_columns;
  @override
  String get filled_columns;
  @override
  String get completion_percentage;
  @override
  String get name;
  @override
  String get mobile_no;
  @override
  String get email;
  @override
  String get address;
  @override
  String get state_name;
  @override
  String get district_name;
  @override
  @JsonKey(fromJson: _toInt)
  int get state_id;
  @override
  @JsonKey(fromJson: _toInt)
  int get state;
  @override
  @JsonKey(fromJson: _toInt)
  int get district_id;
  @override
  @JsonKey(fromJson: _toInt)
  int get district;
  @override
  String get pincode;
  @override
  String get gender;
  @override
  @JsonKey(fromJson: _toInt)
  int get gender_id;
  @override
  @JsonKey(fromJson: _toInt)
  int get education_id;
  @override
  @JsonKey(fromJson: _toInt)
  int get work_experience_id;
  @override
  @JsonKey(fromJson: _toInt)
  int get current_year_id;
  @override
  String get current_year;
  @override
  String get work_experience;
  @override
  String get education;
  @override
  String get university_name;
  @override
  String get college_name;
  @override
  String get experience;
  @override
  String get emp_company_name; // main_category_id arrives as int 0 from API
  @override
  @JsonKey(fromJson: _toStr)
  String get main_category_id;
  @override
  String get main_category_name; // category_id in API = raw int list, mapped to List<Category>
  @override
  @JsonKey(name: 'category_id', fromJson: _toCategoryList)
  List<Category> get categories;
  @override
  List<MentorCategory> get mentor_main_categories;
  @override
  @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
  List<SubCategory> get sub_categories;
  @override
  String get skill;
  @override
  String get mentor_skill;
  @override
  String get about_me;
  @override
  String get mentor_education;
  @override
  String get mentor_experience;
  @override
  String get role; // role_id arrives as int 4 from API
  @override
  @JsonKey(fromJson: _toStr)
  String get role_id;
  @override
  String get company_name;
  @override
  String get company_description;
  @override
  String get cin_no;
  @override
  String get designation;
  @override
  @JsonKey(fromJson: _toStr)
  String get aadhar_image;
  @override
  String get aadhar_name;
  @override
  String get aadhar_no; // ── Extra fields present in get_profile response ──────────────────────
  @override
  String get resume;
  @override
  String get job_title;
  @override
  String get mentor_company_name; // latitude / longitude: double in API — must declare or json_serializable
  // tries to infer type and crashes on cast
  @override
  @JsonKey(fromJson: _toDouble)
  double get latitude;
  @override
  @JsonKey(fromJson: _toDouble)
  double get longitude;

  /// Create a copy of ProfileData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileDataImplCopyWith<_$ProfileDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Category _$CategoryFromJson(Map<String, dynamic> json) {
  return _Category.fromJson(json);
}

/// @nodoc
mixin _$Category {
  @JsonKey(fromJson: _toInt)
  int get id => throw _privateConstructorUsedError;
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
  $Res call({@JsonKey(fromJson: _toInt) int id, String name});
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
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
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
  $Res call({@JsonKey(fromJson: _toInt) int id, String name});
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
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$CategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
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
    @JsonKey(fromJson: _toInt) this.id = 0,
    this.name = '',
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  @JsonKey(fromJson: _toInt)
  final int id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'Category(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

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
    @JsonKey(fromJson: _toInt) final int id,
    final String name,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  @JsonKey(fromJson: _toInt)
  int get id;
  @override
  String get name;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MentorCategory _$MentorCategoryFromJson(Map<String, dynamic> json) {
  return _MentorCategory.fromJson(json);
}

/// @nodoc
mixin _$MentorCategory {
  @JsonKey(fromJson: _toInt)
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this MentorCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MentorCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MentorCategoryCopyWith<MentorCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MentorCategoryCopyWith<$Res> {
  factory $MentorCategoryCopyWith(
    MentorCategory value,
    $Res Function(MentorCategory) then,
  ) = _$MentorCategoryCopyWithImpl<$Res, MentorCategory>;
  @useResult
  $Res call({@JsonKey(fromJson: _toInt) int id, String name});
}

/// @nodoc
class _$MentorCategoryCopyWithImpl<$Res, $Val extends MentorCategory>
    implements $MentorCategoryCopyWith<$Res> {
  _$MentorCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MentorCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$MentorCategoryImplCopyWith<$Res>
    implements $MentorCategoryCopyWith<$Res> {
  factory _$$MentorCategoryImplCopyWith(
    _$MentorCategoryImpl value,
    $Res Function(_$MentorCategoryImpl) then,
  ) = __$$MentorCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(fromJson: _toInt) int id, String name});
}

/// @nodoc
class __$$MentorCategoryImplCopyWithImpl<$Res>
    extends _$MentorCategoryCopyWithImpl<$Res, _$MentorCategoryImpl>
    implements _$$MentorCategoryImplCopyWith<$Res> {
  __$$MentorCategoryImplCopyWithImpl(
    _$MentorCategoryImpl _value,
    $Res Function(_$MentorCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MentorCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$MentorCategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$MentorCategoryImpl implements _MentorCategory {
  const _$MentorCategoryImpl({
    @JsonKey(fromJson: _toInt) this.id = 0,
    this.name = '',
  });

  factory _$MentorCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$MentorCategoryImplFromJson(json);

  @override
  @JsonKey(fromJson: _toInt)
  final int id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'MentorCategory(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MentorCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of MentorCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MentorCategoryImplCopyWith<_$MentorCategoryImpl> get copyWith =>
      __$$MentorCategoryImplCopyWithImpl<_$MentorCategoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MentorCategoryImplToJson(this);
  }
}

abstract class _MentorCategory implements MentorCategory {
  const factory _MentorCategory({
    @JsonKey(fromJson: _toInt) final int id,
    final String name,
  }) = _$MentorCategoryImpl;

  factory _MentorCategory.fromJson(Map<String, dynamic> json) =
      _$MentorCategoryImpl.fromJson;

  @override
  @JsonKey(fromJson: _toInt)
  int get id;
  @override
  String get name;

  /// Create a copy of MentorCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MentorCategoryImplCopyWith<_$MentorCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubCategory _$SubCategoryFromJson(Map<String, dynamic> json) {
  return _SubCategory.fromJson(json);
}

/// @nodoc
mixin _$SubCategory {
  @JsonKey(fromJson: _toInt)
  int get id => throw _privateConstructorUsedError;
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
  $Res call({@JsonKey(fromJson: _toInt) int id, String name});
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
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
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
  $Res call({@JsonKey(fromJson: _toInt) int id, String name});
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
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$SubCategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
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
    @JsonKey(fromJson: _toInt) this.id = 0,
    this.name = '',
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  @override
  @JsonKey(fromJson: _toInt)
  final int id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'SubCategory(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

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
    @JsonKey(fromJson: _toInt) final int id,
    final String name,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  @override
  @JsonKey(fromJson: _toInt)
  int get id;
  @override
  String get name;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryResponse _$CategoryResponseFromJson(Map<String, dynamic> json) {
  return _CategoryResponse.fromJson(json);
}

/// @nodoc
mixin _$CategoryResponse {
  @JsonKey(fromJson: _toInt)
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<CategoryData> get data => throw _privateConstructorUsedError;

  /// Serializes this CategoryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryResponseCopyWith<CategoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryResponseCopyWith<$Res> {
  factory $CategoryResponseCopyWith(
    CategoryResponse value,
    $Res Function(CategoryResponse) then,
  ) = _$CategoryResponseCopyWithImpl<$Res, CategoryResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _toInt) int code,
    String status,
    List<CategoryData> data,
  });
}

/// @nodoc
class _$CategoryResponseCopyWithImpl<$Res, $Val extends CategoryResponse>
    implements $CategoryResponseCopyWith<$Res> {
  _$CategoryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null, Object? status = null, Object? data = null}) {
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
                      as List<CategoryData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryResponseImplCopyWith<$Res>
    implements $CategoryResponseCopyWith<$Res> {
  factory _$$CategoryResponseImplCopyWith(
    _$CategoryResponseImpl value,
    $Res Function(_$CategoryResponseImpl) then,
  ) = __$$CategoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _toInt) int code,
    String status,
    List<CategoryData> data,
  });
}

/// @nodoc
class __$$CategoryResponseImplCopyWithImpl<$Res>
    extends _$CategoryResponseCopyWithImpl<$Res, _$CategoryResponseImpl>
    implements _$$CategoryResponseImplCopyWith<$Res> {
  __$$CategoryResponseImplCopyWithImpl(
    _$CategoryResponseImpl _value,
    $Res Function(_$CategoryResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null, Object? status = null, Object? data = null}) {
    return _then(
      _$CategoryResponseImpl(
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
                  as List<CategoryData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryResponseImpl implements _CategoryResponse {
  const _$CategoryResponseImpl({
    @JsonKey(fromJson: _toInt) this.code = 0,
    this.status = '',
    final List<CategoryData> data = const [],
  }) : _data = data;

  factory _$CategoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _toInt)
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<CategoryData> _data;
  @override
  @JsonKey()
  List<CategoryData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CategoryResponse(code: $code, status: $status, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryResponseImplCopyWith<_$CategoryResponseImpl> get copyWith =>
      __$$CategoryResponseImplCopyWithImpl<_$CategoryResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryResponseImplToJson(this);
  }
}

abstract class _CategoryResponse implements CategoryResponse {
  const factory _CategoryResponse({
    @JsonKey(fromJson: _toInt) final int code,
    final String status,
    final List<CategoryData> data,
  }) = _$CategoryResponseImpl;

  factory _CategoryResponse.fromJson(Map<String, dynamic> json) =
      _$CategoryResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _toInt)
  int get code;
  @override
  String get status;
  @override
  List<CategoryData> get data;

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryResponseImplCopyWith<_$CategoryResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryData _$CategoryDataFromJson(Map<String, dynamic> json) {
  return _CategoryData.fromJson(json);
}

/// @nodoc
mixin _$CategoryData {
  @JsonKey(fromJson: _toInt)
  int get id => throw _privateConstructorUsedError;
  String get category_name => throw _privateConstructorUsedError;

  /// Serializes this CategoryData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryDataCopyWith<CategoryData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryDataCopyWith<$Res> {
  factory $CategoryDataCopyWith(
    CategoryData value,
    $Res Function(CategoryData) then,
  ) = _$CategoryDataCopyWithImpl<$Res, CategoryData>;
  @useResult
  $Res call({@JsonKey(fromJson: _toInt) int id, String category_name});
}

/// @nodoc
class _$CategoryDataCopyWithImpl<$Res, $Val extends CategoryData>
    implements $CategoryDataCopyWith<$Res> {
  _$CategoryDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? category_name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            category_name: null == category_name
                ? _value.category_name
                : category_name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryDataImplCopyWith<$Res>
    implements $CategoryDataCopyWith<$Res> {
  factory _$$CategoryDataImplCopyWith(
    _$CategoryDataImpl value,
    $Res Function(_$CategoryDataImpl) then,
  ) = __$$CategoryDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(fromJson: _toInt) int id, String category_name});
}

/// @nodoc
class __$$CategoryDataImplCopyWithImpl<$Res>
    extends _$CategoryDataCopyWithImpl<$Res, _$CategoryDataImpl>
    implements _$$CategoryDataImplCopyWith<$Res> {
  __$$CategoryDataImplCopyWithImpl(
    _$CategoryDataImpl _value,
    $Res Function(_$CategoryDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? category_name = null}) {
    return _then(
      _$CategoryDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        category_name: null == category_name
            ? _value.category_name
            : category_name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryDataImpl implements _CategoryData {
  const _$CategoryDataImpl({
    @JsonKey(fromJson: _toInt) this.id = 0,
    this.category_name = '',
  });

  factory _$CategoryDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryDataImplFromJson(json);

  @override
  @JsonKey(fromJson: _toInt)
  final int id;
  @override
  @JsonKey()
  final String category_name;

  @override
  String toString() {
    return 'CategoryData(id: $id, category_name: $category_name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category_name, category_name) ||
                other.category_name == category_name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, category_name);

  /// Create a copy of CategoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryDataImplCopyWith<_$CategoryDataImpl> get copyWith =>
      __$$CategoryDataImplCopyWithImpl<_$CategoryDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryDataImplToJson(this);
  }
}

abstract class _CategoryData implements CategoryData {
  const factory _CategoryData({
    @JsonKey(fromJson: _toInt) final int id,
    final String category_name,
  }) = _$CategoryDataImpl;

  factory _CategoryData.fromJson(Map<String, dynamic> json) =
      _$CategoryDataImpl.fromJson;

  @override
  @JsonKey(fromJson: _toInt)
  int get id;
  @override
  String get category_name;

  /// Create a copy of CategoryData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryDataImplCopyWith<_$CategoryDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrfileRequest _$PrfileRequestFromJson(Map<String, dynamic> json) {
  return _PrfileRequest.fromJson(json);
}

/// @nodoc
mixin _$PrfileRequest {
  String get user_id => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get pincode => throw _privateConstructorUsedError;
  String get skill => throw _privateConstructorUsedError;
  String get company_description => throw _privateConstructorUsedError;
  String get cin_no => throw _privateConstructorUsedError;
  int get state => throw _privateConstructorUsedError;
  int get district => throw _privateConstructorUsedError;
  int get gender_id => throw _privateConstructorUsedError;
  int get education_id => throw _privateConstructorUsedError;
  int get current_year_id => throw _privateConstructorUsedError;
  int get work_experience_id => throw _privateConstructorUsedError;
  String get emp_company_name => throw _privateConstructorUsedError;
  String get university_name => throw _privateConstructorUsedError;
  String get college_name => throw _privateConstructorUsedError;
  String get main_category_id => throw _privateConstructorUsedError;
  List<int> get category_id => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get aadhar_image => throw _privateConstructorUsedError;

  /// Serializes this PrfileRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrfileRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrfileRequestCopyWith<PrfileRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrfileRequestCopyWith<$Res> {
  factory $PrfileRequestCopyWith(
    PrfileRequest value,
    $Res Function(PrfileRequest) then,
  ) = _$PrfileRequestCopyWithImpl<$Res, PrfileRequest>;
  @useResult
  $Res call({
    String user_id,
    String mobile_no,
    String email,
    String address,
    String pincode,
    String skill,
    String company_description,
    String cin_no,
    int state,
    int district,
    int gender_id,
    int education_id,
    int current_year_id,
    int work_experience_id,
    String emp_company_name,
    String university_name,
    String college_name,
    String main_category_id,
    List<int> category_id,
    String role,
    String aadhar_image,
  });
}

/// @nodoc
class _$PrfileRequestCopyWithImpl<$Res, $Val extends PrfileRequest>
    implements $PrfileRequestCopyWith<$Res> {
  _$PrfileRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrfileRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? address = null,
    Object? pincode = null,
    Object? skill = null,
    Object? company_description = null,
    Object? cin_no = null,
    Object? state = null,
    Object? district = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? current_year_id = null,
    Object? work_experience_id = null,
    Object? emp_company_name = null,
    Object? university_name = null,
    Object? college_name = null,
    Object? main_category_id = null,
    Object? category_id = null,
    Object? role = null,
    Object? aadhar_image = null,
  }) {
    return _then(
      _value.copyWith(
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile_no: null == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            pincode: null == pincode
                ? _value.pincode
                : pincode // ignore: cast_nullable_to_non_nullable
                      as String,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            company_description: null == company_description
                ? _value.company_description
                : company_description // ignore: cast_nullable_to_non_nullable
                      as String,
            cin_no: null == cin_no
                ? _value.cin_no
                : cin_no // ignore: cast_nullable_to_non_nullable
                      as String,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as int,
            district: null == district
                ? _value.district
                : district // ignore: cast_nullable_to_non_nullable
                      as int,
            gender_id: null == gender_id
                ? _value.gender_id
                : gender_id // ignore: cast_nullable_to_non_nullable
                      as int,
            education_id: null == education_id
                ? _value.education_id
                : education_id // ignore: cast_nullable_to_non_nullable
                      as int,
            current_year_id: null == current_year_id
                ? _value.current_year_id
                : current_year_id // ignore: cast_nullable_to_non_nullable
                      as int,
            work_experience_id: null == work_experience_id
                ? _value.work_experience_id
                : work_experience_id // ignore: cast_nullable_to_non_nullable
                      as int,
            emp_company_name: null == emp_company_name
                ? _value.emp_company_name
                : emp_company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            university_name: null == university_name
                ? _value.university_name
                : university_name // ignore: cast_nullable_to_non_nullable
                      as String,
            college_name: null == college_name
                ? _value.college_name
                : college_name // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as List<int>,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_image: null == aadhar_image
                ? _value.aadhar_image
                : aadhar_image // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrfileRequestImplCopyWith<$Res>
    implements $PrfileRequestCopyWith<$Res> {
  factory _$$PrfileRequestImplCopyWith(
    _$PrfileRequestImpl value,
    $Res Function(_$PrfileRequestImpl) then,
  ) = __$$PrfileRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String user_id,
    String mobile_no,
    String email,
    String address,
    String pincode,
    String skill,
    String company_description,
    String cin_no,
    int state,
    int district,
    int gender_id,
    int education_id,
    int current_year_id,
    int work_experience_id,
    String emp_company_name,
    String university_name,
    String college_name,
    String main_category_id,
    List<int> category_id,
    String role,
    String aadhar_image,
  });
}

/// @nodoc
class __$$PrfileRequestImplCopyWithImpl<$Res>
    extends _$PrfileRequestCopyWithImpl<$Res, _$PrfileRequestImpl>
    implements _$$PrfileRequestImplCopyWith<$Res> {
  __$$PrfileRequestImplCopyWithImpl(
    _$PrfileRequestImpl _value,
    $Res Function(_$PrfileRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrfileRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? address = null,
    Object? pincode = null,
    Object? skill = null,
    Object? company_description = null,
    Object? cin_no = null,
    Object? state = null,
    Object? district = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? current_year_id = null,
    Object? work_experience_id = null,
    Object? emp_company_name = null,
    Object? university_name = null,
    Object? college_name = null,
    Object? main_category_id = null,
    Object? category_id = null,
    Object? role = null,
    Object? aadhar_image = null,
  }) {
    return _then(
      _$PrfileRequestImpl(
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile_no: null == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        pincode: null == pincode
            ? _value.pincode
            : pincode // ignore: cast_nullable_to_non_nullable
                  as String,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        company_description: null == company_description
            ? _value.company_description
            : company_description // ignore: cast_nullable_to_non_nullable
                  as String,
        cin_no: null == cin_no
            ? _value.cin_no
            : cin_no // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as int,
        district: null == district
            ? _value.district
            : district // ignore: cast_nullable_to_non_nullable
                  as int,
        gender_id: null == gender_id
            ? _value.gender_id
            : gender_id // ignore: cast_nullable_to_non_nullable
                  as int,
        education_id: null == education_id
            ? _value.education_id
            : education_id // ignore: cast_nullable_to_non_nullable
                  as int,
        current_year_id: null == current_year_id
            ? _value.current_year_id
            : current_year_id // ignore: cast_nullable_to_non_nullable
                  as int,
        work_experience_id: null == work_experience_id
            ? _value.work_experience_id
            : work_experience_id // ignore: cast_nullable_to_non_nullable
                  as int,
        emp_company_name: null == emp_company_name
            ? _value.emp_company_name
            : emp_company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        university_name: null == university_name
            ? _value.university_name
            : university_name // ignore: cast_nullable_to_non_nullable
                  as String,
        college_name: null == college_name
            ? _value.college_name
            : college_name // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        category_id: null == category_id
            ? _value._category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_image: null == aadhar_image
            ? _value.aadhar_image
            : aadhar_image // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrfileRequestImpl implements _PrfileRequest {
  const _$PrfileRequestImpl({
    this.user_id = '',
    this.mobile_no = '',
    this.email = '',
    this.address = '',
    this.pincode = '',
    this.skill = '',
    this.company_description = '',
    this.cin_no = '',
    this.state = 0,
    this.district = 0,
    this.gender_id = 0,
    this.education_id = 0,
    this.current_year_id = 0,
    this.work_experience_id = 0,
    this.emp_company_name = '',
    this.university_name = '',
    this.college_name = '',
    this.main_category_id = '',
    final List<int> category_id = const [],
    this.role = '',
    this.aadhar_image = '',
  }) : _category_id = category_id;

  factory _$PrfileRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrfileRequestImplFromJson(json);

  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String pincode;
  @override
  @JsonKey()
  final String skill;
  @override
  @JsonKey()
  final String company_description;
  @override
  @JsonKey()
  final String cin_no;
  @override
  @JsonKey()
  final int state;
  @override
  @JsonKey()
  final int district;
  @override
  @JsonKey()
  final int gender_id;
  @override
  @JsonKey()
  final int education_id;
  @override
  @JsonKey()
  final int current_year_id;
  @override
  @JsonKey()
  final int work_experience_id;
  @override
  @JsonKey()
  final String emp_company_name;
  @override
  @JsonKey()
  final String university_name;
  @override
  @JsonKey()
  final String college_name;
  @override
  @JsonKey()
  final String main_category_id;
  final List<int> _category_id;
  @override
  @JsonKey()
  List<int> get category_id {
    if (_category_id is EqualUnmodifiableListView) return _category_id;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_category_id);
  }

  @override
  @JsonKey()
  final String role;
  @override
  @JsonKey()
  final String aadhar_image;

  @override
  String toString() {
    return 'PrfileRequest(user_id: $user_id, mobile_no: $mobile_no, email: $email, address: $address, pincode: $pincode, skill: $skill, company_description: $company_description, cin_no: $cin_no, state: $state, district: $district, gender_id: $gender_id, education_id: $education_id, current_year_id: $current_year_id, work_experience_id: $work_experience_id, emp_company_name: $emp_company_name, university_name: $university_name, college_name: $college_name, main_category_id: $main_category_id, category_id: $category_id, role: $role, aadhar_image: $aadhar_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrfileRequestImpl &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.company_description, company_description) ||
                other.company_description == company_description) &&
            (identical(other.cin_no, cin_no) || other.cin_no == cin_no) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.district, district) ||
                other.district == district) &&
            (identical(other.gender_id, gender_id) ||
                other.gender_id == gender_id) &&
            (identical(other.education_id, education_id) ||
                other.education_id == education_id) &&
            (identical(other.current_year_id, current_year_id) ||
                other.current_year_id == current_year_id) &&
            (identical(other.work_experience_id, work_experience_id) ||
                other.work_experience_id == work_experience_id) &&
            (identical(other.emp_company_name, emp_company_name) ||
                other.emp_company_name == emp_company_name) &&
            (identical(other.university_name, university_name) ||
                other.university_name == university_name) &&
            (identical(other.college_name, college_name) ||
                other.college_name == college_name) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            const DeepCollectionEquality().equals(
              other._category_id,
              _category_id,
            ) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.aadhar_image, aadhar_image) ||
                other.aadhar_image == aadhar_image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    user_id,
    mobile_no,
    email,
    address,
    pincode,
    skill,
    company_description,
    cin_no,
    state,
    district,
    gender_id,
    education_id,
    current_year_id,
    work_experience_id,
    emp_company_name,
    university_name,
    college_name,
    main_category_id,
    const DeepCollectionEquality().hash(_category_id),
    role,
    aadhar_image,
  ]);

  /// Create a copy of PrfileRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrfileRequestImplCopyWith<_$PrfileRequestImpl> get copyWith =>
      __$$PrfileRequestImplCopyWithImpl<_$PrfileRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrfileRequestImplToJson(this);
  }
}

abstract class _PrfileRequest implements PrfileRequest {
  const factory _PrfileRequest({
    final String user_id,
    final String mobile_no,
    final String email,
    final String address,
    final String pincode,
    final String skill,
    final String company_description,
    final String cin_no,
    final int state,
    final int district,
    final int gender_id,
    final int education_id,
    final int current_year_id,
    final int work_experience_id,
    final String emp_company_name,
    final String university_name,
    final String college_name,
    final String main_category_id,
    final List<int> category_id,
    final String role,
    final String aadhar_image,
  }) = _$PrfileRequestImpl;

  factory _PrfileRequest.fromJson(Map<String, dynamic> json) =
      _$PrfileRequestImpl.fromJson;

  @override
  String get user_id;
  @override
  String get mobile_no;
  @override
  String get email;
  @override
  String get address;
  @override
  String get pincode;
  @override
  String get skill;
  @override
  String get company_description;
  @override
  String get cin_no;
  @override
  int get state;
  @override
  int get district;
  @override
  int get gender_id;
  @override
  int get education_id;
  @override
  int get current_year_id;
  @override
  int get work_experience_id;
  @override
  String get emp_company_name;
  @override
  String get university_name;
  @override
  String get college_name;
  @override
  String get main_category_id;
  @override
  List<int> get category_id;
  @override
  String get role;
  @override
  String get aadhar_image;

  /// Create a copy of PrfileRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrfileRequestImplCopyWith<_$PrfileRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfileResponse1 _$ProfileResponse1FromJson(Map<String, dynamic> json) {
  return _ProfileResponse1.fromJson(json);
}

/// @nodoc
mixin _$ProfileResponse1 {
  String get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this ProfileResponse1 to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProfileResponse1
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfileResponse1CopyWith<ProfileResponse1> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileResponse1CopyWith<$Res> {
  factory $ProfileResponse1CopyWith(
    ProfileResponse1 value,
    $Res Function(ProfileResponse1) then,
  ) = _$ProfileResponse1CopyWithImpl<$Res, ProfileResponse1>;
  @useResult
  $Res call({String code, String status, String message});
}

/// @nodoc
class _$ProfileResponse1CopyWithImpl<$Res, $Val extends ProfileResponse1>
    implements $ProfileResponse1CopyWith<$Res> {
  _$ProfileResponse1CopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileResponse1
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
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$ProfileResponse1ImplCopyWith<$Res>
    implements $ProfileResponse1CopyWith<$Res> {
  factory _$$ProfileResponse1ImplCopyWith(
    _$ProfileResponse1Impl value,
    $Res Function(_$ProfileResponse1Impl) then,
  ) = __$$ProfileResponse1ImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, String status, String message});
}

/// @nodoc
class __$$ProfileResponse1ImplCopyWithImpl<$Res>
    extends _$ProfileResponse1CopyWithImpl<$Res, _$ProfileResponse1Impl>
    implements _$$ProfileResponse1ImplCopyWith<$Res> {
  __$$ProfileResponse1ImplCopyWithImpl(
    _$ProfileResponse1Impl _value,
    $Res Function(_$ProfileResponse1Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileResponse1
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _$ProfileResponse1Impl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfileResponse1Impl implements _ProfileResponse1 {
  const _$ProfileResponse1Impl({
    this.code = '',
    this.status = '',
    this.message = '',
  });

  factory _$ProfileResponse1Impl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileResponse1ImplFromJson(json);

  @override
  @JsonKey()
  final String code;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'ProfileResponse1(code: $code, status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileResponse1Impl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, status, message);

  /// Create a copy of ProfileResponse1
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileResponse1ImplCopyWith<_$ProfileResponse1Impl> get copyWith =>
      __$$ProfileResponse1ImplCopyWithImpl<_$ProfileResponse1Impl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileResponse1ImplToJson(this);
  }
}

abstract class _ProfileResponse1 implements ProfileResponse1 {
  const factory _ProfileResponse1({
    final String code,
    final String status,
    final String message,
  }) = _$ProfileResponse1Impl;

  factory _ProfileResponse1.fromJson(Map<String, dynamic> json) =
      _$ProfileResponse1Impl.fromJson;

  @override
  String get code;
  @override
  String get status;
  @override
  String get message;

  /// Create a copy of ProfileResponse1
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileResponse1ImplCopyWith<_$ProfileResponse1Impl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrfileRequest1 _$PrfileRequest1FromJson(Map<String, dynamic> json) {
  return _PrfileRequest1.fromJson(json);
}

/// @nodoc
mixin _$PrfileRequest1 {
  /// Serializes this PrfileRequest1 to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrfileRequest1CopyWith<$Res> {
  factory $PrfileRequest1CopyWith(
    PrfileRequest1 value,
    $Res Function(PrfileRequest1) then,
  ) = _$PrfileRequest1CopyWithImpl<$Res, PrfileRequest1>;
}

/// @nodoc
class _$PrfileRequest1CopyWithImpl<$Res, $Val extends PrfileRequest1>
    implements $PrfileRequest1CopyWith<$Res> {
  _$PrfileRequest1CopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrfileRequest1
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$PrfileRequest1ImplCopyWith<$Res> {
  factory _$$PrfileRequest1ImplCopyWith(
    _$PrfileRequest1Impl value,
    $Res Function(_$PrfileRequest1Impl) then,
  ) = __$$PrfileRequest1ImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PrfileRequest1ImplCopyWithImpl<$Res>
    extends _$PrfileRequest1CopyWithImpl<$Res, _$PrfileRequest1Impl>
    implements _$$PrfileRequest1ImplCopyWith<$Res> {
  __$$PrfileRequest1ImplCopyWithImpl(
    _$PrfileRequest1Impl _value,
    $Res Function(_$PrfileRequest1Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrfileRequest1
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$PrfileRequest1Impl implements _PrfileRequest1 {
  const _$PrfileRequest1Impl();

  factory _$PrfileRequest1Impl.fromJson(Map<String, dynamic> json) =>
      _$$PrfileRequest1ImplFromJson(json);

  @override
  String toString() {
    return 'PrfileRequest1()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PrfileRequest1Impl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  Map<String, dynamic> toJson() {
    return _$$PrfileRequest1ImplToJson(this);
  }
}

abstract class _PrfileRequest1 implements PrfileRequest1 {
  const factory _PrfileRequest1() = _$PrfileRequest1Impl;

  factory _PrfileRequest1.fromJson(Map<String, dynamic> json) =
      _$PrfileRequest1Impl.fromJson;
}

PrfileRequest2 _$PrfileRequest2FromJson(Map<String, dynamic> json) {
  return _PrfileRequest2.fromJson(json);
}

/// @nodoc
mixin _$PrfileRequest2 {
  /// Serializes this PrfileRequest2 to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrfileRequest2CopyWith<$Res> {
  factory $PrfileRequest2CopyWith(
    PrfileRequest2 value,
    $Res Function(PrfileRequest2) then,
  ) = _$PrfileRequest2CopyWithImpl<$Res, PrfileRequest2>;
}

/// @nodoc
class _$PrfileRequest2CopyWithImpl<$Res, $Val extends PrfileRequest2>
    implements $PrfileRequest2CopyWith<$Res> {
  _$PrfileRequest2CopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrfileRequest2
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$PrfileRequest2ImplCopyWith<$Res> {
  factory _$$PrfileRequest2ImplCopyWith(
    _$PrfileRequest2Impl value,
    $Res Function(_$PrfileRequest2Impl) then,
  ) = __$$PrfileRequest2ImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PrfileRequest2ImplCopyWithImpl<$Res>
    extends _$PrfileRequest2CopyWithImpl<$Res, _$PrfileRequest2Impl>
    implements _$$PrfileRequest2ImplCopyWith<$Res> {
  __$$PrfileRequest2ImplCopyWithImpl(
    _$PrfileRequest2Impl _value,
    $Res Function(_$PrfileRequest2Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrfileRequest2
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$PrfileRequest2Impl implements _PrfileRequest2 {
  const _$PrfileRequest2Impl();

  factory _$PrfileRequest2Impl.fromJson(Map<String, dynamic> json) =>
      _$$PrfileRequest2ImplFromJson(json);

  @override
  String toString() {
    return 'PrfileRequest2()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PrfileRequest2Impl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  Map<String, dynamic> toJson() {
    return _$$PrfileRequest2ImplToJson(this);
  }
}

abstract class _PrfileRequest2 implements PrfileRequest2 {
  const factory _PrfileRequest2() = _$PrfileRequest2Impl;

  factory _PrfileRequest2.fromJson(Map<String, dynamic> json) =
      _$PrfileRequest2Impl.fromJson;
}

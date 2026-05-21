// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employer_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EmployeerResponse _$EmployeerResponseFromJson(Map<String, dynamic> json) {
  return _EmployeerResponse.fromJson(json);
}

/// @nodoc
mixin _$EmployeerResponse {
  String get code => throw _privateConstructorUsedError; // String — not Int
  String get status => throw _privateConstructorUsedError;
  String get count => throw _privateConstructorUsedError; // String — not Int
  bool get posted_status =>
      throw _privateConstructorUsedError; //@Default(0) int total_jobs_posted,
  @_StringConverter()
  String get total_jobs_posted => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<EmployeerData> get data => throw _privateConstructorUsedError;

  /// Serializes this EmployeerResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployeerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeerResponseCopyWith<EmployeerResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeerResponseCopyWith<$Res> {
  factory $EmployeerResponseCopyWith(
    EmployeerResponse value,
    $Res Function(EmployeerResponse) then,
  ) = _$EmployeerResponseCopyWithImpl<$Res, EmployeerResponse>;
  @useResult
  $Res call({
    String code,
    String status,
    String count,
    bool posted_status,
    @_StringConverter() String total_jobs_posted,
    String message,
    List<EmployeerData> data,
  });
}

/// @nodoc
class _$EmployeerResponseCopyWithImpl<$Res, $Val extends EmployeerResponse>
    implements $EmployeerResponseCopyWith<$Res> {
  _$EmployeerResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? count = null,
    Object? posted_status = null,
    Object? total_jobs_posted = null,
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
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as String,
            posted_status: null == posted_status
                ? _value.posted_status
                : posted_status // ignore: cast_nullable_to_non_nullable
                      as bool,
            total_jobs_posted: null == total_jobs_posted
                ? _value.total_jobs_posted
                : total_jobs_posted // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<EmployeerData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployeerResponseImplCopyWith<$Res>
    implements $EmployeerResponseCopyWith<$Res> {
  factory _$$EmployeerResponseImplCopyWith(
    _$EmployeerResponseImpl value,
    $Res Function(_$EmployeerResponseImpl) then,
  ) = __$$EmployeerResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String code,
    String status,
    String count,
    bool posted_status,
    @_StringConverter() String total_jobs_posted,
    String message,
    List<EmployeerData> data,
  });
}

/// @nodoc
class __$$EmployeerResponseImplCopyWithImpl<$Res>
    extends _$EmployeerResponseCopyWithImpl<$Res, _$EmployeerResponseImpl>
    implements _$$EmployeerResponseImplCopyWith<$Res> {
  __$$EmployeerResponseImplCopyWithImpl(
    _$EmployeerResponseImpl _value,
    $Res Function(_$EmployeerResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? count = null,
    Object? posted_status = null,
    Object? total_jobs_posted = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$EmployeerResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as String,
        posted_status: null == posted_status
            ? _value.posted_status
            : posted_status // ignore: cast_nullable_to_non_nullable
                  as bool,
        total_jobs_posted: null == total_jobs_posted
            ? _value.total_jobs_posted
            : total_jobs_posted // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<EmployeerData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeerResponseImpl implements _EmployeerResponse {
  const _$EmployeerResponseImpl({
    this.code = '',
    this.status = '',
    this.count = '',
    this.posted_status = false,
    @_StringConverter() this.total_jobs_posted = '',
    this.message = '',
    final List<EmployeerData> data = const [],
  }) : _data = data;

  factory _$EmployeerResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeerResponseImplFromJson(json);

  @override
  @JsonKey()
  final String code;
  // String — not Int
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String count;
  // String — not Int
  @override
  @JsonKey()
  final bool posted_status;
  //@Default(0) int total_jobs_posted,
  @override
  @JsonKey()
  @_StringConverter()
  final String total_jobs_posted;
  @override
  @JsonKey()
  final String message;
  final List<EmployeerData> _data;
  @override
  @JsonKey()
  List<EmployeerData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'EmployeerResponse(code: $code, status: $status, count: $count, posted_status: $posted_status, total_jobs_posted: $total_jobs_posted, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeerResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.posted_status, posted_status) ||
                other.posted_status == posted_status) &&
            (identical(other.total_jobs_posted, total_jobs_posted) ||
                other.total_jobs_posted == total_jobs_posted) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    count,
    posted_status,
    total_jobs_posted,
    message,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of EmployeerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeerResponseImplCopyWith<_$EmployeerResponseImpl> get copyWith =>
      __$$EmployeerResponseImplCopyWithImpl<_$EmployeerResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeerResponseImplToJson(this);
  }
}

abstract class _EmployeerResponse implements EmployeerResponse {
  const factory _EmployeerResponse({
    final String code,
    final String status,
    final String count,
    final bool posted_status,
    @_StringConverter() final String total_jobs_posted,
    final String message,
    final List<EmployeerData> data,
  }) = _$EmployeerResponseImpl;

  factory _EmployeerResponse.fromJson(Map<String, dynamic> json) =
      _$EmployeerResponseImpl.fromJson;

  @override
  String get code; // String — not Int
  @override
  String get status;
  @override
  String get count; // String — not Int
  @override
  bool get posted_status; //@Default(0) int total_jobs_posted,
  @override
  @_StringConverter()
  String get total_jobs_posted;
  @override
  String get message;
  @override
  List<EmployeerData> get data;

  /// Create a copy of EmployeerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeerResponseImplCopyWith<_$EmployeerResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmployeerData _$EmployeerDataFromJson(Map<String, dynamic> json) {
  return _EmployeerData.fromJson(json);
}

/// @nodoc
mixin _$EmployeerData {
  //@Default('') String id,
  @_StringConverter()
  String get id => throw _privateConstructorUsedError; //@Default('') String user_id,
  @_StringConverter()
  String get user_id => throw _privateConstructorUsedError;
  String get available_status => throw _privateConstructorUsedError;
  String get selected_status => throw _privateConstructorUsedError;
  String get already_applied => throw _privateConstructorUsedError;
  String get user_name => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get mentor_education => throw _privateConstructorUsedError;
  String get mentor_experience => throw _privateConstructorUsedError;
  String get skill => throw _privateConstructorUsedError;
  String get mentor_skill => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get aadhar_image => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get job_request_date => throw _privateConstructorUsedError;
  String get job_request_id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get company_name =>
      throw _privateConstructorUsedError; //@Default('') String salary_amount,
  @_StringConverter()
  String get salary_amount => throw _privateConstructorUsedError; //@Default('') String salary,
  @_StringConverter()
  String get salary => throw _privateConstructorUsedError;
  String get salary_type => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  List<JobType> get job_types => throw _privateConstructorUsedError;
  List<Category> get categories => throw _privateConstructorUsedError;
  List<SubCategory> get sub_categories => throw _privateConstructorUsedError;
  bool get mentor_connected_status => throw _privateConstructorUsedError;
  String get job_title => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  List<EmpData> get empdata => throw _privateConstructorUsedError;

  /// Serializes this EmployeerData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployeerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeerDataCopyWith<EmployeerData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeerDataCopyWith<$Res> {
  factory $EmployeerDataCopyWith(
    EmployeerData value,
    $Res Function(EmployeerData) then,
  ) = _$EmployeerDataCopyWithImpl<$Res, EmployeerData>;
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String user_id,
    String available_status,
    String selected_status,
    String already_applied,
    String user_name,
    String mobile_no,
    String email,
    String mentor_education,
    String mentor_experience,
    String skill,
    String mentor_skill,
    String designation,
    String address,
    String profile_image,
    String aadhar_image,
    String image,
    String job_request_date,
    String job_request_id,
    String title,
    String description,
    String location,
    String name,
    String company_name,
    @_StringConverter() String salary_amount,
    @_StringConverter() String salary,
    String salary_type,
    String created_at,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
    bool mentor_connected_status,
    String job_title,
    String job_id,
    List<EmpData> empdata,
  });
}

/// @nodoc
class _$EmployeerDataCopyWithImpl<$Res, $Val extends EmployeerData>
    implements $EmployeerDataCopyWith<$Res> {
  _$EmployeerDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? available_status = null,
    Object? selected_status = null,
    Object? already_applied = null,
    Object? user_name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? mentor_education = null,
    Object? mentor_experience = null,
    Object? skill = null,
    Object? mentor_skill = null,
    Object? designation = null,
    Object? address = null,
    Object? profile_image = null,
    Object? aadhar_image = null,
    Object? image = null,
    Object? job_request_date = null,
    Object? job_request_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? name = null,
    Object? company_name = null,
    Object? salary_amount = null,
    Object? salary = null,
    Object? salary_type = null,
    Object? created_at = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? mentor_connected_status = null,
    Object? job_title = null,
    Object? job_id = null,
    Object? empdata = null,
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
            available_status: null == available_status
                ? _value.available_status
                : available_status // ignore: cast_nullable_to_non_nullable
                      as String,
            selected_status: null == selected_status
                ? _value.selected_status
                : selected_status // ignore: cast_nullable_to_non_nullable
                      as String,
            already_applied: null == already_applied
                ? _value.already_applied
                : already_applied // ignore: cast_nullable_to_non_nullable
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
            mentor_education: null == mentor_education
                ? _value.mentor_education
                : mentor_education // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_experience: null == mentor_experience
                ? _value.mentor_experience
                : mentor_experience // ignore: cast_nullable_to_non_nullable
                      as String,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_skill: null == mentor_skill
                ? _value.mentor_skill
                : mentor_skill // ignore: cast_nullable_to_non_nullable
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
            aadhar_image: null == aadhar_image
                ? _value.aadhar_image
                : aadhar_image // ignore: cast_nullable_to_non_nullable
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
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_amount: null == salary_amount
                ? _value.salary_amount
                : salary_amount // ignore: cast_nullable_to_non_nullable
                      as String,
            salary: null == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type: null == salary_type
                ? _value.salary_type
                : salary_type // ignore: cast_nullable_to_non_nullable
                      as String,
            created_at: null == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String,
            job_types: null == job_types
                ? _value.job_types
                : job_types // ignore: cast_nullable_to_non_nullable
                      as List<JobType>,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<Category>,
            sub_categories: null == sub_categories
                ? _value.sub_categories
                : sub_categories // ignore: cast_nullable_to_non_nullable
                      as List<SubCategory>,
            mentor_connected_status: null == mentor_connected_status
                ? _value.mentor_connected_status
                : mentor_connected_status // ignore: cast_nullable_to_non_nullable
                      as bool,
            job_title: null == job_title
                ? _value.job_title
                : job_title // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            empdata: null == empdata
                ? _value.empdata
                : empdata // ignore: cast_nullable_to_non_nullable
                      as List<EmpData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployeerDataImplCopyWith<$Res>
    implements $EmployeerDataCopyWith<$Res> {
  factory _$$EmployeerDataImplCopyWith(
    _$EmployeerDataImpl value,
    $Res Function(_$EmployeerDataImpl) then,
  ) = __$$EmployeerDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String id,
    @_StringConverter() String user_id,
    String available_status,
    String selected_status,
    String already_applied,
    String user_name,
    String mobile_no,
    String email,
    String mentor_education,
    String mentor_experience,
    String skill,
    String mentor_skill,
    String designation,
    String address,
    String profile_image,
    String aadhar_image,
    String image,
    String job_request_date,
    String job_request_id,
    String title,
    String description,
    String location,
    String name,
    String company_name,
    @_StringConverter() String salary_amount,
    @_StringConverter() String salary,
    String salary_type,
    String created_at,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
    bool mentor_connected_status,
    String job_title,
    String job_id,
    List<EmpData> empdata,
  });
}

/// @nodoc
class __$$EmployeerDataImplCopyWithImpl<$Res>
    extends _$EmployeerDataCopyWithImpl<$Res, _$EmployeerDataImpl>
    implements _$$EmployeerDataImplCopyWith<$Res> {
  __$$EmployeerDataImplCopyWithImpl(
    _$EmployeerDataImpl _value,
    $Res Function(_$EmployeerDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? available_status = null,
    Object? selected_status = null,
    Object? already_applied = null,
    Object? user_name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? mentor_education = null,
    Object? mentor_experience = null,
    Object? skill = null,
    Object? mentor_skill = null,
    Object? designation = null,
    Object? address = null,
    Object? profile_image = null,
    Object? aadhar_image = null,
    Object? image = null,
    Object? job_request_date = null,
    Object? job_request_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? name = null,
    Object? company_name = null,
    Object? salary_amount = null,
    Object? salary = null,
    Object? salary_type = null,
    Object? created_at = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? mentor_connected_status = null,
    Object? job_title = null,
    Object? job_id = null,
    Object? empdata = null,
  }) {
    return _then(
      _$EmployeerDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        available_status: null == available_status
            ? _value.available_status
            : available_status // ignore: cast_nullable_to_non_nullable
                  as String,
        selected_status: null == selected_status
            ? _value.selected_status
            : selected_status // ignore: cast_nullable_to_non_nullable
                  as String,
        already_applied: null == already_applied
            ? _value.already_applied
            : already_applied // ignore: cast_nullable_to_non_nullable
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
        mentor_education: null == mentor_education
            ? _value.mentor_education
            : mentor_education // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_experience: null == mentor_experience
            ? _value.mentor_experience
            : mentor_experience // ignore: cast_nullable_to_non_nullable
                  as String,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_skill: null == mentor_skill
            ? _value.mentor_skill
            : mentor_skill // ignore: cast_nullable_to_non_nullable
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
        aadhar_image: null == aadhar_image
            ? _value.aadhar_image
            : aadhar_image // ignore: cast_nullable_to_non_nullable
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
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_amount: null == salary_amount
            ? _value.salary_amount
            : salary_amount // ignore: cast_nullable_to_non_nullable
                  as String,
        salary: null == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type: null == salary_type
            ? _value.salary_type
            : salary_type // ignore: cast_nullable_to_non_nullable
                  as String,
        created_at: null == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String,
        job_types: null == job_types
            ? _value._job_types
            : job_types // ignore: cast_nullable_to_non_nullable
                  as List<JobType>,
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<Category>,
        sub_categories: null == sub_categories
            ? _value._sub_categories
            : sub_categories // ignore: cast_nullable_to_non_nullable
                  as List<SubCategory>,
        mentor_connected_status: null == mentor_connected_status
            ? _value.mentor_connected_status
            : mentor_connected_status // ignore: cast_nullable_to_non_nullable
                  as bool,
        job_title: null == job_title
            ? _value.job_title
            : job_title // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        empdata: null == empdata
            ? _value._empdata
            : empdata // ignore: cast_nullable_to_non_nullable
                  as List<EmpData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeerDataImpl implements _EmployeerData {
  const _$EmployeerDataImpl({
    @_StringConverter() this.id = '',
    @_StringConverter() this.user_id = '',
    this.available_status = '',
    this.selected_status = '',
    this.already_applied = '',
    this.user_name = '',
    this.mobile_no = '',
    this.email = '',
    this.mentor_education = '',
    this.mentor_experience = '',
    this.skill = '',
    this.mentor_skill = '',
    this.designation = '',
    this.address = '',
    this.profile_image = '',
    this.aadhar_image = '',
    this.image = '',
    this.job_request_date = '',
    this.job_request_id = '',
    this.title = '',
    this.description = '',
    this.location = '',
    this.name = '',
    this.company_name = '',
    @_StringConverter() this.salary_amount = '',
    @_StringConverter() this.salary = '',
    this.salary_type = '',
    this.created_at = '',
    final List<JobType> job_types = const [],
    final List<Category> categories = const [],
    final List<SubCategory> sub_categories = const [],
    this.mentor_connected_status = false,
    this.job_title = '',
    this.job_id = '',
    final List<EmpData> empdata = const [],
  }) : _job_types = job_types,
       _categories = categories,
       _sub_categories = sub_categories,
       _empdata = empdata;

  factory _$EmployeerDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeerDataImplFromJson(json);

  //@Default('') String id,
  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  //@Default('') String user_id,
  @override
  @JsonKey()
  @_StringConverter()
  final String user_id;
  @override
  @JsonKey()
  final String available_status;
  @override
  @JsonKey()
  final String selected_status;
  @override
  @JsonKey()
  final String already_applied;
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
  @JsonKey()
  final String mentor_education;
  @override
  @JsonKey()
  final String mentor_experience;
  @override
  @JsonKey()
  final String skill;
  @override
  @JsonKey()
  final String mentor_skill;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String profile_image;
  @override
  @JsonKey()
  final String aadhar_image;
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
  final String name;
  @override
  @JsonKey()
  final String company_name;
  //@Default('') String salary_amount,
  @override
  @JsonKey()
  @_StringConverter()
  final String salary_amount;
  //@Default('') String salary,
  @override
  @JsonKey()
  @_StringConverter()
  final String salary;
  @override
  @JsonKey()
  final String salary_type;
  @override
  @JsonKey()
  final String created_at;
  final List<JobType> _job_types;
  @override
  @JsonKey()
  List<JobType> get job_types {
    if (_job_types is EqualUnmodifiableListView) return _job_types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_job_types);
  }

  final List<Category> _categories;
  @override
  @JsonKey()
  List<Category> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<SubCategory> _sub_categories;
  @override
  @JsonKey()
  List<SubCategory> get sub_categories {
    if (_sub_categories is EqualUnmodifiableListView) return _sub_categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sub_categories);
  }

  @override
  @JsonKey()
  final bool mentor_connected_status;
  @override
  @JsonKey()
  final String job_title;
  @override
  @JsonKey()
  final String job_id;
  final List<EmpData> _empdata;
  @override
  @JsonKey()
  List<EmpData> get empdata {
    if (_empdata is EqualUnmodifiableListView) return _empdata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_empdata);
  }

  @override
  String toString() {
    return 'EmployeerData(id: $id, user_id: $user_id, available_status: $available_status, selected_status: $selected_status, already_applied: $already_applied, user_name: $user_name, mobile_no: $mobile_no, email: $email, mentor_education: $mentor_education, mentor_experience: $mentor_experience, skill: $skill, mentor_skill: $mentor_skill, designation: $designation, address: $address, profile_image: $profile_image, aadhar_image: $aadhar_image, image: $image, job_request_date: $job_request_date, job_request_id: $job_request_id, title: $title, description: $description, location: $location, name: $name, company_name: $company_name, salary_amount: $salary_amount, salary: $salary, salary_type: $salary_type, created_at: $created_at, job_types: $job_types, categories: $categories, sub_categories: $sub_categories, mentor_connected_status: $mentor_connected_status, job_title: $job_title, job_id: $job_id, empdata: $empdata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeerDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.available_status, available_status) ||
                other.available_status == available_status) &&
            (identical(other.selected_status, selected_status) ||
                other.selected_status == selected_status) &&
            (identical(other.already_applied, already_applied) ||
                other.already_applied == already_applied) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.mentor_education, mentor_education) ||
                other.mentor_education == mentor_education) &&
            (identical(other.mentor_experience, mentor_experience) ||
                other.mentor_experience == mentor_experience) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.mentor_skill, mentor_skill) ||
                other.mentor_skill == mentor_skill) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.aadhar_image, aadhar_image) ||
                other.aadhar_image == aadhar_image) &&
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
            (identical(other.name, name) || other.name == name) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.salary_amount, salary_amount) ||
                other.salary_amount == salary_amount) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.salary_type, salary_type) ||
                other.salary_type == salary_type) &&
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
            (identical(
                  other.mentor_connected_status,
                  mentor_connected_status,
                ) ||
                other.mentor_connected_status == mentor_connected_status) &&
            (identical(other.job_title, job_title) ||
                other.job_title == job_title) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            const DeepCollectionEquality().equals(other._empdata, _empdata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    user_id,
    available_status,
    selected_status,
    already_applied,
    user_name,
    mobile_no,
    email,
    mentor_education,
    mentor_experience,
    skill,
    mentor_skill,
    designation,
    address,
    profile_image,
    aadhar_image,
    image,
    job_request_date,
    job_request_id,
    title,
    description,
    location,
    name,
    company_name,
    salary_amount,
    salary,
    salary_type,
    created_at,
    const DeepCollectionEquality().hash(_job_types),
    const DeepCollectionEquality().hash(_categories),
    const DeepCollectionEquality().hash(_sub_categories),
    mentor_connected_status,
    job_title,
    job_id,
    const DeepCollectionEquality().hash(_empdata),
  ]);

  /// Create a copy of EmployeerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeerDataImplCopyWith<_$EmployeerDataImpl> get copyWith =>
      __$$EmployeerDataImplCopyWithImpl<_$EmployeerDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeerDataImplToJson(this);
  }
}

abstract class _EmployeerData implements EmployeerData {
  const factory _EmployeerData({
    @_StringConverter() final String id,
    @_StringConverter() final String user_id,
    final String available_status,
    final String selected_status,
    final String already_applied,
    final String user_name,
    final String mobile_no,
    final String email,
    final String mentor_education,
    final String mentor_experience,
    final String skill,
    final String mentor_skill,
    final String designation,
    final String address,
    final String profile_image,
    final String aadhar_image,
    final String image,
    final String job_request_date,
    final String job_request_id,
    final String title,
    final String description,
    final String location,
    final String name,
    final String company_name,
    @_StringConverter() final String salary_amount,
    @_StringConverter() final String salary,
    final String salary_type,
    final String created_at,
    final List<JobType> job_types,
    final List<Category> categories,
    final List<SubCategory> sub_categories,
    final bool mentor_connected_status,
    final String job_title,
    final String job_id,
    final List<EmpData> empdata,
  }) = _$EmployeerDataImpl;

  factory _EmployeerData.fromJson(Map<String, dynamic> json) =
      _$EmployeerDataImpl.fromJson;

  //@Default('') String id,
  @override
  @_StringConverter()
  String get id; //@Default('') String user_id,
  @override
  @_StringConverter()
  String get user_id;
  @override
  String get available_status;
  @override
  String get selected_status;
  @override
  String get already_applied;
  @override
  String get user_name;
  @override
  String get mobile_no;
  @override
  String get email;
  @override
  String get mentor_education;
  @override
  String get mentor_experience;
  @override
  String get skill;
  @override
  String get mentor_skill;
  @override
  String get designation;
  @override
  String get address;
  @override
  String get profile_image;
  @override
  String get aadhar_image;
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
  String get name;
  @override
  String get company_name; //@Default('') String salary_amount,
  @override
  @_StringConverter()
  String get salary_amount; //@Default('') String salary,
  @override
  @_StringConverter()
  String get salary;
  @override
  String get salary_type;
  @override
  String get created_at;
  @override
  List<JobType> get job_types;
  @override
  List<Category> get categories;
  @override
  List<SubCategory> get sub_categories;
  @override
  bool get mentor_connected_status;
  @override
  String get job_title;
  @override
  String get job_id;
  @override
  List<EmpData> get empdata;

  /// Create a copy of EmployeerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeerDataImplCopyWith<_$EmployeerDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmpData _$EmpDataFromJson(Map<String, dynamic> json) {
  return _EmpData.fromJson(json);
}

/// @nodoc
mixin _$EmpData {
  //String? job_request_id,
  @_StringConverter()
  String get job_request_id => throw _privateConstructorUsedError; //String? job_id,
  @_StringConverter()
  String get job_id => throw _privateConstructorUsedError;
  String? get job_request_status => throw _privateConstructorUsedError;
  String? get job_request_date => throw _privateConstructorUsedError;
  String? get status_date =>
      throw _privateConstructorUsedError; //@Default('') String user_id,
  @_StringConverter()
  String get user_id => throw _privateConstructorUsedError;
  String get user_name =>
      throw _privateConstructorUsedError; //@Default('') String mobile_no,
  @_StringConverter()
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
    @_StringConverter() String job_request_id,
    @_StringConverter() String job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    @_StringConverter() String user_id,
    String user_name,
    @_StringConverter() String mobile_no,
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
    Object? job_request_id = null,
    Object? job_id = null,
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
            job_request_id: null == job_request_id
                ? _value.job_request_id
                : job_request_id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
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
    @_StringConverter() String job_request_id,
    @_StringConverter() String job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    @_StringConverter() String user_id,
    String user_name,
    @_StringConverter() String mobile_no,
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
    Object? job_request_id = null,
    Object? job_id = null,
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
        job_request_id: null == job_request_id
            ? _value.job_request_id
            : job_request_id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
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
    @_StringConverter() this.job_request_id = '',
    @_StringConverter() this.job_id = '',
    this.job_request_status,
    this.job_request_date,
    this.status_date,
    @_StringConverter() this.user_id = '',
    this.user_name = '',
    @_StringConverter() this.mobile_no = '',
    this.email = '',
    this.select_status,
    this.apply_status,
    this.apply_date,
  });

  factory _$EmpDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmpDataImplFromJson(json);

  //String? job_request_id,
  @override
  @JsonKey()
  @_StringConverter()
  final String job_request_id;
  //String? job_id,
  @override
  @JsonKey()
  @_StringConverter()
  final String job_id;
  @override
  final String? job_request_status;
  @override
  final String? job_request_date;
  @override
  final String? status_date;
  //@Default('') String user_id,
  @override
  @JsonKey()
  @_StringConverter()
  final String user_id;
  @override
  @JsonKey()
  final String user_name;
  //@Default('') String mobile_no,
  @override
  @JsonKey()
  @_StringConverter()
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
    @_StringConverter() final String job_request_id,
    @_StringConverter() final String job_id,
    final String? job_request_status,
    final String? job_request_date,
    final String? status_date,
    @_StringConverter() final String user_id,
    final String user_name,
    @_StringConverter() final String mobile_no,
    final String email,
    final String? select_status,
    final String? apply_status,
    final String? apply_date,
  }) = _$EmpDataImpl;

  factory _EmpData.fromJson(Map<String, dynamic> json) = _$EmpDataImpl.fromJson;

  //String? job_request_id,
  @override
  @_StringConverter()
  String get job_request_id; //String? job_id,
  @override
  @_StringConverter()
  String get job_id;
  @override
  String? get job_request_status;
  @override
  String? get job_request_date;
  @override
  String? get status_date; //@Default('') String user_id,
  @override
  @_StringConverter()
  String get user_id;
  @override
  String get user_name; //@Default('') String mobile_no,
  @override
  @_StringConverter()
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
  //@Default(0) int category_ids,
  @_StringConverter()
  String get category_ids => throw _privateConstructorUsedError;
  String get category_names =>
      throw _privateConstructorUsedError; //@Default('') String vacancies, // String in Kotlin
  @_StringConverter()
  String get vacancies => throw _privateConstructorUsedError;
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
    String category_names,
    @_StringConverter() String vacancies,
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
    Object? category_names = null,
    Object? vacancies = null,
    Object? name = null,
  }) {
    return _then(
      _value.copyWith(
            category_ids: null == category_ids
                ? _value.category_ids
                : category_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            category_names: null == category_names
                ? _value.category_names
                : category_names // ignore: cast_nullable_to_non_nullable
                      as String,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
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
    String category_names,
    @_StringConverter() String vacancies,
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
    Object? category_names = null,
    Object? vacancies = null,
    Object? name = null,
  }) {
    return _then(
      _$CategoryImpl(
        category_ids: null == category_ids
            ? _value.category_ids
            : category_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        category_names: null == category_names
            ? _value.category_names
            : category_names // ignore: cast_nullable_to_non_nullable
                  as String,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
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
    this.category_names = '',
    @_StringConverter() this.vacancies = '',
    this.name = '',
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  //@Default(0) int category_ids,
  @override
  @JsonKey()
  @_StringConverter()
  final String category_ids;
  @override
  @JsonKey()
  final String category_names;
  //@Default('') String vacancies, // String in Kotlin
  @override
  @JsonKey()
  @_StringConverter()
  final String vacancies;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'Category(category_ids: $category_ids, category_names: $category_names, vacancies: $vacancies, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.category_ids, category_ids) ||
                other.category_ids == category_ids) &&
            (identical(other.category_names, category_names) ||
                other.category_names == category_names) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category_ids, category_names, vacancies, name);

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
    final String category_names,
    @_StringConverter() final String vacancies,
    final String name,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  //@Default(0) int category_ids,
  @override
  @_StringConverter()
  String get category_ids;
  @override
  String get category_names; //@Default('') String vacancies, // String in Kotlin
  @override
  @_StringConverter()
  String get vacancies;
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
  //@Default(0) int sub_category_ids,
  @_StringConverter()
  String get sub_category_ids => throw _privateConstructorUsedError;
  String get sub_category_names => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @_StringConverter()
  String get vacancies => throw _privateConstructorUsedError;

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
    @_StringConverter() String vacancies,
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
    Object? vacancies = null,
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
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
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
    @_StringConverter() String vacancies,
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
    Object? vacancies = null,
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
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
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
    @_StringConverter() this.vacancies = '',
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  //@Default(0) int sub_category_ids,
  @override
  @JsonKey()
  @_StringConverter()
  final String sub_category_ids;
  @override
  @JsonKey()
  final String sub_category_names;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  @_StringConverter()
  final String vacancies;

  @override
  String toString() {
    return 'SubCategory(sub_category_ids: $sub_category_ids, sub_category_names: $sub_category_names, name: $name, vacancies: $vacancies)';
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
            (identical(other.name, name) || other.name == name) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sub_category_ids,
    sub_category_names,
    name,
    vacancies,
  );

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
    @_StringConverter() final String vacancies,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  //@Default(0) int sub_category_ids,
  @override
  @_StringConverter()
  String get sub_category_ids;
  @override
  String get sub_category_names;
  @override
  String get name;
  @override
  @_StringConverter()
  String get vacancies;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmployeerRequest _$EmployeerRequestFromJson(Map<String, dynamic> json) {
  return _EmployeerRequest.fromJson(json);
}

/// @nodoc
mixin _$EmployeerRequest {
  String get token => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  List<String> get employee_ids => throw _privateConstructorUsedError;

  /// Serializes this EmployeerRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployeerRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeerRequestCopyWith<EmployeerRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeerRequestCopyWith<$Res> {
  factory $EmployeerRequestCopyWith(
    EmployeerRequest value,
    $Res Function(EmployeerRequest) then,
  ) = _$EmployeerRequestCopyWithImpl<$Res, EmployeerRequest>;
  @useResult
  $Res call({
    String token,
    String user_id,
    String job_id,
    List<String> employee_ids,
  });
}

/// @nodoc
class _$EmployeerRequestCopyWithImpl<$Res, $Val extends EmployeerRequest>
    implements $EmployeerRequestCopyWith<$Res> {
  _$EmployeerRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeerRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? user_id = null,
    Object? job_id = null,
    Object? employee_ids = null,
  }) {
    return _then(
      _value.copyWith(
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            employee_ids: null == employee_ids
                ? _value.employee_ids
                : employee_ids // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployeerRequestImplCopyWith<$Res>
    implements $EmployeerRequestCopyWith<$Res> {
  factory _$$EmployeerRequestImplCopyWith(
    _$EmployeerRequestImpl value,
    $Res Function(_$EmployeerRequestImpl) then,
  ) = __$$EmployeerRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String token,
    String user_id,
    String job_id,
    List<String> employee_ids,
  });
}

/// @nodoc
class __$$EmployeerRequestImplCopyWithImpl<$Res>
    extends _$EmployeerRequestCopyWithImpl<$Res, _$EmployeerRequestImpl>
    implements _$$EmployeerRequestImplCopyWith<$Res> {
  __$$EmployeerRequestImplCopyWithImpl(
    _$EmployeerRequestImpl _value,
    $Res Function(_$EmployeerRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeerRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? user_id = null,
    Object? job_id = null,
    Object? employee_ids = null,
  }) {
    return _then(
      _$EmployeerRequestImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        employee_ids: null == employee_ids
            ? _value._employee_ids
            : employee_ids // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeerRequestImpl implements _EmployeerRequest {
  const _$EmployeerRequestImpl({
    this.token = '',
    this.user_id = '',
    this.job_id = '',
    final List<String> employee_ids = const [],
  }) : _employee_ids = employee_ids;

  factory _$EmployeerRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeerRequestImplFromJson(json);

  @override
  @JsonKey()
  final String token;
  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String job_id;
  final List<String> _employee_ids;
  @override
  @JsonKey()
  List<String> get employee_ids {
    if (_employee_ids is EqualUnmodifiableListView) return _employee_ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_employee_ids);
  }

  @override
  String toString() {
    return 'EmployeerRequest(token: $token, user_id: $user_id, job_id: $job_id, employee_ids: $employee_ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeerRequestImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            const DeepCollectionEquality().equals(
              other._employee_ids,
              _employee_ids,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    token,
    user_id,
    job_id,
    const DeepCollectionEquality().hash(_employee_ids),
  );

  /// Create a copy of EmployeerRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeerRequestImplCopyWith<_$EmployeerRequestImpl> get copyWith =>
      __$$EmployeerRequestImplCopyWithImpl<_$EmployeerRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeerRequestImplToJson(this);
  }
}

abstract class _EmployeerRequest implements EmployeerRequest {
  const factory _EmployeerRequest({
    final String token,
    final String user_id,
    final String job_id,
    final List<String> employee_ids,
  }) = _$EmployeerRequestImpl;

  factory _EmployeerRequest.fromJson(Map<String, dynamic> json) =
      _$EmployeerRequestImpl.fromJson;

  @override
  String get token;
  @override
  String get user_id;
  @override
  String get job_id;
  @override
  List<String> get employee_ids;

  /// Create a copy of EmployeerRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeerRequestImplCopyWith<_$EmployeerRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

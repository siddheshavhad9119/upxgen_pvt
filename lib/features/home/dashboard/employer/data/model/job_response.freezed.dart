// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

JobResponse _$JobResponseFromJson(Map<String, dynamic> json) {
  return _JobResponse.fromJson(json);
}

/// @nodoc
mixin _$JobResponse {
  String get code => throw _privateConstructorUsedError; // String — not Int
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<JobItem> get data => throw _privateConstructorUsedError;

  /// Serializes this JobResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobResponseCopyWith<JobResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobResponseCopyWith<$Res> {
  factory $JobResponseCopyWith(
    JobResponse value,
    $Res Function(JobResponse) then,
  ) = _$JobResponseCopyWithImpl<$Res, JobResponse>;
  @useResult
  $Res call({String code, String status, String message, List<JobItem> data});
}

/// @nodoc
class _$JobResponseCopyWithImpl<$Res, $Val extends JobResponse>
    implements $JobResponseCopyWith<$Res> {
  _$JobResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobResponse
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
                      as List<JobItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobResponseImplCopyWith<$Res>
    implements $JobResponseCopyWith<$Res> {
  factory _$$JobResponseImplCopyWith(
    _$JobResponseImpl value,
    $Res Function(_$JobResponseImpl) then,
  ) = __$$JobResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, String status, String message, List<JobItem> data});
}

/// @nodoc
class __$$JobResponseImplCopyWithImpl<$Res>
    extends _$JobResponseCopyWithImpl<$Res, _$JobResponseImpl>
    implements _$$JobResponseImplCopyWith<$Res> {
  __$$JobResponseImplCopyWithImpl(
    _$JobResponseImpl _value,
    $Res Function(_$JobResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobResponse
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
      _$JobResponseImpl(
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
                  as List<JobItem>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobResponseImpl implements _JobResponse {
  const _$JobResponseImpl({
    this.code = '',
    this.status = '',
    this.message = '',
    final List<JobItem> data = const [],
  }) : _data = data;

  factory _$JobResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobResponseImplFromJson(json);

  @override
  @JsonKey()
  final String code;
  // String — not Int
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  final List<JobItem> _data;
  @override
  @JsonKey()
  List<JobItem> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'JobResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobResponseImpl &&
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

  /// Create a copy of JobResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobResponseImplCopyWith<_$JobResponseImpl> get copyWith =>
      __$$JobResponseImplCopyWithImpl<_$JobResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobResponseImplToJson(this);
  }
}

abstract class _JobResponse implements JobResponse {
  const factory _JobResponse({
    final String code,
    final String status,
    final String message,
    final List<JobItem> data,
  }) = _$JobResponseImpl;

  factory _JobResponse.fromJson(Map<String, dynamic> json) =
      _$JobResponseImpl.fromJson;

  @override
  String get code; // String — not Int
  @override
  String get status;
  @override
  String get message;
  @override
  List<JobItem> get data;

  /// Create a copy of JobResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobResponseImplCopyWith<_$JobResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobItem _$JobItemFromJson(Map<String, dynamic> json) {
  return _JobItem.fromJson(json);
}

/// @nodoc
mixin _$JobItem {
  String get id => throw _privateConstructorUsedError;
  String get job_title => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  String get employer_id => throw _privateConstructorUsedError;
  String get employer_name => throw _privateConstructorUsedError;
  String get user_name => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get skill => throw _privateConstructorUsedError;
  String get job_request_date => throw _privateConstructorUsedError;
  String get apply_date => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get aadhar_image => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  List<EmployeeData> get empdata => throw _privateConstructorUsedError;
  String get available_status => throw _privateConstructorUsedError;
  String get selected_status => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get select_status =>
      throw _privateConstructorUsedError; // var in Kotlin — mutable UI state
  String get location => throw _privateConstructorUsedError;
  String get salary => throw _privateConstructorUsedError;
  String get salary_type => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  List<JobType> get job_types => throw _privateConstructorUsedError;
  List<Category> get categories => throw _privateConstructorUsedError;
  List<SubCategory> get sub_categories => throw _privateConstructorUsedError;
  List<ApplyCategory> get applied_categories =>
      throw _privateConstructorUsedError;

  /// Serializes this JobItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobItemCopyWith<JobItem> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobItemCopyWith<$Res> {
  factory $JobItemCopyWith(JobItem value, $Res Function(JobItem) then) =
      _$JobItemCopyWithImpl<$Res, JobItem>;
  @useResult
  $Res call({
    String id,
    String job_title,
    String job_id,
    String employer_id,
    String employer_name,
    String user_name,
    String title,
    String name,
    String mobile_no,
    String address,
    String skill,
    String job_request_date,
    String apply_date,
    String email,
    String profile_image,
    String aadhar_image,
    String company_name,
    String description,
    List<EmployeeData> empdata,
    String available_status,
    String selected_status,
    String designation,
    String select_status,
    String location,
    String salary,
    String salary_type,
    String created_at,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
    List<ApplyCategory> applied_categories,
  });
}

/// @nodoc
class _$JobItemCopyWithImpl<$Res, $Val extends JobItem>
    implements $JobItemCopyWith<$Res> {
  _$JobItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? job_title = null,
    Object? job_id = null,
    Object? employer_id = null,
    Object? employer_name = null,
    Object? user_name = null,
    Object? title = null,
    Object? name = null,
    Object? mobile_no = null,
    Object? address = null,
    Object? skill = null,
    Object? job_request_date = null,
    Object? apply_date = null,
    Object? email = null,
    Object? profile_image = null,
    Object? aadhar_image = null,
    Object? company_name = null,
    Object? description = null,
    Object? empdata = null,
    Object? available_status = null,
    Object? selected_status = null,
    Object? designation = null,
    Object? select_status = null,
    Object? location = null,
    Object? salary = null,
    Object? salary_type = null,
    Object? created_at = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? applied_categories = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_title: null == job_title
                ? _value.job_title
                : job_title // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            employer_id: null == employer_id
                ? _value.employer_id
                : employer_id // ignore: cast_nullable_to_non_nullable
                      as String,
            employer_name: null == employer_name
                ? _value.employer_name
                : employer_name // ignore: cast_nullable_to_non_nullable
                      as String,
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile_no: null == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            job_request_date: null == job_request_date
                ? _value.job_request_date
                : job_request_date // ignore: cast_nullable_to_non_nullable
                      as String,
            apply_date: null == apply_date
                ? _value.apply_date
                : apply_date // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_image: null == aadhar_image
                ? _value.aadhar_image
                : aadhar_image // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            empdata: null == empdata
                ? _value.empdata
                : empdata // ignore: cast_nullable_to_non_nullable
                      as List<EmployeeData>,
            available_status: null == available_status
                ? _value.available_status
                : available_status // ignore: cast_nullable_to_non_nullable
                      as String,
            selected_status: null == selected_status
                ? _value.selected_status
                : selected_status // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            select_status: null == select_status
                ? _value.select_status
                : select_status // ignore: cast_nullable_to_non_nullable
                      as String,
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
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
            applied_categories: null == applied_categories
                ? _value.applied_categories
                : applied_categories // ignore: cast_nullable_to_non_nullable
                      as List<ApplyCategory>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobItemImplCopyWith<$Res> implements $JobItemCopyWith<$Res> {
  factory _$$JobItemImplCopyWith(
    _$JobItemImpl value,
    $Res Function(_$JobItemImpl) then,
  ) = __$$JobItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String job_title,
    String job_id,
    String employer_id,
    String employer_name,
    String user_name,
    String title,
    String name,
    String mobile_no,
    String address,
    String skill,
    String job_request_date,
    String apply_date,
    String email,
    String profile_image,
    String aadhar_image,
    String company_name,
    String description,
    List<EmployeeData> empdata,
    String available_status,
    String selected_status,
    String designation,
    String select_status,
    String location,
    String salary,
    String salary_type,
    String created_at,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
    List<ApplyCategory> applied_categories,
  });
}

/// @nodoc
class __$$JobItemImplCopyWithImpl<$Res>
    extends _$JobItemCopyWithImpl<$Res, _$JobItemImpl>
    implements _$$JobItemImplCopyWith<$Res> {
  __$$JobItemImplCopyWithImpl(
    _$JobItemImpl _value,
    $Res Function(_$JobItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? job_title = null,
    Object? job_id = null,
    Object? employer_id = null,
    Object? employer_name = null,
    Object? user_name = null,
    Object? title = null,
    Object? name = null,
    Object? mobile_no = null,
    Object? address = null,
    Object? skill = null,
    Object? job_request_date = null,
    Object? apply_date = null,
    Object? email = null,
    Object? profile_image = null,
    Object? aadhar_image = null,
    Object? company_name = null,
    Object? description = null,
    Object? empdata = null,
    Object? available_status = null,
    Object? selected_status = null,
    Object? designation = null,
    Object? select_status = null,
    Object? location = null,
    Object? salary = null,
    Object? salary_type = null,
    Object? created_at = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
    Object? applied_categories = null,
  }) {
    return _then(
      _$JobItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_title: null == job_title
            ? _value.job_title
            : job_title // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        employer_id: null == employer_id
            ? _value.employer_id
            : employer_id // ignore: cast_nullable_to_non_nullable
                  as String,
        employer_name: null == employer_name
            ? _value.employer_name
            : employer_name // ignore: cast_nullable_to_non_nullable
                  as String,
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile_no: null == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        job_request_date: null == job_request_date
            ? _value.job_request_date
            : job_request_date // ignore: cast_nullable_to_non_nullable
                  as String,
        apply_date: null == apply_date
            ? _value.apply_date
            : apply_date // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_image: null == aadhar_image
            ? _value.aadhar_image
            : aadhar_image // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        empdata: null == empdata
            ? _value._empdata
            : empdata // ignore: cast_nullable_to_non_nullable
                  as List<EmployeeData>,
        available_status: null == available_status
            ? _value.available_status
            : available_status // ignore: cast_nullable_to_non_nullable
                  as String,
        selected_status: null == selected_status
            ? _value.selected_status
            : selected_status // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        select_status: null == select_status
            ? _value.select_status
            : select_status // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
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
        applied_categories: null == applied_categories
            ? _value._applied_categories
            : applied_categories // ignore: cast_nullable_to_non_nullable
                  as List<ApplyCategory>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobItemImpl implements _JobItem {
  const _$JobItemImpl({
    this.id = '',
    this.job_title = '',
    this.job_id = '',
    this.employer_id = '',
    this.employer_name = '',
    this.user_name = '',
    this.title = '',
    this.name = '',
    this.mobile_no = '',
    this.address = '',
    this.skill = '',
    this.job_request_date = '',
    this.apply_date = '',
    this.email = '',
    this.profile_image = '',
    this.aadhar_image = '',
    this.company_name = '',
    this.description = '',
    final List<EmployeeData> empdata = const [],
    this.available_status = '',
    this.selected_status = '',
    this.designation = '',
    this.select_status = '',
    this.location = '',
    this.salary = '',
    this.salary_type = '',
    this.created_at = '',
    final List<JobType> job_types = const [],
    final List<Category> categories = const [],
    final List<SubCategory> sub_categories = const [],
    final List<ApplyCategory> applied_categories = const [],
  }) : _empdata = empdata,
       _job_types = job_types,
       _categories = categories,
       _sub_categories = sub_categories,
       _applied_categories = applied_categories;

  factory _$JobItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobItemImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String job_title;
  @override
  @JsonKey()
  final String job_id;
  @override
  @JsonKey()
  final String employer_id;
  @override
  @JsonKey()
  final String employer_name;
  @override
  @JsonKey()
  final String user_name;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String skill;
  @override
  @JsonKey()
  final String job_request_date;
  @override
  @JsonKey()
  final String apply_date;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String profile_image;
  @override
  @JsonKey()
  final String aadhar_image;
  @override
  @JsonKey()
  final String company_name;
  @override
  @JsonKey()
  final String description;
  final List<EmployeeData> _empdata;
  @override
  @JsonKey()
  List<EmployeeData> get empdata {
    if (_empdata is EqualUnmodifiableListView) return _empdata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_empdata);
  }

  @override
  @JsonKey()
  final String available_status;
  @override
  @JsonKey()
  final String selected_status;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String select_status;
  // var in Kotlin — mutable UI state
  @override
  @JsonKey()
  final String location;
  @override
  @JsonKey()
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

  final List<ApplyCategory> _applied_categories;
  @override
  @JsonKey()
  List<ApplyCategory> get applied_categories {
    if (_applied_categories is EqualUnmodifiableListView)
      return _applied_categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applied_categories);
  }

  @override
  String toString() {
    return 'JobItem(id: $id, job_title: $job_title, job_id: $job_id, employer_id: $employer_id, employer_name: $employer_name, user_name: $user_name, title: $title, name: $name, mobile_no: $mobile_no, address: $address, skill: $skill, job_request_date: $job_request_date, apply_date: $apply_date, email: $email, profile_image: $profile_image, aadhar_image: $aadhar_image, company_name: $company_name, description: $description, empdata: $empdata, available_status: $available_status, selected_status: $selected_status, designation: $designation, select_status: $select_status, location: $location, salary: $salary, salary_type: $salary_type, created_at: $created_at, job_types: $job_types, categories: $categories, sub_categories: $sub_categories, applied_categories: $applied_categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.job_title, job_title) ||
                other.job_title == job_title) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.employer_id, employer_id) ||
                other.employer_id == employer_id) &&
            (identical(other.employer_name, employer_name) ||
                other.employer_name == employer_name) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.job_request_date, job_request_date) ||
                other.job_request_date == job_request_date) &&
            (identical(other.apply_date, apply_date) ||
                other.apply_date == apply_date) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.aadhar_image, aadhar_image) ||
                other.aadhar_image == aadhar_image) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._empdata, _empdata) &&
            (identical(other.available_status, available_status) ||
                other.available_status == available_status) &&
            (identical(other.selected_status, selected_status) ||
                other.selected_status == selected_status) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.select_status, select_status) ||
                other.select_status == select_status) &&
            (identical(other.location, location) ||
                other.location == location) &&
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
            const DeepCollectionEquality().equals(
              other._applied_categories,
              _applied_categories,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    job_title,
    job_id,
    employer_id,
    employer_name,
    user_name,
    title,
    name,
    mobile_no,
    address,
    skill,
    job_request_date,
    apply_date,
    email,
    profile_image,
    aadhar_image,
    company_name,
    description,
    const DeepCollectionEquality().hash(_empdata),
    available_status,
    selected_status,
    designation,
    select_status,
    location,
    salary,
    salary_type,
    created_at,
    const DeepCollectionEquality().hash(_job_types),
    const DeepCollectionEquality().hash(_categories),
    const DeepCollectionEquality().hash(_sub_categories),
    const DeepCollectionEquality().hash(_applied_categories),
  ]);

  /// Create a copy of JobItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobItemImplCopyWith<_$JobItemImpl> get copyWith =>
      __$$JobItemImplCopyWithImpl<_$JobItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobItemImplToJson(this);
  }
}

abstract class _JobItem implements JobItem {
  const factory _JobItem({
    final String id,
    final String job_title,
    final String job_id,
    final String employer_id,
    final String employer_name,
    final String user_name,
    final String title,
    final String name,
    final String mobile_no,
    final String address,
    final String skill,
    final String job_request_date,
    final String apply_date,
    final String email,
    final String profile_image,
    final String aadhar_image,
    final String company_name,
    final String description,
    final List<EmployeeData> empdata,
    final String available_status,
    final String selected_status,
    final String designation,
    final String select_status,
    final String location,
    final String salary,
    final String salary_type,
    final String created_at,
    final List<JobType> job_types,
    final List<Category> categories,
    final List<SubCategory> sub_categories,
    final List<ApplyCategory> applied_categories,
  }) = _$JobItemImpl;

  factory _JobItem.fromJson(Map<String, dynamic> json) = _$JobItemImpl.fromJson;

  @override
  String get id;
  @override
  String get job_title;
  @override
  String get job_id;
  @override
  String get employer_id;
  @override
  String get employer_name;
  @override
  String get user_name;
  @override
  String get title;
  @override
  String get name;
  @override
  String get mobile_no;
  @override
  String get address;
  @override
  String get skill;
  @override
  String get job_request_date;
  @override
  String get apply_date;
  @override
  String get email;
  @override
  String get profile_image;
  @override
  String get aadhar_image;
  @override
  String get company_name;
  @override
  String get description;
  @override
  List<EmployeeData> get empdata;
  @override
  String get available_status;
  @override
  String get selected_status;
  @override
  String get designation;
  @override
  String get select_status; // var in Kotlin — mutable UI state
  @override
  String get location;
  @override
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
  List<ApplyCategory> get applied_categories;

  /// Create a copy of JobItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobItemImplCopyWith<_$JobItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmployeeData _$EmployeeDataFromJson(Map<String, dynamic> json) {
  return _EmployeeData.fromJson(json);
}

/// @nodoc
mixin _$EmployeeData {
  String? get job_request_id => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  String? get job_id => throw _privateConstructorUsedError;
  String? get job_request_status => throw _privateConstructorUsedError;
  String? get job_request_date => throw _privateConstructorUsedError;
  String? get status_date => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get apply_id => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get user_name => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String? get select_status => throw _privateConstructorUsedError;
  String? get employer_select_status => throw _privateConstructorUsedError;
  String? get apply_status => throw _privateConstructorUsedError;
  String? get apply_date => throw _privateConstructorUsedError;

  /// Serializes this EmployeeData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployeeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeeDataCopyWith<EmployeeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeDataCopyWith<$Res> {
  factory $EmployeeDataCopyWith(
    EmployeeData value,
    $Res Function(EmployeeData) then,
  ) = _$EmployeeDataCopyWithImpl<$Res, EmployeeData>;
  @useResult
  $Res call({
    String? job_request_id,
    String? id,
    String? job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    String user_id,
    String apply_id,
    String address,
    String profile_image,
    String designation,
    String user_name,
    String mobile_no,
    String? select_status,
    String? employer_select_status,
    String? apply_status,
    String? apply_date,
  });
}

/// @nodoc
class _$EmployeeDataCopyWithImpl<$Res, $Val extends EmployeeData>
    implements $EmployeeDataCopyWith<$Res> {
  _$EmployeeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? job_request_id = freezed,
    Object? id = freezed,
    Object? job_id = freezed,
    Object? job_request_status = freezed,
    Object? job_request_date = freezed,
    Object? status_date = freezed,
    Object? user_id = null,
    Object? apply_id = null,
    Object? address = null,
    Object? profile_image = null,
    Object? designation = null,
    Object? user_name = null,
    Object? mobile_no = null,
    Object? select_status = freezed,
    Object? employer_select_status = freezed,
    Object? apply_status = freezed,
    Object? apply_date = freezed,
  }) {
    return _then(
      _value.copyWith(
            job_request_id: freezed == job_request_id
                ? _value.job_request_id
                : job_request_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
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
            apply_id: null == apply_id
                ? _value.apply_id
                : apply_id // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile_no: null == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String,
            select_status: freezed == select_status
                ? _value.select_status
                : select_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            employer_select_status: freezed == employer_select_status
                ? _value.employer_select_status
                : employer_select_status // ignore: cast_nullable_to_non_nullable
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
abstract class _$$EmployeeDataImplCopyWith<$Res>
    implements $EmployeeDataCopyWith<$Res> {
  factory _$$EmployeeDataImplCopyWith(
    _$EmployeeDataImpl value,
    $Res Function(_$EmployeeDataImpl) then,
  ) = __$$EmployeeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? job_request_id,
    String? id,
    String? job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    String user_id,
    String apply_id,
    String address,
    String profile_image,
    String designation,
    String user_name,
    String mobile_no,
    String? select_status,
    String? employer_select_status,
    String? apply_status,
    String? apply_date,
  });
}

/// @nodoc
class __$$EmployeeDataImplCopyWithImpl<$Res>
    extends _$EmployeeDataCopyWithImpl<$Res, _$EmployeeDataImpl>
    implements _$$EmployeeDataImplCopyWith<$Res> {
  __$$EmployeeDataImplCopyWithImpl(
    _$EmployeeDataImpl _value,
    $Res Function(_$EmployeeDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? job_request_id = freezed,
    Object? id = freezed,
    Object? job_id = freezed,
    Object? job_request_status = freezed,
    Object? job_request_date = freezed,
    Object? status_date = freezed,
    Object? user_id = null,
    Object? apply_id = null,
    Object? address = null,
    Object? profile_image = null,
    Object? designation = null,
    Object? user_name = null,
    Object? mobile_no = null,
    Object? select_status = freezed,
    Object? employer_select_status = freezed,
    Object? apply_status = freezed,
    Object? apply_date = freezed,
  }) {
    return _then(
      _$EmployeeDataImpl(
        job_request_id: freezed == job_request_id
            ? _value.job_request_id
            : job_request_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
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
        apply_id: null == apply_id
            ? _value.apply_id
            : apply_id // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile_no: null == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String,
        select_status: freezed == select_status
            ? _value.select_status
            : select_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        employer_select_status: freezed == employer_select_status
            ? _value.employer_select_status
            : employer_select_status // ignore: cast_nullable_to_non_nullable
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
class _$EmployeeDataImpl implements _EmployeeData {
  const _$EmployeeDataImpl({
    this.job_request_id,
    this.id,
    this.job_id,
    this.job_request_status,
    this.job_request_date,
    this.status_date,
    this.user_id = '',
    this.apply_id = '',
    this.address = '',
    this.profile_image = '',
    this.designation = '',
    this.user_name = '',
    this.mobile_no = '',
    this.select_status,
    this.employer_select_status,
    this.apply_status,
    this.apply_date,
  });

  factory _$EmployeeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeDataImplFromJson(json);

  @override
  final String? job_request_id;
  @override
  final String? id;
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
  final String apply_id;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String profile_image;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String user_name;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  final String? select_status;
  @override
  final String? employer_select_status;
  @override
  final String? apply_status;
  @override
  final String? apply_date;

  @override
  String toString() {
    return 'EmployeeData(job_request_id: $job_request_id, id: $id, job_id: $job_id, job_request_status: $job_request_status, job_request_date: $job_request_date, status_date: $status_date, user_id: $user_id, apply_id: $apply_id, address: $address, profile_image: $profile_image, designation: $designation, user_name: $user_name, mobile_no: $mobile_no, select_status: $select_status, employer_select_status: $employer_select_status, apply_status: $apply_status, apply_date: $apply_date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeDataImpl &&
            (identical(other.job_request_id, job_request_id) ||
                other.job_request_id == job_request_id) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.job_request_status, job_request_status) ||
                other.job_request_status == job_request_status) &&
            (identical(other.job_request_date, job_request_date) ||
                other.job_request_date == job_request_date) &&
            (identical(other.status_date, status_date) ||
                other.status_date == status_date) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.apply_id, apply_id) ||
                other.apply_id == apply_id) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.select_status, select_status) ||
                other.select_status == select_status) &&
            (identical(other.employer_select_status, employer_select_status) ||
                other.employer_select_status == employer_select_status) &&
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
    id,
    job_id,
    job_request_status,
    job_request_date,
    status_date,
    user_id,
    apply_id,
    address,
    profile_image,
    designation,
    user_name,
    mobile_no,
    select_status,
    employer_select_status,
    apply_status,
    apply_date,
  );

  /// Create a copy of EmployeeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeDataImplCopyWith<_$EmployeeDataImpl> get copyWith =>
      __$$EmployeeDataImplCopyWithImpl<_$EmployeeDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeDataImplToJson(this);
  }
}

abstract class _EmployeeData implements EmployeeData {
  const factory _EmployeeData({
    final String? job_request_id,
    final String? id,
    final String? job_id,
    final String? job_request_status,
    final String? job_request_date,
    final String? status_date,
    final String user_id,
    final String apply_id,
    final String address,
    final String profile_image,
    final String designation,
    final String user_name,
    final String mobile_no,
    final String? select_status,
    final String? employer_select_status,
    final String? apply_status,
    final String? apply_date,
  }) = _$EmployeeDataImpl;

  factory _EmployeeData.fromJson(Map<String, dynamic> json) =
      _$EmployeeDataImpl.fromJson;

  @override
  String? get job_request_id;
  @override
  String? get id;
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
  String get apply_id;
  @override
  String get address;
  @override
  String get profile_image;
  @override
  String get designation;
  @override
  String get user_name;
  @override
  String get mobile_no;
  @override
  String? get select_status;
  @override
  String? get employer_select_status;
  @override
  String? get apply_status;
  @override
  String? get apply_date;

  /// Create a copy of EmployeeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeeDataImplCopyWith<_$EmployeeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateStatusRequest _$UpdateStatusRequestFromJson(Map<String, dynamic> json) {
  return _UpdateStatusRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateStatusRequest {
  String get token => throw _privateConstructorUsedError;
  List<String> get employer_ids => throw _privateConstructorUsedError;
  String get employee_id => throw _privateConstructorUsedError;
  List<String> get job_ids => throw _privateConstructorUsedError;
  List<String> get action => throw _privateConstructorUsedError;

  /// Serializes this UpdateStatusRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateStatusRequestCopyWith<UpdateStatusRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateStatusRequestCopyWith<$Res> {
  factory $UpdateStatusRequestCopyWith(
    UpdateStatusRequest value,
    $Res Function(UpdateStatusRequest) then,
  ) = _$UpdateStatusRequestCopyWithImpl<$Res, UpdateStatusRequest>;
  @useResult
  $Res call({
    String token,
    List<String> employer_ids,
    String employee_id,
    List<String> job_ids,
    List<String> action,
  });
}

/// @nodoc
class _$UpdateStatusRequestCopyWithImpl<$Res, $Val extends UpdateStatusRequest>
    implements $UpdateStatusRequestCopyWith<$Res> {
  _$UpdateStatusRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? employer_ids = null,
    Object? employee_id = null,
    Object? job_ids = null,
    Object? action = null,
  }) {
    return _then(
      _value.copyWith(
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            employer_ids: null == employer_ids
                ? _value.employer_ids
                : employer_ids // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            employee_id: null == employee_id
                ? _value.employee_id
                : employee_id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_ids: null == job_ids
                ? _value.job_ids
                : job_ids // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UpdateStatusRequestImplCopyWith<$Res>
    implements $UpdateStatusRequestCopyWith<$Res> {
  factory _$$UpdateStatusRequestImplCopyWith(
    _$UpdateStatusRequestImpl value,
    $Res Function(_$UpdateStatusRequestImpl) then,
  ) = __$$UpdateStatusRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String token,
    List<String> employer_ids,
    String employee_id,
    List<String> job_ids,
    List<String> action,
  });
}

/// @nodoc
class __$$UpdateStatusRequestImplCopyWithImpl<$Res>
    extends _$UpdateStatusRequestCopyWithImpl<$Res, _$UpdateStatusRequestImpl>
    implements _$$UpdateStatusRequestImplCopyWith<$Res> {
  __$$UpdateStatusRequestImplCopyWithImpl(
    _$UpdateStatusRequestImpl _value,
    $Res Function(_$UpdateStatusRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? employer_ids = null,
    Object? employee_id = null,
    Object? job_ids = null,
    Object? action = null,
  }) {
    return _then(
      _$UpdateStatusRequestImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        employer_ids: null == employer_ids
            ? _value._employer_ids
            : employer_ids // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        employee_id: null == employee_id
            ? _value.employee_id
            : employee_id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_ids: null == job_ids
            ? _value._job_ids
            : job_ids // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        action: null == action
            ? _value._action
            : action // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateStatusRequestImpl implements _UpdateStatusRequest {
  const _$UpdateStatusRequestImpl({
    this.token = '',
    final List<String> employer_ids = const [],
    this.employee_id = '',
    final List<String> job_ids = const [],
    final List<String> action = const [],
  }) : _employer_ids = employer_ids,
       _job_ids = job_ids,
       _action = action;

  factory _$UpdateStatusRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateStatusRequestImplFromJson(json);

  @override
  @JsonKey()
  final String token;
  final List<String> _employer_ids;
  @override
  @JsonKey()
  List<String> get employer_ids {
    if (_employer_ids is EqualUnmodifiableListView) return _employer_ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_employer_ids);
  }

  @override
  @JsonKey()
  final String employee_id;
  final List<String> _job_ids;
  @override
  @JsonKey()
  List<String> get job_ids {
    if (_job_ids is EqualUnmodifiableListView) return _job_ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_job_ids);
  }

  final List<String> _action;
  @override
  @JsonKey()
  List<String> get action {
    if (_action is EqualUnmodifiableListView) return _action;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_action);
  }

  @override
  String toString() {
    return 'UpdateStatusRequest(token: $token, employer_ids: $employer_ids, employee_id: $employee_id, job_ids: $job_ids, action: $action)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateStatusRequestImpl &&
            (identical(other.token, token) || other.token == token) &&
            const DeepCollectionEquality().equals(
              other._employer_ids,
              _employer_ids,
            ) &&
            (identical(other.employee_id, employee_id) ||
                other.employee_id == employee_id) &&
            const DeepCollectionEquality().equals(other._job_ids, _job_ids) &&
            const DeepCollectionEquality().equals(other._action, _action));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    token,
    const DeepCollectionEquality().hash(_employer_ids),
    employee_id,
    const DeepCollectionEquality().hash(_job_ids),
    const DeepCollectionEquality().hash(_action),
  );

  /// Create a copy of UpdateStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateStatusRequestImplCopyWith<_$UpdateStatusRequestImpl> get copyWith =>
      __$$UpdateStatusRequestImplCopyWithImpl<_$UpdateStatusRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateStatusRequestImplToJson(this);
  }
}

abstract class _UpdateStatusRequest implements UpdateStatusRequest {
  const factory _UpdateStatusRequest({
    final String token,
    final List<String> employer_ids,
    final String employee_id,
    final List<String> job_ids,
    final List<String> action,
  }) = _$UpdateStatusRequestImpl;

  factory _UpdateStatusRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateStatusRequestImpl.fromJson;

  @override
  String get token;
  @override
  List<String> get employer_ids;
  @override
  String get employee_id;
  @override
  List<String> get job_ids;
  @override
  List<String> get action;

  /// Create a copy of UpdateStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateStatusRequestImplCopyWith<_$UpdateStatusRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateStatusResponse _$UpdateStatusResponseFromJson(Map<String, dynamic> json) {
  return _UpdateStatusResponse.fromJson(json);
}

/// @nodoc
mixin _$UpdateStatusResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this UpdateStatusResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateStatusResponseCopyWith<UpdateStatusResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateStatusResponseCopyWith<$Res> {
  factory $UpdateStatusResponseCopyWith(
    UpdateStatusResponse value,
    $Res Function(UpdateStatusResponse) then,
  ) = _$UpdateStatusResponseCopyWithImpl<$Res, UpdateStatusResponse>;
  @useResult
  $Res call({int code, String status, String message});
}

/// @nodoc
class _$UpdateStatusResponseCopyWithImpl<
  $Res,
  $Val extends UpdateStatusResponse
>
    implements $UpdateStatusResponseCopyWith<$Res> {
  _$UpdateStatusResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateStatusResponse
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
abstract class _$$UpdateStatusResponseImplCopyWith<$Res>
    implements $UpdateStatusResponseCopyWith<$Res> {
  factory _$$UpdateStatusResponseImplCopyWith(
    _$UpdateStatusResponseImpl value,
    $Res Function(_$UpdateStatusResponseImpl) then,
  ) = __$$UpdateStatusResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, String message});
}

/// @nodoc
class __$$UpdateStatusResponseImplCopyWithImpl<$Res>
    extends _$UpdateStatusResponseCopyWithImpl<$Res, _$UpdateStatusResponseImpl>
    implements _$$UpdateStatusResponseImplCopyWith<$Res> {
  __$$UpdateStatusResponseImplCopyWithImpl(
    _$UpdateStatusResponseImpl _value,
    $Res Function(_$UpdateStatusResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _$UpdateStatusResponseImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateStatusResponseImpl implements _UpdateStatusResponse {
  const _$UpdateStatusResponseImpl({
    this.code = 0,
    this.status = '',
    this.message = '',
  });

  factory _$UpdateStatusResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateStatusResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'UpdateStatusResponse(code: $code, status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateStatusResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, status, message);

  /// Create a copy of UpdateStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateStatusResponseImplCopyWith<_$UpdateStatusResponseImpl>
  get copyWith =>
      __$$UpdateStatusResponseImplCopyWithImpl<_$UpdateStatusResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateStatusResponseImplToJson(this);
  }
}

abstract class _UpdateStatusResponse implements UpdateStatusResponse {
  const factory _UpdateStatusResponse({
    final int code,
    final String status,
    final String message,
  }) = _$UpdateStatusResponseImpl;

  factory _UpdateStatusResponse.fromJson(Map<String, dynamic> json) =
      _$UpdateStatusResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;

  /// Create a copy of UpdateStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateStatusResponseImplCopyWith<_$UpdateStatusResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

JobType _$JobTypeFromJson(Map<String, dynamic> json) {
  return _JobType.fromJson(json);
}

/// @nodoc
mixin _$JobType {
  String get job_type_ids =>
      throw _privateConstructorUsedError; // String — not Int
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
  $Res call({String job_type_ids, String job_type_names});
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
  $Res call({String job_type_ids, String job_type_names});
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
  const _$JobTypeImpl({this.job_type_ids = '', this.job_type_names = ''});

  factory _$JobTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobTypeImplFromJson(json);

  @override
  @JsonKey()
  final String job_type_ids;
  // String — not Int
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
    final String job_type_ids,
    final String job_type_names,
  }) = _$JobTypeImpl;

  factory _JobType.fromJson(Map<String, dynamic> json) = _$JobTypeImpl.fromJson;

  @override
  String get job_type_ids; // String — not Int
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
  String get category_ids =>
      throw _privateConstructorUsedError; // String — not Int
  String get category_names => throw _privateConstructorUsedError;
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
  $Res call({String category_ids, String category_names, String name});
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
  $Res call({String category_ids, String category_names, String name});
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
    this.category_ids = '',
    this.category_names = '',
    this.name = '',
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  @JsonKey()
  final String category_ids;
  // String — not Int
  @override
  @JsonKey()
  final String category_names;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'Category(category_ids: $category_ids, category_names: $category_names, name: $name)';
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
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category_ids, category_names, name);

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
    final String category_ids,
    final String category_names,
    final String name,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  String get category_ids; // String — not Int
  @override
  String get category_names;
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
  String get sub_category_ids =>
      throw _privateConstructorUsedError; // String — not Int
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
  $Res call({String sub_category_ids, String sub_category_names, String name});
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
  $Res call({String sub_category_ids, String sub_category_names, String name});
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
    this.sub_category_ids = '',
    this.sub_category_names = '',
    this.name = '',
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  @override
  @JsonKey()
  final String sub_category_ids;
  // String — not Int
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
    final String sub_category_ids,
    final String sub_category_names,
    final String name,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  @override
  String get sub_category_ids; // String — not Int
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

ApplyCategory _$ApplyCategoryFromJson(Map<String, dynamic> json) {
  return _ApplyCategory.fromJson(json);
}

/// @nodoc
mixin _$ApplyCategory {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this ApplyCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplyCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplyCategoryCopyWith<ApplyCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplyCategoryCopyWith<$Res> {
  factory $ApplyCategoryCopyWith(
    ApplyCategory value,
    $Res Function(ApplyCategory) then,
  ) = _$ApplyCategoryCopyWithImpl<$Res, ApplyCategory>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$ApplyCategoryCopyWithImpl<$Res, $Val extends ApplyCategory>
    implements $ApplyCategoryCopyWith<$Res> {
  _$ApplyCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplyCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ApplyCategoryImplCopyWith<$Res>
    implements $ApplyCategoryCopyWith<$Res> {
  factory _$$ApplyCategoryImplCopyWith(
    _$ApplyCategoryImpl value,
    $Res Function(_$ApplyCategoryImpl) then,
  ) = __$$ApplyCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$ApplyCategoryImplCopyWithImpl<$Res>
    extends _$ApplyCategoryCopyWithImpl<$Res, _$ApplyCategoryImpl>
    implements _$$ApplyCategoryImplCopyWith<$Res> {
  __$$ApplyCategoryImplCopyWithImpl(
    _$ApplyCategoryImpl _value,
    $Res Function(_$ApplyCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplyCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$ApplyCategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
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
class _$ApplyCategoryImpl implements _ApplyCategory {
  const _$ApplyCategoryImpl({this.id = '', this.name = ''});

  factory _$ApplyCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyCategoryImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'ApplyCategory(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of ApplyCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyCategoryImplCopyWith<_$ApplyCategoryImpl> get copyWith =>
      __$$ApplyCategoryImplCopyWithImpl<_$ApplyCategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplyCategoryImplToJson(this);
  }
}

abstract class _ApplyCategory implements ApplyCategory {
  const factory _ApplyCategory({final String id, final String name}) =
      _$ApplyCategoryImpl;

  factory _ApplyCategory.fromJson(Map<String, dynamic> json) =
      _$ApplyCategoryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of ApplyCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplyCategoryImplCopyWith<_$ApplyCategoryImpl> get copyWith =>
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

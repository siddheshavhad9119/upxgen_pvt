// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'got_job_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GotJobResponse _$GotJobResponseFromJson(Map<String, dynamic> json) {
  return _GotJobResponse.fromJson(json);
}

/// @nodoc
mixin _$GotJobResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<Job> get data => throw _privateConstructorUsedError;

  /// Serializes this GotJobResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GotJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GotJobResponseCopyWith<GotJobResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GotJobResponseCopyWith<$Res> {
  factory $GotJobResponseCopyWith(
    GotJobResponse value,
    $Res Function(GotJobResponse) then,
  ) = _$GotJobResponseCopyWithImpl<$Res, GotJobResponse>;
  @useResult
  $Res call({int code, String status, String message, List<Job> data});
}

/// @nodoc
class _$GotJobResponseCopyWithImpl<$Res, $Val extends GotJobResponse>
    implements $GotJobResponseCopyWith<$Res> {
  _$GotJobResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GotJobResponse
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
                      as List<Job>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GotJobResponseImplCopyWith<$Res>
    implements $GotJobResponseCopyWith<$Res> {
  factory _$$GotJobResponseImplCopyWith(
    _$GotJobResponseImpl value,
    $Res Function(_$GotJobResponseImpl) then,
  ) = __$$GotJobResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, String message, List<Job> data});
}

/// @nodoc
class __$$GotJobResponseImplCopyWithImpl<$Res>
    extends _$GotJobResponseCopyWithImpl<$Res, _$GotJobResponseImpl>
    implements _$$GotJobResponseImplCopyWith<$Res> {
  __$$GotJobResponseImplCopyWithImpl(
    _$GotJobResponseImpl _value,
    $Res Function(_$GotJobResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GotJobResponse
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
      _$GotJobResponseImpl(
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
                  as List<Job>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GotJobResponseImpl implements _GotJobResponse {
  const _$GotJobResponseImpl({
    this.code = 0,
    this.status = '',
    this.message = '',
    final List<Job> data = const [],
  }) : _data = data;

  factory _$GotJobResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GotJobResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  final List<Job> _data;
  @override
  @JsonKey()
  List<Job> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'GotJobResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GotJobResponseImpl &&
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

  /// Create a copy of GotJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GotJobResponseImplCopyWith<_$GotJobResponseImpl> get copyWith =>
      __$$GotJobResponseImplCopyWithImpl<_$GotJobResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GotJobResponseImplToJson(this);
  }
}

abstract class _GotJobResponse implements GotJobResponse {
  const factory _GotJobResponse({
    final int code,
    final String status,
    final String message,
    final List<Job> data,
  }) = _$GotJobResponseImpl;

  factory _GotJobResponse.fromJson(Map<String, dynamic> json) =
      _$GotJobResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<Job> get data;

  /// Create a copy of GotJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GotJobResponseImplCopyWith<_$GotJobResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Job _$JobFromJson(Map<String, dynamic> json) {
  return _Job.fromJson(json);
}

/// @nodoc
mixin _$Job {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get created_date => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get employee_name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get job_title => throw _privateConstructorUsedError;
  String get aadhar_no => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;
  String? get image =>
      throw _privateConstructorUsedError; // nullable — matches Kotlin String?
  bool? get save_status =>
      throw _privateConstructorUsedError; // var Boolean? in Kotlin — nullable + mutable UI state
  String get salary_range => throw _privateConstructorUsedError;
  String get salary => throw _privateConstructorUsedError;
  String get salary_amount => throw _privateConstructorUsedError;
  String get salary_type => throw _privateConstructorUsedError;
  bool get recently_added => throw _privateConstructorUsedError;
  List<JobType> get job_types => throw _privateConstructorUsedError;
  List<Category> get categories => throw _privateConstructorUsedError;
  List<SubCategory> get sub_categories => throw _privateConstructorUsedError;

  /// Serializes this Job to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Job
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobCopyWith<Job> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobCopyWith<$Res> {
  factory $JobCopyWith(Job value, $Res Function(Job) then) =
      _$JobCopyWithImpl<$Res, Job>;
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    String location,
    String created_date,
    String profile_image,
    String employee_name,
    String address,
    String designation,
    String job_title,
    String aadhar_no,
    String company_name,
    String? image,
    bool? save_status,
    String salary_range,
    String salary,
    String salary_amount,
    String salary_type,
    bool recently_added,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
  });
}

/// @nodoc
class _$JobCopyWithImpl<$Res, $Val extends Job> implements $JobCopyWith<$Res> {
  _$JobCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Job
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? created_date = null,
    Object? profile_image = null,
    Object? employee_name = null,
    Object? address = null,
    Object? designation = null,
    Object? job_title = null,
    Object? aadhar_no = null,
    Object? company_name = null,
    Object? image = freezed,
    Object? save_status = freezed,
    Object? salary_range = null,
    Object? salary = null,
    Object? salary_amount = null,
    Object? salary_type = null,
    Object? recently_added = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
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
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String,
            created_date: null == created_date
                ? _value.created_date
                : created_date // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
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
            job_title: null == job_title
                ? _value.job_title
                : job_title // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_no: null == aadhar_no
                ? _value.aadhar_no
                : aadhar_no // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            save_status: freezed == save_status
                ? _value.save_status
                : save_status // ignore: cast_nullable_to_non_nullable
                      as bool?,
            salary_range: null == salary_range
                ? _value.salary_range
                : salary_range // ignore: cast_nullable_to_non_nullable
                      as String,
            salary: null == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_amount: null == salary_amount
                ? _value.salary_amount
                : salary_amount // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type: null == salary_type
                ? _value.salary_type
                : salary_type // ignore: cast_nullable_to_non_nullable
                      as String,
            recently_added: null == recently_added
                ? _value.recently_added
                : recently_added // ignore: cast_nullable_to_non_nullable
                      as bool,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobImplCopyWith<$Res> implements $JobCopyWith<$Res> {
  factory _$$JobImplCopyWith(_$JobImpl value, $Res Function(_$JobImpl) then) =
      __$$JobImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    String location,
    String created_date,
    String profile_image,
    String employee_name,
    String address,
    String designation,
    String job_title,
    String aadhar_no,
    String company_name,
    String? image,
    bool? save_status,
    String salary_range,
    String salary,
    String salary_amount,
    String salary_type,
    bool recently_added,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
  });
}

/// @nodoc
class __$$JobImplCopyWithImpl<$Res> extends _$JobCopyWithImpl<$Res, _$JobImpl>
    implements _$$JobImplCopyWith<$Res> {
  __$$JobImplCopyWithImpl(_$JobImpl _value, $Res Function(_$JobImpl) _then)
    : super(_value, _then);

  /// Create a copy of Job
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? created_date = null,
    Object? profile_image = null,
    Object? employee_name = null,
    Object? address = null,
    Object? designation = null,
    Object? job_title = null,
    Object? aadhar_no = null,
    Object? company_name = null,
    Object? image = freezed,
    Object? save_status = freezed,
    Object? salary_range = null,
    Object? salary = null,
    Object? salary_amount = null,
    Object? salary_type = null,
    Object? recently_added = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
  }) {
    return _then(
      _$JobImpl(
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
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String,
        created_date: null == created_date
            ? _value.created_date
            : created_date // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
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
        job_title: null == job_title
            ? _value.job_title
            : job_title // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_no: null == aadhar_no
            ? _value.aadhar_no
            : aadhar_no // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        save_status: freezed == save_status
            ? _value.save_status
            : save_status // ignore: cast_nullable_to_non_nullable
                  as bool?,
        salary_range: null == salary_range
            ? _value.salary_range
            : salary_range // ignore: cast_nullable_to_non_nullable
                  as String,
        salary: null == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_amount: null == salary_amount
            ? _value.salary_amount
            : salary_amount // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type: null == salary_type
            ? _value.salary_type
            : salary_type // ignore: cast_nullable_to_non_nullable
                  as String,
        recently_added: null == recently_added
            ? _value.recently_added
            : recently_added // ignore: cast_nullable_to_non_nullable
                  as bool,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobImpl implements _Job {
  const _$JobImpl({
    this.id = '',
    this.title = '',
    this.description = '',
    this.location = '',
    this.created_date = '',
    this.profile_image = '',
    this.employee_name = '',
    this.address = '',
    this.designation = '',
    this.job_title = '',
    this.aadhar_no = '',
    this.company_name = '',
    this.image,
    this.save_status,
    this.salary_range = '',
    this.salary = '',
    this.salary_amount = '',
    this.salary_type = '',
    this.recently_added = false,
    final List<JobType> job_types = const [],
    final List<Category> categories = const [],
    final List<SubCategory> sub_categories = const [],
  }) : _job_types = job_types,
       _categories = categories,
       _sub_categories = sub_categories;

  factory _$JobImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobImplFromJson(json);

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
  final String location;
  @override
  @JsonKey()
  final String created_date;
  @override
  @JsonKey()
  final String profile_image;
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
  final String job_title;
  @override
  @JsonKey()
  final String aadhar_no;
  @override
  @JsonKey()
  final String company_name;
  @override
  final String? image;
  // nullable — matches Kotlin String?
  @override
  final bool? save_status;
  // var Boolean? in Kotlin — nullable + mutable UI state
  @override
  @JsonKey()
  final String salary_range;
  @override
  @JsonKey()
  final String salary;
  @override
  @JsonKey()
  final String salary_amount;
  @override
  @JsonKey()
  final String salary_type;
  @override
  @JsonKey()
  final bool recently_added;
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
  String toString() {
    return 'Job(id: $id, title: $title, description: $description, location: $location, created_date: $created_date, profile_image: $profile_image, employee_name: $employee_name, address: $address, designation: $designation, job_title: $job_title, aadhar_no: $aadhar_no, company_name: $company_name, image: $image, save_status: $save_status, salary_range: $salary_range, salary: $salary, salary_amount: $salary_amount, salary_type: $salary_type, recently_added: $recently_added, job_types: $job_types, categories: $categories, sub_categories: $sub_categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.created_date, created_date) ||
                other.created_date == created_date) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.employee_name, employee_name) ||
                other.employee_name == employee_name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.job_title, job_title) ||
                other.job_title == job_title) &&
            (identical(other.aadhar_no, aadhar_no) ||
                other.aadhar_no == aadhar_no) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.save_status, save_status) ||
                other.save_status == save_status) &&
            (identical(other.salary_range, salary_range) ||
                other.salary_range == salary_range) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.salary_amount, salary_amount) ||
                other.salary_amount == salary_amount) &&
            (identical(other.salary_type, salary_type) ||
                other.salary_type == salary_type) &&
            (identical(other.recently_added, recently_added) ||
                other.recently_added == recently_added) &&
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
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    title,
    description,
    location,
    created_date,
    profile_image,
    employee_name,
    address,
    designation,
    job_title,
    aadhar_no,
    company_name,
    image,
    save_status,
    salary_range,
    salary,
    salary_amount,
    salary_type,
    recently_added,
    const DeepCollectionEquality().hash(_job_types),
    const DeepCollectionEquality().hash(_categories),
    const DeepCollectionEquality().hash(_sub_categories),
  ]);

  /// Create a copy of Job
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobImplCopyWith<_$JobImpl> get copyWith =>
      __$$JobImplCopyWithImpl<_$JobImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobImplToJson(this);
  }
}

abstract class _Job implements Job {
  const factory _Job({
    final String id,
    final String title,
    final String description,
    final String location,
    final String created_date,
    final String profile_image,
    final String employee_name,
    final String address,
    final String designation,
    final String job_title,
    final String aadhar_no,
    final String company_name,
    final String? image,
    final bool? save_status,
    final String salary_range,
    final String salary,
    final String salary_amount,
    final String salary_type,
    final bool recently_added,
    final List<JobType> job_types,
    final List<Category> categories,
    final List<SubCategory> sub_categories,
  }) = _$JobImpl;

  factory _Job.fromJson(Map<String, dynamic> json) = _$JobImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get location;
  @override
  String get created_date;
  @override
  String get profile_image;
  @override
  String get employee_name;
  @override
  String get address;
  @override
  String get designation;
  @override
  String get job_title;
  @override
  String get aadhar_no;
  @override
  String get company_name;
  @override
  String? get image; // nullable — matches Kotlin String?
  @override
  bool? get save_status; // var Boolean? in Kotlin — nullable + mutable UI state
  @override
  String get salary_range;
  @override
  String get salary;
  @override
  String get salary_amount;
  @override
  String get salary_type;
  @override
  bool get recently_added;
  @override
  List<JobType> get job_types;
  @override
  List<Category> get categories;
  @override
  List<SubCategory> get sub_categories;

  /// Create a copy of Job
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobImplCopyWith<_$JobImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobType _$JobTypeFromJson(Map<String, dynamic> json) {
  return _JobType.fromJson(json);
}

/// @nodoc
mixin _$JobType {
  int get job_type_ids => throw _privateConstructorUsedError;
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
  $Res call({int job_type_ids, String job_type_names});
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
                      as int,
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
  $Res call({int job_type_ids, String job_type_names});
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
                  as int,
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
  const _$JobTypeImpl({this.job_type_ids = 0, this.job_type_names = ''});

  factory _$JobTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobTypeImplFromJson(json);

  @override
  @JsonKey()
  final int job_type_ids;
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
    final int job_type_ids,
    final String job_type_names,
  }) = _$JobTypeImpl;

  factory _JobType.fromJson(Map<String, dynamic> json) = _$JobTypeImpl.fromJson;

  @override
  int get job_type_ids;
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
  int get category_ids => throw _privateConstructorUsedError;
  String get category_names => throw _privateConstructorUsedError;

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
  $Res call({int category_ids, String category_names});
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
  $Res call({Object? category_ids = null, Object? category_names = null}) {
    return _then(
      _value.copyWith(
            category_ids: null == category_ids
                ? _value.category_ids
                : category_ids // ignore: cast_nullable_to_non_nullable
                      as int,
            category_names: null == category_names
                ? _value.category_names
                : category_names // ignore: cast_nullable_to_non_nullable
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
  $Res call({int category_ids, String category_names});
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
  $Res call({Object? category_ids = null, Object? category_names = null}) {
    return _then(
      _$CategoryImpl(
        category_ids: null == category_ids
            ? _value.category_ids
            : category_ids // ignore: cast_nullable_to_non_nullable
                  as int,
        category_names: null == category_names
            ? _value.category_names
            : category_names // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryImpl implements _Category {
  const _$CategoryImpl({this.category_ids = 0, this.category_names = ''});

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  @JsonKey()
  final int category_ids;
  @override
  @JsonKey()
  final String category_names;

  @override
  String toString() {
    return 'Category(category_ids: $category_ids, category_names: $category_names)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.category_ids, category_ids) ||
                other.category_ids == category_ids) &&
            (identical(other.category_names, category_names) ||
                other.category_names == category_names));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, category_ids, category_names);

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
    final int category_ids,
    final String category_names,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  int get category_ids;
  @override
  String get category_names;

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
  int get sub_category_ids => throw _privateConstructorUsedError;
  String get sub_category_names => throw _privateConstructorUsedError;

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
  $Res call({int sub_category_ids, String sub_category_names});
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
  }) {
    return _then(
      _value.copyWith(
            sub_category_ids: null == sub_category_ids
                ? _value.sub_category_ids
                : sub_category_ids // ignore: cast_nullable_to_non_nullable
                      as int,
            sub_category_names: null == sub_category_names
                ? _value.sub_category_names
                : sub_category_names // ignore: cast_nullable_to_non_nullable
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
  $Res call({int sub_category_ids, String sub_category_names});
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
  }) {
    return _then(
      _$SubCategoryImpl(
        sub_category_ids: null == sub_category_ids
            ? _value.sub_category_ids
            : sub_category_ids // ignore: cast_nullable_to_non_nullable
                  as int,
        sub_category_names: null == sub_category_names
            ? _value.sub_category_names
            : sub_category_names // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCategoryImpl implements _SubCategory {
  const _$SubCategoryImpl({
    this.sub_category_ids = 0,
    this.sub_category_names = '',
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  @override
  @JsonKey()
  final int sub_category_ids;
  @override
  @JsonKey()
  final String sub_category_names;

  @override
  String toString() {
    return 'SubCategory(sub_category_ids: $sub_category_ids, sub_category_names: $sub_category_names)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCategoryImpl &&
            (identical(other.sub_category_ids, sub_category_ids) ||
                other.sub_category_ids == sub_category_ids) &&
            (identical(other.sub_category_names, sub_category_names) ||
                other.sub_category_names == sub_category_names));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sub_category_ids, sub_category_names);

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
    final int sub_category_ids,
    final String sub_category_names,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  @override
  int get sub_category_ids;
  @override
  String get sub_category_names;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'worklist_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WorklistResponse _$WorklistResponseFromJson(Map<String, dynamic> json) {
  return _WorklistResponse.fromJson(json);
}

/// @nodoc
mixin _$WorklistResponse {
  String get code => throw _privateConstructorUsedError; // String — not Int
  String get status => throw _privateConstructorUsedError;
  List<WorklistData> get data => throw _privateConstructorUsedError;
  List<Category> get categories => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this WorklistResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorklistResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorklistResponseCopyWith<WorklistResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorklistResponseCopyWith<$Res> {
  factory $WorklistResponseCopyWith(
    WorklistResponse value,
    $Res Function(WorklistResponse) then,
  ) = _$WorklistResponseCopyWithImpl<$Res, WorklistResponse>;
  @useResult
  $Res call({
    String code,
    String status,
    List<WorklistData> data,
    List<Category> categories,
    String message,
  });
}

/// @nodoc
class _$WorklistResponseCopyWithImpl<$Res, $Val extends WorklistResponse>
    implements $WorklistResponseCopyWith<$Res> {
  _$WorklistResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorklistResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? data = null,
    Object? categories = null,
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
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<WorklistData>,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<Category>,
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
abstract class _$$WorklistResponseImplCopyWith<$Res>
    implements $WorklistResponseCopyWith<$Res> {
  factory _$$WorklistResponseImplCopyWith(
    _$WorklistResponseImpl value,
    $Res Function(_$WorklistResponseImpl) then,
  ) = __$$WorklistResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String code,
    String status,
    List<WorklistData> data,
    List<Category> categories,
    String message,
  });
}

/// @nodoc
class __$$WorklistResponseImplCopyWithImpl<$Res>
    extends _$WorklistResponseCopyWithImpl<$Res, _$WorklistResponseImpl>
    implements _$$WorklistResponseImplCopyWith<$Res> {
  __$$WorklistResponseImplCopyWithImpl(
    _$WorklistResponseImpl _value,
    $Res Function(_$WorklistResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorklistResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? data = null,
    Object? categories = null,
    Object? message = null,
  }) {
    return _then(
      _$WorklistResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<WorklistData>,
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<Category>,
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
class _$WorklistResponseImpl implements _WorklistResponse {
  const _$WorklistResponseImpl({
    this.code = '',
    this.status = '',
    final List<WorklistData> data = const [],
    final List<Category> categories = const [],
    this.message = '',
  }) : _data = data,
       _categories = categories;

  factory _$WorklistResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorklistResponseImplFromJson(json);

  @override
  @JsonKey()
  final String code;
  // String — not Int
  @override
  @JsonKey()
  final String status;
  final List<WorklistData> _data;
  @override
  @JsonKey()
  List<WorklistData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  final List<Category> _categories;
  @override
  @JsonKey()
  List<Category> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'WorklistResponse(code: $code, status: $status, data: $data, categories: $categories, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorklistResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality().equals(
              other._categories,
              _categories,
            ) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    const DeepCollectionEquality().hash(_data),
    const DeepCollectionEquality().hash(_categories),
    message,
  );

  /// Create a copy of WorklistResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorklistResponseImplCopyWith<_$WorklistResponseImpl> get copyWith =>
      __$$WorklistResponseImplCopyWithImpl<_$WorklistResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorklistResponseImplToJson(this);
  }
}

abstract class _WorklistResponse implements WorklistResponse {
  const factory _WorklistResponse({
    final String code,
    final String status,
    final List<WorklistData> data,
    final List<Category> categories,
    final String message,
  }) = _$WorklistResponseImpl;

  factory _WorklistResponse.fromJson(Map<String, dynamic> json) =
      _$WorklistResponseImpl.fromJson;

  @override
  String get code; // String — not Int
  @override
  String get status;
  @override
  List<WorklistData> get data;
  @override
  List<Category> get categories;
  @override
  String get message;

  /// Create a copy of WorklistResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorklistResponseImplCopyWith<_$WorklistResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorklistData _$WorklistDataFromJson(Map<String, dynamic> json) {
  return _WorklistData.fromJson(json);
}

/// @nodoc
mixin _$WorklistData {
  String get id => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get user_name => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get save_job_id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get employer_select_status => throw _privateConstructorUsedError;
  String get created_date => throw _privateConstructorUsedError;
  String get aadhar_no => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;
  String get education => throw _privateConstructorUsedError;
  String get experience => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get salary_range => throw _privateConstructorUsedError;
  String get salary_range_id =>
      throw _privateConstructorUsedError; // String — not Int
  String get salary => throw _privateConstructorUsedError;
  String get salary_amount => throw _privateConstructorUsedError;
  String get salary_type_id =>
      throw _privateConstructorUsedError; // String — not Int
  String get salary_type => throw _privateConstructorUsedError;
  String get key_responsibilities => throw _privateConstructorUsedError;
  String get qualification => throw _privateConstructorUsedError;
  String get company_description => throw _privateConstructorUsedError;
  String get main_category_name => throw _privateConstructorUsedError;
  String get apply_status => throw _privateConstructorUsedError;
  String? get save_status =>
      throw _privateConstructorUsedError; // var String? in Kotlin — nullable + mutable UI state
  String get job_request_status => throw _privateConstructorUsedError;
  String get job_request_date => throw _privateConstructorUsedError;
  String get jab_request_id =>
      throw _privateConstructorUsedError; // typo preserved from Kotlin
  String get job_expiry_date => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  String get state_id => throw _privateConstructorUsedError; // String — not Int
  String get district_id =>
      throw _privateConstructorUsedError; // String — not Int
  String get gender_id =>
      throw _privateConstructorUsedError; // String — not Int
  String get education_id =>
      throw _privateConstructorUsedError; // String — not Int
  String get main_category_id => throw _privateConstructorUsedError;
  String get state_name => throw _privateConstructorUsedError;
  String get district_name => throw _privateConstructorUsedError;
  String get save_date => throw _privateConstructorUsedError;
  String get apply_date => throw _privateConstructorUsedError;
  List<JobType> get job_types => throw _privateConstructorUsedError;
  List<Category> get categories => throw _privateConstructorUsedError;
  List<SubCategory> get sub_categories => throw _privateConstructorUsedError;

  /// Serializes this WorklistData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorklistData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorklistDataCopyWith<WorklistData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorklistDataCopyWith<$Res> {
  factory $WorklistDataCopyWith(
    WorklistData value,
    $Res Function(WorklistData) then,
  ) = _$WorklistDataCopyWithImpl<$Res, WorklistData>;
  @useResult
  $Res call({
    String id,
    String user_id,
    String user_name,
    String name,
    String profile_image,
    String save_job_id,
    String title,
    String description,
    String location,
    String employer_select_status,
    String created_date,
    String aadhar_no,
    String mobile_no,
    String company_name,
    String gender,
    String education,
    String experience,
    String image,
    String salary_range,
    String salary_range_id,
    String salary,
    String salary_amount,
    String salary_type_id,
    String salary_type,
    String key_responsibilities,
    String qualification,
    String company_description,
    String main_category_name,
    String apply_status,
    String? save_status,
    String job_request_status,
    String job_request_date,
    String jab_request_id,
    String job_expiry_date,
    String job_id,
    String state_id,
    String district_id,
    String gender_id,
    String education_id,
    String main_category_id,
    String state_name,
    String district_name,
    String save_date,
    String apply_date,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
  });
}

/// @nodoc
class _$WorklistDataCopyWithImpl<$Res, $Val extends WorklistData>
    implements $WorklistDataCopyWith<$Res> {
  _$WorklistDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorklistData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? user_name = null,
    Object? name = null,
    Object? profile_image = null,
    Object? save_job_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? employer_select_status = null,
    Object? created_date = null,
    Object? aadhar_no = null,
    Object? mobile_no = null,
    Object? company_name = null,
    Object? gender = null,
    Object? education = null,
    Object? experience = null,
    Object? image = null,
    Object? salary_range = null,
    Object? salary_range_id = null,
    Object? salary = null,
    Object? salary_amount = null,
    Object? salary_type_id = null,
    Object? salary_type = null,
    Object? key_responsibilities = null,
    Object? qualification = null,
    Object? company_description = null,
    Object? main_category_name = null,
    Object? apply_status = null,
    Object? save_status = freezed,
    Object? job_request_status = null,
    Object? job_request_date = null,
    Object? jab_request_id = null,
    Object? job_expiry_date = null,
    Object? job_id = null,
    Object? state_id = null,
    Object? district_id = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? main_category_id = null,
    Object? state_name = null,
    Object? district_name = null,
    Object? save_date = null,
    Object? apply_date = null,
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
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            save_job_id: null == save_job_id
                ? _value.save_job_id
                : save_job_id // ignore: cast_nullable_to_non_nullable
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
            employer_select_status: null == employer_select_status
                ? _value.employer_select_status
                : employer_select_status // ignore: cast_nullable_to_non_nullable
                      as String,
            created_date: null == created_date
                ? _value.created_date
                : created_date // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_no: null == aadhar_no
                ? _value.aadhar_no
                : aadhar_no // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile_no: null == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            gender: null == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String,
            education: null == education
                ? _value.education
                : education // ignore: cast_nullable_to_non_nullable
                      as String,
            experience: null == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_range: null == salary_range
                ? _value.salary_range
                : salary_range // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_range_id: null == salary_range_id
                ? _value.salary_range_id
                : salary_range_id // ignore: cast_nullable_to_non_nullable
                      as String,
            salary: null == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_amount: null == salary_amount
                ? _value.salary_amount
                : salary_amount // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type_id: null == salary_type_id
                ? _value.salary_type_id
                : salary_type_id // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type: null == salary_type
                ? _value.salary_type
                : salary_type // ignore: cast_nullable_to_non_nullable
                      as String,
            key_responsibilities: null == key_responsibilities
                ? _value.key_responsibilities
                : key_responsibilities // ignore: cast_nullable_to_non_nullable
                      as String,
            qualification: null == qualification
                ? _value.qualification
                : qualification // ignore: cast_nullable_to_non_nullable
                      as String,
            company_description: null == company_description
                ? _value.company_description
                : company_description // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_name: null == main_category_name
                ? _value.main_category_name
                : main_category_name // ignore: cast_nullable_to_non_nullable
                      as String,
            apply_status: null == apply_status
                ? _value.apply_status
                : apply_status // ignore: cast_nullable_to_non_nullable
                      as String,
            save_status: freezed == save_status
                ? _value.save_status
                : save_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_request_status: null == job_request_status
                ? _value.job_request_status
                : job_request_status // ignore: cast_nullable_to_non_nullable
                      as String,
            job_request_date: null == job_request_date
                ? _value.job_request_date
                : job_request_date // ignore: cast_nullable_to_non_nullable
                      as String,
            jab_request_id: null == jab_request_id
                ? _value.jab_request_id
                : jab_request_id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_expiry_date: null == job_expiry_date
                ? _value.job_expiry_date
                : job_expiry_date // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            state_id: null == state_id
                ? _value.state_id
                : state_id // ignore: cast_nullable_to_non_nullable
                      as String,
            district_id: null == district_id
                ? _value.district_id
                : district_id // ignore: cast_nullable_to_non_nullable
                      as String,
            gender_id: null == gender_id
                ? _value.gender_id
                : gender_id // ignore: cast_nullable_to_non_nullable
                      as String,
            education_id: null == education_id
                ? _value.education_id
                : education_id // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            state_name: null == state_name
                ? _value.state_name
                : state_name // ignore: cast_nullable_to_non_nullable
                      as String,
            district_name: null == district_name
                ? _value.district_name
                : district_name // ignore: cast_nullable_to_non_nullable
                      as String,
            save_date: null == save_date
                ? _value.save_date
                : save_date // ignore: cast_nullable_to_non_nullable
                      as String,
            apply_date: null == apply_date
                ? _value.apply_date
                : apply_date // ignore: cast_nullable_to_non_nullable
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorklistDataImplCopyWith<$Res>
    implements $WorklistDataCopyWith<$Res> {
  factory _$$WorklistDataImplCopyWith(
    _$WorklistDataImpl value,
    $Res Function(_$WorklistDataImpl) then,
  ) = __$$WorklistDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String user_id,
    String user_name,
    String name,
    String profile_image,
    String save_job_id,
    String title,
    String description,
    String location,
    String employer_select_status,
    String created_date,
    String aadhar_no,
    String mobile_no,
    String company_name,
    String gender,
    String education,
    String experience,
    String image,
    String salary_range,
    String salary_range_id,
    String salary,
    String salary_amount,
    String salary_type_id,
    String salary_type,
    String key_responsibilities,
    String qualification,
    String company_description,
    String main_category_name,
    String apply_status,
    String? save_status,
    String job_request_status,
    String job_request_date,
    String jab_request_id,
    String job_expiry_date,
    String job_id,
    String state_id,
    String district_id,
    String gender_id,
    String education_id,
    String main_category_id,
    String state_name,
    String district_name,
    String save_date,
    String apply_date,
    List<JobType> job_types,
    List<Category> categories,
    List<SubCategory> sub_categories,
  });
}

/// @nodoc
class __$$WorklistDataImplCopyWithImpl<$Res>
    extends _$WorklistDataCopyWithImpl<$Res, _$WorklistDataImpl>
    implements _$$WorklistDataImplCopyWith<$Res> {
  __$$WorklistDataImplCopyWithImpl(
    _$WorklistDataImpl _value,
    $Res Function(_$WorklistDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorklistData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? user_name = null,
    Object? name = null,
    Object? profile_image = null,
    Object? save_job_id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? employer_select_status = null,
    Object? created_date = null,
    Object? aadhar_no = null,
    Object? mobile_no = null,
    Object? company_name = null,
    Object? gender = null,
    Object? education = null,
    Object? experience = null,
    Object? image = null,
    Object? salary_range = null,
    Object? salary_range_id = null,
    Object? salary = null,
    Object? salary_amount = null,
    Object? salary_type_id = null,
    Object? salary_type = null,
    Object? key_responsibilities = null,
    Object? qualification = null,
    Object? company_description = null,
    Object? main_category_name = null,
    Object? apply_status = null,
    Object? save_status = freezed,
    Object? job_request_status = null,
    Object? job_request_date = null,
    Object? jab_request_id = null,
    Object? job_expiry_date = null,
    Object? job_id = null,
    Object? state_id = null,
    Object? district_id = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? main_category_id = null,
    Object? state_name = null,
    Object? district_name = null,
    Object? save_date = null,
    Object? apply_date = null,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
  }) {
    return _then(
      _$WorklistDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        save_job_id: null == save_job_id
            ? _value.save_job_id
            : save_job_id // ignore: cast_nullable_to_non_nullable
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
        employer_select_status: null == employer_select_status
            ? _value.employer_select_status
            : employer_select_status // ignore: cast_nullable_to_non_nullable
                  as String,
        created_date: null == created_date
            ? _value.created_date
            : created_date // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_no: null == aadhar_no
            ? _value.aadhar_no
            : aadhar_no // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile_no: null == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        gender: null == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String,
        education: null == education
            ? _value.education
            : education // ignore: cast_nullable_to_non_nullable
                  as String,
        experience: null == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_range: null == salary_range
            ? _value.salary_range
            : salary_range // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_range_id: null == salary_range_id
            ? _value.salary_range_id
            : salary_range_id // ignore: cast_nullable_to_non_nullable
                  as String,
        salary: null == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_amount: null == salary_amount
            ? _value.salary_amount
            : salary_amount // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type_id: null == salary_type_id
            ? _value.salary_type_id
            : salary_type_id // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type: null == salary_type
            ? _value.salary_type
            : salary_type // ignore: cast_nullable_to_non_nullable
                  as String,
        key_responsibilities: null == key_responsibilities
            ? _value.key_responsibilities
            : key_responsibilities // ignore: cast_nullable_to_non_nullable
                  as String,
        qualification: null == qualification
            ? _value.qualification
            : qualification // ignore: cast_nullable_to_non_nullable
                  as String,
        company_description: null == company_description
            ? _value.company_description
            : company_description // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_name: null == main_category_name
            ? _value.main_category_name
            : main_category_name // ignore: cast_nullable_to_non_nullable
                  as String,
        apply_status: null == apply_status
            ? _value.apply_status
            : apply_status // ignore: cast_nullable_to_non_nullable
                  as String,
        save_status: freezed == save_status
            ? _value.save_status
            : save_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_request_status: null == job_request_status
            ? _value.job_request_status
            : job_request_status // ignore: cast_nullable_to_non_nullable
                  as String,
        job_request_date: null == job_request_date
            ? _value.job_request_date
            : job_request_date // ignore: cast_nullable_to_non_nullable
                  as String,
        jab_request_id: null == jab_request_id
            ? _value.jab_request_id
            : jab_request_id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_expiry_date: null == job_expiry_date
            ? _value.job_expiry_date
            : job_expiry_date // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        state_id: null == state_id
            ? _value.state_id
            : state_id // ignore: cast_nullable_to_non_nullable
                  as String,
        district_id: null == district_id
            ? _value.district_id
            : district_id // ignore: cast_nullable_to_non_nullable
                  as String,
        gender_id: null == gender_id
            ? _value.gender_id
            : gender_id // ignore: cast_nullable_to_non_nullable
                  as String,
        education_id: null == education_id
            ? _value.education_id
            : education_id // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        state_name: null == state_name
            ? _value.state_name
            : state_name // ignore: cast_nullable_to_non_nullable
                  as String,
        district_name: null == district_name
            ? _value.district_name
            : district_name // ignore: cast_nullable_to_non_nullable
                  as String,
        save_date: null == save_date
            ? _value.save_date
            : save_date // ignore: cast_nullable_to_non_nullable
                  as String,
        apply_date: null == apply_date
            ? _value.apply_date
            : apply_date // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorklistDataImpl implements _WorklistData {
  const _$WorklistDataImpl({
    this.id = '',
    this.user_id = '',
    this.user_name = '',
    this.name = '',
    this.profile_image = '',
    this.save_job_id = '',
    this.title = '',
    this.description = '',
    this.location = '',
    this.employer_select_status = '',
    this.created_date = '',
    this.aadhar_no = '',
    this.mobile_no = '',
    this.company_name = '',
    this.gender = '',
    this.education = '',
    this.experience = '',
    this.image = '',
    this.salary_range = '',
    this.salary_range_id = '',
    this.salary = '',
    this.salary_amount = '',
    this.salary_type_id = '',
    this.salary_type = '',
    this.key_responsibilities = '',
    this.qualification = '',
    this.company_description = '',
    this.main_category_name = '',
    this.apply_status = '',
    this.save_status,
    this.job_request_status = '',
    this.job_request_date = '',
    this.jab_request_id = '',
    this.job_expiry_date = '',
    this.job_id = '',
    this.state_id = '',
    this.district_id = '',
    this.gender_id = '',
    this.education_id = '',
    this.main_category_id = '',
    this.state_name = '',
    this.district_name = '',
    this.save_date = '',
    this.apply_date = '',
    final List<JobType> job_types = const [],
    final List<Category> categories = const [],
    final List<SubCategory> sub_categories = const [],
  }) : _job_types = job_types,
       _categories = categories,
       _sub_categories = sub_categories;

  factory _$WorklistDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorklistDataImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String user_name;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String profile_image;
  @override
  @JsonKey()
  final String save_job_id;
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
  final String employer_select_status;
  @override
  @JsonKey()
  final String created_date;
  @override
  @JsonKey()
  final String aadhar_no;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  @JsonKey()
  final String company_name;
  @override
  @JsonKey()
  final String gender;
  @override
  @JsonKey()
  final String education;
  @override
  @JsonKey()
  final String experience;
  @override
  @JsonKey()
  final String image;
  @override
  @JsonKey()
  final String salary_range;
  @override
  @JsonKey()
  final String salary_range_id;
  // String — not Int
  @override
  @JsonKey()
  final String salary;
  @override
  @JsonKey()
  final String salary_amount;
  @override
  @JsonKey()
  final String salary_type_id;
  // String — not Int
  @override
  @JsonKey()
  final String salary_type;
  @override
  @JsonKey()
  final String key_responsibilities;
  @override
  @JsonKey()
  final String qualification;
  @override
  @JsonKey()
  final String company_description;
  @override
  @JsonKey()
  final String main_category_name;
  @override
  @JsonKey()
  final String apply_status;
  @override
  final String? save_status;
  // var String? in Kotlin — nullable + mutable UI state
  @override
  @JsonKey()
  final String job_request_status;
  @override
  @JsonKey()
  final String job_request_date;
  @override
  @JsonKey()
  final String jab_request_id;
  // typo preserved from Kotlin
  @override
  @JsonKey()
  final String job_expiry_date;
  @override
  @JsonKey()
  final String job_id;
  @override
  @JsonKey()
  final String state_id;
  // String — not Int
  @override
  @JsonKey()
  final String district_id;
  // String — not Int
  @override
  @JsonKey()
  final String gender_id;
  // String — not Int
  @override
  @JsonKey()
  final String education_id;
  // String — not Int
  @override
  @JsonKey()
  final String main_category_id;
  @override
  @JsonKey()
  final String state_name;
  @override
  @JsonKey()
  final String district_name;
  @override
  @JsonKey()
  final String save_date;
  @override
  @JsonKey()
  final String apply_date;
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
    return 'WorklistData(id: $id, user_id: $user_id, user_name: $user_name, name: $name, profile_image: $profile_image, save_job_id: $save_job_id, title: $title, description: $description, location: $location, employer_select_status: $employer_select_status, created_date: $created_date, aadhar_no: $aadhar_no, mobile_no: $mobile_no, company_name: $company_name, gender: $gender, education: $education, experience: $experience, image: $image, salary_range: $salary_range, salary_range_id: $salary_range_id, salary: $salary, salary_amount: $salary_amount, salary_type_id: $salary_type_id, salary_type: $salary_type, key_responsibilities: $key_responsibilities, qualification: $qualification, company_description: $company_description, main_category_name: $main_category_name, apply_status: $apply_status, save_status: $save_status, job_request_status: $job_request_status, job_request_date: $job_request_date, jab_request_id: $jab_request_id, job_expiry_date: $job_expiry_date, job_id: $job_id, state_id: $state_id, district_id: $district_id, gender_id: $gender_id, education_id: $education_id, main_category_id: $main_category_id, state_name: $state_name, district_name: $district_name, save_date: $save_date, apply_date: $apply_date, job_types: $job_types, categories: $categories, sub_categories: $sub_categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorklistDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.save_job_id, save_job_id) ||
                other.save_job_id == save_job_id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.employer_select_status, employer_select_status) ||
                other.employer_select_status == employer_select_status) &&
            (identical(other.created_date, created_date) ||
                other.created_date == created_date) &&
            (identical(other.aadhar_no, aadhar_no) ||
                other.aadhar_no == aadhar_no) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.education, education) ||
                other.education == education) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.salary_range, salary_range) ||
                other.salary_range == salary_range) &&
            (identical(other.salary_range_id, salary_range_id) ||
                other.salary_range_id == salary_range_id) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.salary_amount, salary_amount) ||
                other.salary_amount == salary_amount) &&
            (identical(other.salary_type_id, salary_type_id) ||
                other.salary_type_id == salary_type_id) &&
            (identical(other.salary_type, salary_type) ||
                other.salary_type == salary_type) &&
            (identical(other.key_responsibilities, key_responsibilities) ||
                other.key_responsibilities == key_responsibilities) &&
            (identical(other.qualification, qualification) ||
                other.qualification == qualification) &&
            (identical(other.company_description, company_description) ||
                other.company_description == company_description) &&
            (identical(other.main_category_name, main_category_name) ||
                other.main_category_name == main_category_name) &&
            (identical(other.apply_status, apply_status) ||
                other.apply_status == apply_status) &&
            (identical(other.save_status, save_status) ||
                other.save_status == save_status) &&
            (identical(other.job_request_status, job_request_status) ||
                other.job_request_status == job_request_status) &&
            (identical(other.job_request_date, job_request_date) ||
                other.job_request_date == job_request_date) &&
            (identical(other.jab_request_id, jab_request_id) ||
                other.jab_request_id == jab_request_id) &&
            (identical(other.job_expiry_date, job_expiry_date) ||
                other.job_expiry_date == job_expiry_date) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.state_id, state_id) ||
                other.state_id == state_id) &&
            (identical(other.district_id, district_id) ||
                other.district_id == district_id) &&
            (identical(other.gender_id, gender_id) ||
                other.gender_id == gender_id) &&
            (identical(other.education_id, education_id) ||
                other.education_id == education_id) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.state_name, state_name) ||
                other.state_name == state_name) &&
            (identical(other.district_name, district_name) ||
                other.district_name == district_name) &&
            (identical(other.save_date, save_date) ||
                other.save_date == save_date) &&
            (identical(other.apply_date, apply_date) ||
                other.apply_date == apply_date) &&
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
    user_id,
    user_name,
    name,
    profile_image,
    save_job_id,
    title,
    description,
    location,
    employer_select_status,
    created_date,
    aadhar_no,
    mobile_no,
    company_name,
    gender,
    education,
    experience,
    image,
    salary_range,
    salary_range_id,
    salary,
    salary_amount,
    salary_type_id,
    salary_type,
    key_responsibilities,
    qualification,
    company_description,
    main_category_name,
    apply_status,
    save_status,
    job_request_status,
    job_request_date,
    jab_request_id,
    job_expiry_date,
    job_id,
    state_id,
    district_id,
    gender_id,
    education_id,
    main_category_id,
    state_name,
    district_name,
    save_date,
    apply_date,
    const DeepCollectionEquality().hash(_job_types),
    const DeepCollectionEquality().hash(_categories),
    const DeepCollectionEquality().hash(_sub_categories),
  ]);

  /// Create a copy of WorklistData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorklistDataImplCopyWith<_$WorklistDataImpl> get copyWith =>
      __$$WorklistDataImplCopyWithImpl<_$WorklistDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorklistDataImplToJson(this);
  }
}

abstract class _WorklistData implements WorklistData {
  const factory _WorklistData({
    final String id,
    final String user_id,
    final String user_name,
    final String name,
    final String profile_image,
    final String save_job_id,
    final String title,
    final String description,
    final String location,
    final String employer_select_status,
    final String created_date,
    final String aadhar_no,
    final String mobile_no,
    final String company_name,
    final String gender,
    final String education,
    final String experience,
    final String image,
    final String salary_range,
    final String salary_range_id,
    final String salary,
    final String salary_amount,
    final String salary_type_id,
    final String salary_type,
    final String key_responsibilities,
    final String qualification,
    final String company_description,
    final String main_category_name,
    final String apply_status,
    final String? save_status,
    final String job_request_status,
    final String job_request_date,
    final String jab_request_id,
    final String job_expiry_date,
    final String job_id,
    final String state_id,
    final String district_id,
    final String gender_id,
    final String education_id,
    final String main_category_id,
    final String state_name,
    final String district_name,
    final String save_date,
    final String apply_date,
    final List<JobType> job_types,
    final List<Category> categories,
    final List<SubCategory> sub_categories,
  }) = _$WorklistDataImpl;

  factory _WorklistData.fromJson(Map<String, dynamic> json) =
      _$WorklistDataImpl.fromJson;

  @override
  String get id;
  @override
  String get user_id;
  @override
  String get user_name;
  @override
  String get name;
  @override
  String get profile_image;
  @override
  String get save_job_id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get location;
  @override
  String get employer_select_status;
  @override
  String get created_date;
  @override
  String get aadhar_no;
  @override
  String get mobile_no;
  @override
  String get company_name;
  @override
  String get gender;
  @override
  String get education;
  @override
  String get experience;
  @override
  String get image;
  @override
  String get salary_range;
  @override
  String get salary_range_id; // String — not Int
  @override
  String get salary;
  @override
  String get salary_amount;
  @override
  String get salary_type_id; // String — not Int
  @override
  String get salary_type;
  @override
  String get key_responsibilities;
  @override
  String get qualification;
  @override
  String get company_description;
  @override
  String get main_category_name;
  @override
  String get apply_status;
  @override
  String? get save_status; // var String? in Kotlin — nullable + mutable UI state
  @override
  String get job_request_status;
  @override
  String get job_request_date;
  @override
  String get jab_request_id; // typo preserved from Kotlin
  @override
  String get job_expiry_date;
  @override
  String get job_id;
  @override
  String get state_id; // String — not Int
  @override
  String get district_id; // String — not Int
  @override
  String get gender_id; // String — not Int
  @override
  String get education_id; // String — not Int
  @override
  String get main_category_id;
  @override
  String get state_name;
  @override
  String get district_name;
  @override
  String get save_date;
  @override
  String get apply_date;
  @override
  List<JobType> get job_types;
  @override
  List<Category> get categories;
  @override
  List<SubCategory> get sub_categories;

  /// Create a copy of WorklistData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorklistDataImplCopyWith<_$WorklistDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobType _$JobTypeFromJson(Map<String, dynamic> json) {
  return _JobType.fromJson(json);
}

/// @nodoc
mixin _$JobType {
  String get job_type_ids =>
      throw _privateConstructorUsedError; // String — not Int
  String get id => throw _privateConstructorUsedError; // String — not Int
  String get job_type_names => throw _privateConstructorUsedError;
  String get job_type => throw _privateConstructorUsedError;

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
  $Res call({
    String job_type_ids,
    String id,
    String job_type_names,
    String job_type,
  });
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
  $Res call({
    Object? job_type_ids = null,
    Object? id = null,
    Object? job_type_names = null,
    Object? job_type = null,
  }) {
    return _then(
      _value.copyWith(
            job_type_ids: null == job_type_ids
                ? _value.job_type_ids
                : job_type_ids // ignore: cast_nullable_to_non_nullable
                      as String,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_type_names: null == job_type_names
                ? _value.job_type_names
                : job_type_names // ignore: cast_nullable_to_non_nullable
                      as String,
            job_type: null == job_type
                ? _value.job_type
                : job_type // ignore: cast_nullable_to_non_nullable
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
  $Res call({
    String job_type_ids,
    String id,
    String job_type_names,
    String job_type,
  });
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
  $Res call({
    Object? job_type_ids = null,
    Object? id = null,
    Object? job_type_names = null,
    Object? job_type = null,
  }) {
    return _then(
      _$JobTypeImpl(
        job_type_ids: null == job_type_ids
            ? _value.job_type_ids
            : job_type_ids // ignore: cast_nullable_to_non_nullable
                  as String,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_type_names: null == job_type_names
            ? _value.job_type_names
            : job_type_names // ignore: cast_nullable_to_non_nullable
                  as String,
        job_type: null == job_type
            ? _value.job_type
            : job_type // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobTypeImpl implements _JobType {
  const _$JobTypeImpl({
    this.job_type_ids = '',
    this.id = '',
    this.job_type_names = '',
    this.job_type = '',
  });

  factory _$JobTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobTypeImplFromJson(json);

  @override
  @JsonKey()
  final String job_type_ids;
  // String — not Int
  @override
  @JsonKey()
  final String id;
  // String — not Int
  @override
  @JsonKey()
  final String job_type_names;
  @override
  @JsonKey()
  final String job_type;

  @override
  String toString() {
    return 'JobType(job_type_ids: $job_type_ids, id: $id, job_type_names: $job_type_names, job_type: $job_type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobTypeImpl &&
            (identical(other.job_type_ids, job_type_ids) ||
                other.job_type_ids == job_type_ids) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.job_type_names, job_type_names) ||
                other.job_type_names == job_type_names) &&
            (identical(other.job_type, job_type) ||
                other.job_type == job_type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, job_type_ids, id, job_type_names, job_type);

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
    final String id,
    final String job_type_names,
    final String job_type,
  }) = _$JobTypeImpl;

  factory _JobType.fromJson(Map<String, dynamic> json) = _$JobTypeImpl.fromJson;

  @override
  String get job_type_ids; // String — not Int
  @override
  String get id; // String — not Int
  @override
  String get job_type_names;
  @override
  String get job_type;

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
  String get vacancies =>
      throw _privateConstructorUsedError; // var String in Kotlin — mutable UI state
  String get category_names => throw _privateConstructorUsedError;
  bool get isSelected =>
      throw _privateConstructorUsedError; // var isSelected: Boolean = false
  bool get category_applied => throw _privateConstructorUsedError;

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
    String category_ids,
    String vacancies,
    String category_names,
    bool isSelected,
    bool category_applied,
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
    Object? isSelected = null,
    Object? category_applied = null,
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
            isSelected: null == isSelected
                ? _value.isSelected
                : isSelected // ignore: cast_nullable_to_non_nullable
                      as bool,
            category_applied: null == category_applied
                ? _value.category_applied
                : category_applied // ignore: cast_nullable_to_non_nullable
                      as bool,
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
    String category_ids,
    String vacancies,
    String category_names,
    bool isSelected,
    bool category_applied,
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
    Object? isSelected = null,
    Object? category_applied = null,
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
        isSelected: null == isSelected
            ? _value.isSelected
            : isSelected // ignore: cast_nullable_to_non_nullable
                  as bool,
        category_applied: null == category_applied
            ? _value.category_applied
            : category_applied // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryImpl implements _Category {
  const _$CategoryImpl({
    this.category_ids = '',
    this.vacancies = '',
    this.category_names = '',
    this.isSelected = false,
    this.category_applied = false,
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  @JsonKey()
  final String category_ids;
  // String — not Int
  @override
  @JsonKey()
  final String vacancies;
  // var String in Kotlin — mutable UI state
  @override
  @JsonKey()
  final String category_names;
  @override
  @JsonKey()
  final bool isSelected;
  // var isSelected: Boolean = false
  @override
  @JsonKey()
  final bool category_applied;

  @override
  String toString() {
    return 'Category(category_ids: $category_ids, vacancies: $vacancies, category_names: $category_names, isSelected: $isSelected, category_applied: $category_applied)';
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
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected) &&
            (identical(other.category_applied, category_applied) ||
                other.category_applied == category_applied));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    category_ids,
    vacancies,
    category_names,
    isSelected,
    category_applied,
  );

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
    final String vacancies,
    final String category_names,
    final bool isSelected,
    final bool category_applied,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  String get category_ids; // String — not Int
  @override
  String get vacancies; // var String in Kotlin — mutable UI state
  @override
  String get category_names;
  @override
  bool get isSelected; // var isSelected: Boolean = false
  @override
  bool get category_applied;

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
  String get vacancies =>
      throw _privateConstructorUsedError; // String — not Int
  String get sub_category_ids =>
      throw _privateConstructorUsedError; // String — not Int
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
  $Res call({
    String vacancies,
    String sub_category_ids,
    String sub_category_names,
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
    Object? vacancies = null,
    Object? sub_category_ids = null,
    Object? sub_category_names = null,
  }) {
    return _then(
      _value.copyWith(
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as String,
            sub_category_ids: null == sub_category_ids
                ? _value.sub_category_ids
                : sub_category_ids // ignore: cast_nullable_to_non_nullable
                      as String,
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
  $Res call({
    String vacancies,
    String sub_category_ids,
    String sub_category_names,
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
    Object? vacancies = null,
    Object? sub_category_ids = null,
    Object? sub_category_names = null,
  }) {
    return _then(
      _$SubCategoryImpl(
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as String,
        sub_category_ids: null == sub_category_ids
            ? _value.sub_category_ids
            : sub_category_ids // ignore: cast_nullable_to_non_nullable
                  as String,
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
    this.vacancies = '',
    this.sub_category_ids = '',
    this.sub_category_names = '',
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  @override
  @JsonKey()
  final String vacancies;
  // String — not Int
  @override
  @JsonKey()
  final String sub_category_ids;
  // String — not Int
  @override
  @JsonKey()
  final String sub_category_names;

  @override
  String toString() {
    return 'SubCategory(vacancies: $vacancies, sub_category_ids: $sub_category_ids, sub_category_names: $sub_category_names)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCategoryImpl &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies) &&
            (identical(other.sub_category_ids, sub_category_ids) ||
                other.sub_category_ids == sub_category_ids) &&
            (identical(other.sub_category_names, sub_category_names) ||
                other.sub_category_names == sub_category_names));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, vacancies, sub_category_ids, sub_category_names);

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
    final String vacancies,
    final String sub_category_ids,
    final String sub_category_names,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  @override
  String get vacancies; // String — not Int
  @override
  String get sub_category_ids; // String — not Int
  @override
  String get sub_category_names;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplyVacancyRequest _$ApplyVacancyRequestFromJson(Map<String, dynamic> json) {
  return _ApplyVacancyRequest.fromJson(json);
}

/// @nodoc
mixin _$ApplyVacancyRequest {
  String get user_id => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  List<String> get category_id => throw _privateConstructorUsedError;

  /// Serializes this ApplyVacancyRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplyVacancyRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplyVacancyRequestCopyWith<ApplyVacancyRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplyVacancyRequestCopyWith<$Res> {
  factory $ApplyVacancyRequestCopyWith(
    ApplyVacancyRequest value,
    $Res Function(ApplyVacancyRequest) then,
  ) = _$ApplyVacancyRequestCopyWithImpl<$Res, ApplyVacancyRequest>;
  @useResult
  $Res call({String user_id, String job_id, List<String> category_id});
}

/// @nodoc
class _$ApplyVacancyRequestCopyWithImpl<$Res, $Val extends ApplyVacancyRequest>
    implements $ApplyVacancyRequestCopyWith<$Res> {
  _$ApplyVacancyRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplyVacancyRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? job_id = null,
    Object? category_id = null,
  }) {
    return _then(
      _value.copyWith(
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplyVacancyRequestImplCopyWith<$Res>
    implements $ApplyVacancyRequestCopyWith<$Res> {
  factory _$$ApplyVacancyRequestImplCopyWith(
    _$ApplyVacancyRequestImpl value,
    $Res Function(_$ApplyVacancyRequestImpl) then,
  ) = __$$ApplyVacancyRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String user_id, String job_id, List<String> category_id});
}

/// @nodoc
class __$$ApplyVacancyRequestImplCopyWithImpl<$Res>
    extends _$ApplyVacancyRequestCopyWithImpl<$Res, _$ApplyVacancyRequestImpl>
    implements _$$ApplyVacancyRequestImplCopyWith<$Res> {
  __$$ApplyVacancyRequestImplCopyWithImpl(
    _$ApplyVacancyRequestImpl _value,
    $Res Function(_$ApplyVacancyRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplyVacancyRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? job_id = null,
    Object? category_id = null,
  }) {
    return _then(
      _$ApplyVacancyRequestImpl(
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        category_id: null == category_id
            ? _value._category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplyVacancyRequestImpl implements _ApplyVacancyRequest {
  const _$ApplyVacancyRequestImpl({
    this.user_id = '',
    this.job_id = '',
    final List<String> category_id = const [],
  }) : _category_id = category_id;

  factory _$ApplyVacancyRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyVacancyRequestImplFromJson(json);

  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String job_id;
  final List<String> _category_id;
  @override
  @JsonKey()
  List<String> get category_id {
    if (_category_id is EqualUnmodifiableListView) return _category_id;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_category_id);
  }

  @override
  String toString() {
    return 'ApplyVacancyRequest(user_id: $user_id, job_id: $job_id, category_id: $category_id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyVacancyRequestImpl &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            const DeepCollectionEquality().equals(
              other._category_id,
              _category_id,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    user_id,
    job_id,
    const DeepCollectionEquality().hash(_category_id),
  );

  /// Create a copy of ApplyVacancyRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyVacancyRequestImplCopyWith<_$ApplyVacancyRequestImpl> get copyWith =>
      __$$ApplyVacancyRequestImplCopyWithImpl<_$ApplyVacancyRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplyVacancyRequestImplToJson(this);
  }
}

abstract class _ApplyVacancyRequest implements ApplyVacancyRequest {
  const factory _ApplyVacancyRequest({
    final String user_id,
    final String job_id,
    final List<String> category_id,
  }) = _$ApplyVacancyRequestImpl;

  factory _ApplyVacancyRequest.fromJson(Map<String, dynamic> json) =
      _$ApplyVacancyRequestImpl.fromJson;

  @override
  String get user_id;
  @override
  String get job_id;
  @override
  List<String> get category_id;

  /// Create a copy of ApplyVacancyRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplyVacancyRequestImplCopyWith<_$ApplyVacancyRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplyVacancyResponse _$ApplyVacancyResponseFromJson(Map<String, dynamic> json) {
  return _ApplyVacancyResponse.fromJson(json);
}

/// @nodoc
mixin _$ApplyVacancyResponse {
  String get code => throw _privateConstructorUsedError; // String — not Int
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this ApplyVacancyResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplyVacancyResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplyVacancyResponseCopyWith<ApplyVacancyResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplyVacancyResponseCopyWith<$Res> {
  factory $ApplyVacancyResponseCopyWith(
    ApplyVacancyResponse value,
    $Res Function(ApplyVacancyResponse) then,
  ) = _$ApplyVacancyResponseCopyWithImpl<$Res, ApplyVacancyResponse>;
  @useResult
  $Res call({String code, String status, String message});
}

/// @nodoc
class _$ApplyVacancyResponseCopyWithImpl<
  $Res,
  $Val extends ApplyVacancyResponse
>
    implements $ApplyVacancyResponseCopyWith<$Res> {
  _$ApplyVacancyResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplyVacancyResponse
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
abstract class _$$ApplyVacancyResponseImplCopyWith<$Res>
    implements $ApplyVacancyResponseCopyWith<$Res> {
  factory _$$ApplyVacancyResponseImplCopyWith(
    _$ApplyVacancyResponseImpl value,
    $Res Function(_$ApplyVacancyResponseImpl) then,
  ) = __$$ApplyVacancyResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, String status, String message});
}

/// @nodoc
class __$$ApplyVacancyResponseImplCopyWithImpl<$Res>
    extends _$ApplyVacancyResponseCopyWithImpl<$Res, _$ApplyVacancyResponseImpl>
    implements _$$ApplyVacancyResponseImplCopyWith<$Res> {
  __$$ApplyVacancyResponseImplCopyWithImpl(
    _$ApplyVacancyResponseImpl _value,
    $Res Function(_$ApplyVacancyResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplyVacancyResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _$ApplyVacancyResponseImpl(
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
class _$ApplyVacancyResponseImpl implements _ApplyVacancyResponse {
  const _$ApplyVacancyResponseImpl({
    this.code = '',
    this.status = '',
    this.message = '',
  });

  factory _$ApplyVacancyResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyVacancyResponseImplFromJson(json);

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

  @override
  String toString() {
    return 'ApplyVacancyResponse(code: $code, status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyVacancyResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, status, message);

  /// Create a copy of ApplyVacancyResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyVacancyResponseImplCopyWith<_$ApplyVacancyResponseImpl>
  get copyWith =>
      __$$ApplyVacancyResponseImplCopyWithImpl<_$ApplyVacancyResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplyVacancyResponseImplToJson(this);
  }
}

abstract class _ApplyVacancyResponse implements ApplyVacancyResponse {
  const factory _ApplyVacancyResponse({
    final String code,
    final String status,
    final String message,
  }) = _$ApplyVacancyResponseImpl;

  factory _ApplyVacancyResponse.fromJson(Map<String, dynamic> json) =
      _$ApplyVacancyResponseImpl.fromJson;

  @override
  String get code; // String — not Int
  @override
  String get status;
  @override
  String get message;

  /// Create a copy of ApplyVacancyResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplyVacancyResponseImplCopyWith<_$ApplyVacancyResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MidWorkListModel _$MidWorkListModelFromJson(Map<String, dynamic> json) {
  return _MidWorkListModel.fromJson(json);
}

/// @nodoc
mixin _$MidWorkListModel {
  @JsonKey(fromJson: _parseSafeString)
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get companyName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get vacancy => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get salary => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get qualification => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get experiance => throw _privateConstructorUsedError; // typo preserved from Kotlin
  @JsonKey(fromJson: _parseSafeString)
  String? get time => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get phoneNumber => throw _privateConstructorUsedError;

  /// Serializes this MidWorkListModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MidWorkListModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MidWorkListModelCopyWith<MidWorkListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MidWorkListModelCopyWith<$Res> {
  factory $MidWorkListModelCopyWith(
    MidWorkListModel value,
    $Res Function(MidWorkListModel) then,
  ) = _$MidWorkListModelCopyWithImpl<$Res, MidWorkListModel>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? companyName,
    @JsonKey(fromJson: _parseSafeString) String? vacancy,
    @JsonKey(fromJson: _parseSafeString) String? salary,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? qualification,
    @JsonKey(fromJson: _parseSafeString) String? experiance,
    @JsonKey(fromJson: _parseSafeString) String? time,
    @JsonKey(fromJson: _parseSafeString) String? phoneNumber,
  });
}

/// @nodoc
class _$MidWorkListModelCopyWithImpl<$Res, $Val extends MidWorkListModel>
    implements $MidWorkListModelCopyWith<$Res> {
  _$MidWorkListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MidWorkListModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? companyName = freezed,
    Object? vacancy = freezed,
    Object? salary = freezed,
    Object? location = freezed,
    Object? qualification = freezed,
    Object? experiance = freezed,
    Object? time = freezed,
    Object? phoneNumber = freezed,
  }) {
    return _then(
      _value.copyWith(
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            companyName: freezed == companyName
                ? _value.companyName
                : companyName // ignore: cast_nullable_to_non_nullable
                      as String?,
            vacancy: freezed == vacancy
                ? _value.vacancy
                : vacancy // ignore: cast_nullable_to_non_nullable
                      as String?,
            salary: freezed == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            qualification: freezed == qualification
                ? _value.qualification
                : qualification // ignore: cast_nullable_to_non_nullable
                      as String?,
            experiance: freezed == experiance
                ? _value.experiance
                : experiance // ignore: cast_nullable_to_non_nullable
                      as String?,
            time: freezed == time
                ? _value.time
                : time // ignore: cast_nullable_to_non_nullable
                      as String?,
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MidWorkListModelImplCopyWith<$Res>
    implements $MidWorkListModelCopyWith<$Res> {
  factory _$$MidWorkListModelImplCopyWith(
    _$MidWorkListModelImpl value,
    $Res Function(_$MidWorkListModelImpl) then,
  ) = __$$MidWorkListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? companyName,
    @JsonKey(fromJson: _parseSafeString) String? vacancy,
    @JsonKey(fromJson: _parseSafeString) String? salary,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? qualification,
    @JsonKey(fromJson: _parseSafeString) String? experiance,
    @JsonKey(fromJson: _parseSafeString) String? time,
    @JsonKey(fromJson: _parseSafeString) String? phoneNumber,
  });
}

/// @nodoc
class __$$MidWorkListModelImplCopyWithImpl<$Res>
    extends _$MidWorkListModelCopyWithImpl<$Res, _$MidWorkListModelImpl>
    implements _$$MidWorkListModelImplCopyWith<$Res> {
  __$$MidWorkListModelImplCopyWithImpl(
    _$MidWorkListModelImpl _value,
    $Res Function(_$MidWorkListModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MidWorkListModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? companyName = freezed,
    Object? vacancy = freezed,
    Object? salary = freezed,
    Object? location = freezed,
    Object? qualification = freezed,
    Object? experiance = freezed,
    Object? time = freezed,
    Object? phoneNumber = freezed,
  }) {
    return _then(
      _$MidWorkListModelImpl(
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        companyName: freezed == companyName
            ? _value.companyName
            : companyName // ignore: cast_nullable_to_non_nullable
                  as String?,
        vacancy: freezed == vacancy
            ? _value.vacancy
            : vacancy // ignore: cast_nullable_to_non_nullable
                  as String?,
        salary: freezed == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        qualification: freezed == qualification
            ? _value.qualification
            : qualification // ignore: cast_nullable_to_non_nullable
                  as String?,
        experiance: freezed == experiance
            ? _value.experiance
            : experiance // ignore: cast_nullable_to_non_nullable
                  as String?,
        time: freezed == time
            ? _value.time
            : time // ignore: cast_nullable_to_non_nullable
                  as String?,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MidWorkListModelImpl implements _MidWorkListModel {
  const _$MidWorkListModelImpl({
    @JsonKey(fromJson: _parseSafeString) this.title,
    @JsonKey(fromJson: _parseSafeString) this.companyName,
    @JsonKey(fromJson: _parseSafeString) this.vacancy,
    @JsonKey(fromJson: _parseSafeString) this.salary,
    @JsonKey(fromJson: _parseSafeString) this.location,
    @JsonKey(fromJson: _parseSafeString) this.qualification,
    @JsonKey(fromJson: _parseSafeString) this.experiance,
    @JsonKey(fromJson: _parseSafeString) this.time,
    @JsonKey(fromJson: _parseSafeString) this.phoneNumber,
  });

  factory _$MidWorkListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MidWorkListModelImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? title;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? companyName;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? vacancy;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? salary;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? location;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? qualification;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? experiance;
  // typo preserved from Kotlin
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? time;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? phoneNumber;

  @override
  String toString() {
    return 'MidWorkListModel(title: $title, companyName: $companyName, vacancy: $vacancy, salary: $salary, location: $location, qualification: $qualification, experiance: $experiance, time: $time, phoneNumber: $phoneNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MidWorkListModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.vacancy, vacancy) || other.vacancy == vacancy) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.qualification, qualification) ||
                other.qualification == qualification) &&
            (identical(other.experiance, experiance) ||
                other.experiance == experiance) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    companyName,
    vacancy,
    salary,
    location,
    qualification,
    experiance,
    time,
    phoneNumber,
  );

  /// Create a copy of MidWorkListModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MidWorkListModelImplCopyWith<_$MidWorkListModelImpl> get copyWith =>
      __$$MidWorkListModelImplCopyWithImpl<_$MidWorkListModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MidWorkListModelImplToJson(this);
  }
}

abstract class _MidWorkListModel implements MidWorkListModel {
  const factory _MidWorkListModel({
    @JsonKey(fromJson: _parseSafeString) final String? title,
    @JsonKey(fromJson: _parseSafeString) final String? companyName,
    @JsonKey(fromJson: _parseSafeString) final String? vacancy,
    @JsonKey(fromJson: _parseSafeString) final String? salary,
    @JsonKey(fromJson: _parseSafeString) final String? location,
    @JsonKey(fromJson: _parseSafeString) final String? qualification,
    @JsonKey(fromJson: _parseSafeString) final String? experiance,
    @JsonKey(fromJson: _parseSafeString) final String? time,
    @JsonKey(fromJson: _parseSafeString) final String? phoneNumber,
  }) = _$MidWorkListModelImpl;

  factory _MidWorkListModel.fromJson(Map<String, dynamic> json) =
      _$MidWorkListModelImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get title;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get companyName;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get vacancy;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get salary;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get location;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get qualification;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get experiance; // typo preserved from Kotlin
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get time;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get phoneNumber;

  /// Create a copy of MidWorkListModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MidWorkListModelImplCopyWith<_$MidWorkListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobListResp _$JobListRespFromJson(Map<String, dynamic> json) {
  return _JobListResp.fromJson(json);
}

/// @nodoc
mixin _$JobListResp {
  @JsonKey(fromJson: _parseSafeInt)
  int? get code => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get status => throw _privateConstructorUsedError;
  List<JobData> get data => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this JobListResp to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobListResp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobListRespCopyWith<JobListResp> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobListRespCopyWith<$Res> {
  factory $JobListRespCopyWith(
    JobListResp value,
    $Res Function(JobListResp) then,
  ) = _$JobListRespCopyWithImpl<$Res, JobListResp>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    List<JobData> data,
    @JsonKey(fromJson: _parseSafeString) String? message,
  });
}

/// @nodoc
class _$JobListRespCopyWithImpl<$Res, $Val extends JobListResp>
    implements $JobListRespCopyWith<$Res> {
  _$JobListRespCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobListResp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? data = null,
    Object? message = freezed,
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
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<JobData>,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobListRespImplCopyWith<$Res>
    implements $JobListRespCopyWith<$Res> {
  factory _$$JobListRespImplCopyWith(
    _$JobListRespImpl value,
    $Res Function(_$JobListRespImpl) then,
  ) = __$$JobListRespImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    List<JobData> data,
    @JsonKey(fromJson: _parseSafeString) String? message,
  });
}

/// @nodoc
class __$$JobListRespImplCopyWithImpl<$Res>
    extends _$JobListRespCopyWithImpl<$Res, _$JobListRespImpl>
    implements _$$JobListRespImplCopyWith<$Res> {
  __$$JobListRespImplCopyWithImpl(
    _$JobListRespImpl _value,
    $Res Function(_$JobListRespImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobListResp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? data = null,
    Object? message = freezed,
  }) {
    return _then(
      _$JobListRespImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<JobData>,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobListRespImpl implements _JobListResp {
  const _$JobListRespImpl({
    @JsonKey(fromJson: _parseSafeInt) this.code,
    @JsonKey(fromJson: _parseSafeString) this.status,
    final List<JobData> data = const [],
    @JsonKey(fromJson: _parseSafeString) this.message,
  }) : _data = data;

  factory _$JobListRespImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobListRespImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? code;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? status;
  final List<JobData> _data;
  @override
  @JsonKey()
  List<JobData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? message;

  @override
  String toString() {
    return 'JobListResp(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobListRespImpl &&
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

  /// Create a copy of JobListResp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobListRespImplCopyWith<_$JobListRespImpl> get copyWith =>
      __$$JobListRespImplCopyWithImpl<_$JobListRespImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobListRespImplToJson(this);
  }
}

abstract class _JobListResp implements JobListResp {
  const factory _JobListResp({
    @JsonKey(fromJson: _parseSafeInt) final int? code,
    @JsonKey(fromJson: _parseSafeString) final String? status,
    final List<JobData> data,
    @JsonKey(fromJson: _parseSafeString) final String? message,
  }) = _$JobListRespImpl;

  factory _JobListResp.fromJson(Map<String, dynamic> json) =
      _$JobListRespImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get code;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get status;
  @override
  List<JobData> get data;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get message;

  /// Create a copy of JobListResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobListRespImplCopyWith<_$JobListRespImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobData _$JobDataFromJson(Map<String, dynamic> json) {
  return _JobData.fromJson(json);
}

/// @nodoc
mixin _$JobData {
  @JsonKey(fromJson: _parseSafeString)
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get aadhar_no => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get company_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_range => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get category_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get sub_category_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get category_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get sub_category_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type => throw _privateConstructorUsedError;

  /// Serializes this JobData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobDataCopyWith<JobData> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobDataCopyWith<$Res> {
  factory $JobDataCopyWith(JobData value, $Res Function(JobData) then) =
      _$JobDataCopyWithImpl<$Res, JobData>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? job_type_id,
    @JsonKey(fromJson: _parseSafeString) String? description,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) String? company_name,
    @JsonKey(fromJson: _parseSafeString) String? image,
    @JsonKey(fromJson: _parseSafeString) String? salary_range,
    @JsonKey(fromJson: _parseSafeString) String? category_id,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_id,
    @JsonKey(fromJson: _parseSafeString) String? category_name,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_name,
    @JsonKey(fromJson: _parseSafeString) String? job_type,
  });
}

/// @nodoc
class _$JobDataCopyWithImpl<$Res, $Val extends JobData>
    implements $JobDataCopyWith<$Res> {
  _$JobDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? job_type_id = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? aadhar_no = freezed,
    Object? company_name = freezed,
    Object? image = freezed,
    Object? salary_range = freezed,
    Object? category_id = freezed,
    Object? sub_category_id = freezed,
    Object? category_name = freezed,
    Object? sub_category_name = freezed,
    Object? job_type = freezed,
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
            job_type_id: freezed == job_type_id
                ? _value.job_type_id
                : job_type_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            aadhar_no: freezed == aadhar_no
                ? _value.aadhar_no
                : aadhar_no // ignore: cast_nullable_to_non_nullable
                      as String?,
            company_name: freezed == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            salary_range: freezed == salary_range
                ? _value.salary_range
                : salary_range // ignore: cast_nullable_to_non_nullable
                      as String?,
            category_id: freezed == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            sub_category_id: freezed == sub_category_id
                ? _value.sub_category_id
                : sub_category_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            category_name: freezed == category_name
                ? _value.category_name
                : category_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            sub_category_name: freezed == sub_category_name
                ? _value.sub_category_name
                : sub_category_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_type: freezed == job_type
                ? _value.job_type
                : job_type // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobDataImplCopyWith<$Res> implements $JobDataCopyWith<$Res> {
  factory _$$JobDataImplCopyWith(
    _$JobDataImpl value,
    $Res Function(_$JobDataImpl) then,
  ) = __$$JobDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? job_type_id,
    @JsonKey(fromJson: _parseSafeString) String? description,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) String? company_name,
    @JsonKey(fromJson: _parseSafeString) String? image,
    @JsonKey(fromJson: _parseSafeString) String? salary_range,
    @JsonKey(fromJson: _parseSafeString) String? category_id,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_id,
    @JsonKey(fromJson: _parseSafeString) String? category_name,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_name,
    @JsonKey(fromJson: _parseSafeString) String? job_type,
  });
}

/// @nodoc
class __$$JobDataImplCopyWithImpl<$Res>
    extends _$JobDataCopyWithImpl<$Res, _$JobDataImpl>
    implements _$$JobDataImplCopyWith<$Res> {
  __$$JobDataImplCopyWithImpl(
    _$JobDataImpl _value,
    $Res Function(_$JobDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? job_type_id = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? aadhar_no = freezed,
    Object? company_name = freezed,
    Object? image = freezed,
    Object? salary_range = freezed,
    Object? category_id = freezed,
    Object? sub_category_id = freezed,
    Object? category_name = freezed,
    Object? sub_category_name = freezed,
    Object? job_type = freezed,
  }) {
    return _then(
      _$JobDataImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_type_id: freezed == job_type_id
            ? _value.job_type_id
            : job_type_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        aadhar_no: freezed == aadhar_no
            ? _value.aadhar_no
            : aadhar_no // ignore: cast_nullable_to_non_nullable
                  as String?,
        company_name: freezed == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        salary_range: freezed == salary_range
            ? _value.salary_range
            : salary_range // ignore: cast_nullable_to_non_nullable
                  as String?,
        category_id: freezed == category_id
            ? _value.category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        sub_category_id: freezed == sub_category_id
            ? _value.sub_category_id
            : sub_category_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        category_name: freezed == category_name
            ? _value.category_name
            : category_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        sub_category_name: freezed == sub_category_name
            ? _value.sub_category_name
            : sub_category_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_type: freezed == job_type
            ? _value.job_type
            : job_type // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobDataImpl implements _JobData {
  const _$JobDataImpl({
    @JsonKey(fromJson: _parseSafeString) this.id,
    @JsonKey(fromJson: _parseSafeString) this.title,
    @JsonKey(fromJson: _parseSafeString) this.job_type_id,
    @JsonKey(fromJson: _parseSafeString) this.description,
    @JsonKey(fromJson: _parseSafeString) this.location,
    @JsonKey(fromJson: _parseSafeString) this.aadhar_no,
    @JsonKey(fromJson: _parseSafeString) this.company_name,
    @JsonKey(fromJson: _parseSafeString) this.image,
    @JsonKey(fromJson: _parseSafeString) this.salary_range,
    @JsonKey(fromJson: _parseSafeString) this.category_id,
    @JsonKey(fromJson: _parseSafeString) this.sub_category_id,
    @JsonKey(fromJson: _parseSafeString) this.category_name,
    @JsonKey(fromJson: _parseSafeString) this.sub_category_name,
    @JsonKey(fromJson: _parseSafeString) this.job_type,
  });

  factory _$JobDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobDataImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? title;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_type_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? description;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? location;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? aadhar_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? company_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? salary_range;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? category_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? sub_category_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? category_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? sub_category_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_type;

  @override
  String toString() {
    return 'JobData(id: $id, title: $title, job_type_id: $job_type_id, description: $description, location: $location, aadhar_no: $aadhar_no, company_name: $company_name, image: $image, salary_range: $salary_range, category_id: $category_id, sub_category_id: $sub_category_id, category_name: $category_name, sub_category_name: $sub_category_name, job_type: $job_type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.job_type_id, job_type_id) ||
                other.job_type_id == job_type_id) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.aadhar_no, aadhar_no) ||
                other.aadhar_no == aadhar_no) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.salary_range, salary_range) ||
                other.salary_range == salary_range) &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.sub_category_id, sub_category_id) ||
                other.sub_category_id == sub_category_id) &&
            (identical(other.category_name, category_name) ||
                other.category_name == category_name) &&
            (identical(other.sub_category_name, sub_category_name) ||
                other.sub_category_name == sub_category_name) &&
            (identical(other.job_type, job_type) ||
                other.job_type == job_type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    job_type_id,
    description,
    location,
    aadhar_no,
    company_name,
    image,
    salary_range,
    category_id,
    sub_category_id,
    category_name,
    sub_category_name,
    job_type,
  );

  /// Create a copy of JobData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobDataImplCopyWith<_$JobDataImpl> get copyWith =>
      __$$JobDataImplCopyWithImpl<_$JobDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JobDataImplToJson(this);
  }
}

abstract class _JobData implements JobData {
  const factory _JobData({
    @JsonKey(fromJson: _parseSafeString) final String? id,
    @JsonKey(fromJson: _parseSafeString) final String? title,
    @JsonKey(fromJson: _parseSafeString) final String? job_type_id,
    @JsonKey(fromJson: _parseSafeString) final String? description,
    @JsonKey(fromJson: _parseSafeString) final String? location,
    @JsonKey(fromJson: _parseSafeString) final String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) final String? company_name,
    @JsonKey(fromJson: _parseSafeString) final String? image,
    @JsonKey(fromJson: _parseSafeString) final String? salary_range,
    @JsonKey(fromJson: _parseSafeString) final String? category_id,
    @JsonKey(fromJson: _parseSafeString) final String? sub_category_id,
    @JsonKey(fromJson: _parseSafeString) final String? category_name,
    @JsonKey(fromJson: _parseSafeString) final String? sub_category_name,
    @JsonKey(fromJson: _parseSafeString) final String? job_type,
  }) = _$JobDataImpl;

  factory _JobData.fromJson(Map<String, dynamic> json) = _$JobDataImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get title;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get description;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get location;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get aadhar_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get company_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_range;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get category_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get sub_category_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get category_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get sub_category_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type;

  /// Create a copy of JobData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobDataImplCopyWith<_$JobDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobListResponse _$JobListResponseFromJson(Map<String, dynamic> json) {
  return _JobListResponse.fromJson(json);
}

/// @nodoc
mixin _$JobListResponse {
  @JsonKey(fromJson: _parseSafeInt)
  int? get code => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get status => throw _privateConstructorUsedError;
  List<Job> get data => throw _privateConstructorUsedError;
  List<Category> get categories => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this JobListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JobListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JobListResponseCopyWith<JobListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JobListResponseCopyWith<$Res> {
  factory $JobListResponseCopyWith(
    JobListResponse value,
    $Res Function(JobListResponse) then,
  ) = _$JobListResponseCopyWithImpl<$Res, JobListResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    List<Job> data,
    List<Category> categories,
    @JsonKey(fromJson: _parseSafeString) String? message,
  });
}

/// @nodoc
class _$JobListResponseCopyWithImpl<$Res, $Val extends JobListResponse>
    implements $JobListResponseCopyWith<$Res> {
  _$JobListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JobListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? data = null,
    Object? categories = null,
    Object? message = freezed,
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
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<Job>,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<Category>,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JobListResponseImplCopyWith<$Res>
    implements $JobListResponseCopyWith<$Res> {
  factory _$$JobListResponseImplCopyWith(
    _$JobListResponseImpl value,
    $Res Function(_$JobListResponseImpl) then,
  ) = __$$JobListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    List<Job> data,
    List<Category> categories,
    @JsonKey(fromJson: _parseSafeString) String? message,
  });
}

/// @nodoc
class __$$JobListResponseImplCopyWithImpl<$Res>
    extends _$JobListResponseCopyWithImpl<$Res, _$JobListResponseImpl>
    implements _$$JobListResponseImplCopyWith<$Res> {
  __$$JobListResponseImplCopyWithImpl(
    _$JobListResponseImpl _value,
    $Res Function(_$JobListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JobListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? data = null,
    Object? categories = null,
    Object? message = freezed,
  }) {
    return _then(
      _$JobListResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<Job>,
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<Category>,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobListResponseImpl implements _JobListResponse {
  const _$JobListResponseImpl({
    @JsonKey(fromJson: _parseSafeInt) this.code,
    @JsonKey(fromJson: _parseSafeString) this.status,
    final List<Job> data = const [],
    final List<Category> categories = const [],
    @JsonKey(fromJson: _parseSafeString) this.message,
  }) : _data = data,
       _categories = categories;

  factory _$JobListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobListResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? code;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? status;
  final List<Job> _data;
  @override
  @JsonKey()
  List<Job> get data {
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
  @JsonKey(fromJson: _parseSafeString)
  final String? message;

  @override
  String toString() {
    return 'JobListResponse(code: $code, status: $status, data: $data, categories: $categories, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobListResponseImpl &&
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

  /// Create a copy of JobListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JobListResponseImplCopyWith<_$JobListResponseImpl> get copyWith =>
      __$$JobListResponseImplCopyWithImpl<_$JobListResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$JobListResponseImplToJson(this);
  }
}

abstract class _JobListResponse implements JobListResponse {
  const factory _JobListResponse({
    @JsonKey(fromJson: _parseSafeInt) final int? code,
    @JsonKey(fromJson: _parseSafeString) final String? status,
    final List<Job> data,
    final List<Category> categories,
    @JsonKey(fromJson: _parseSafeString) final String? message,
  }) = _$JobListResponseImpl;

  factory _JobListResponse.fromJson(Map<String, dynamic> json) =
      _$JobListResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get code;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get status;
  @override
  List<Job> get data;
  @override
  List<Category> get categories;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get message;

  /// Create a copy of JobListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobListResponseImplCopyWith<_$JobListResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Job _$JobFromJson(Map<String, dynamic> json) {
  return _Job.fromJson(json);
}

/// @nodoc
mixin _$Job {
  @JsonKey(fromJson: _parseSafeString)
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get user_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get user_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get profile_image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get save_job_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get employer_select_status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get created_at => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get created_date => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get aadhar_no => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get mobile_no => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get company_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get cin_no => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get gender => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get skill => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get education => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get experience => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get user_profile_image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_range => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get salary_range_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get salary => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get salary_type_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_type => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get key_responsibilities => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get qualification => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get company_description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get main_category_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get apply_status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeNullableBool)
  bool? get save_status => throw _privateConstructorUsedError; // var Boolean? in Kotlin — nullable + mutable UI state
  @JsonKey(fromJson: _parseSafeString)
  String? get job_request_status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_request_date => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get jab_request_id => throw _privateConstructorUsedError; // typo preserved from Kotlin
  @JsonKey(fromJson: _parseSafeString)
  String? get job_expiry_date => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get state_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get district_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get gender_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get education_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get main_category_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_role_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_role => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get state_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get district_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get save_date => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get apply_date => throw _privateConstructorUsedError;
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
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(fromJson: _parseSafeString) String? user_id,
    @JsonKey(fromJson: _parseSafeString) String? user_name,
    @JsonKey(fromJson: _parseSafeString) String? name,
    @JsonKey(fromJson: _parseSafeString) String? profile_image,
    @JsonKey(fromJson: _parseSafeString) String? save_job_id,
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? description,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? employer_select_status,
    @JsonKey(fromJson: _parseSafeString) String? created_at,
    @JsonKey(fromJson: _parseSafeString) String? created_date,
    @JsonKey(fromJson: _parseSafeString) String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) String? mobile_no,
    @JsonKey(fromJson: _parseSafeString) String? company_name,
    @JsonKey(fromJson: _parseSafeString) String? cin_no,
    @JsonKey(fromJson: _parseSafeString) String? gender,
    @JsonKey(fromJson: _parseSafeString) String? skill,
    @JsonKey(fromJson: _parseSafeString) String? education,
    @JsonKey(fromJson: _parseSafeString) String? experience,
    @JsonKey(fromJson: _parseSafeString) String? image,
    @JsonKey(fromJson: _parseSafeString) String? user_profile_image,
    @JsonKey(fromJson: _parseSafeString) String? salary_range,
    @JsonKey(fromJson: _parseSafeInt) int? salary_range_id,
    @JsonKey(fromJson: _parseSafeString) String? salary,
    @JsonKey(fromJson: _parseSafeString) String? salary_amount,
    @JsonKey(fromJson: _parseSafeInt) int? salary_type_id,
    @JsonKey(fromJson: _parseSafeString) String? salary_type,
    @JsonKey(fromJson: _parseSafeString) String? key_responsibilities,
    @JsonKey(fromJson: _parseSafeString) String? qualification,
    @JsonKey(fromJson: _parseSafeString) String? company_description,
    @JsonKey(fromJson: _parseSafeString) String? main_category_name,
    @JsonKey(fromJson: _parseSafeString) String? apply_status,
    @JsonKey(fromJson: _parseSafeNullableBool) bool? save_status,
    @JsonKey(fromJson: _parseSafeString) String? job_request_status,
    @JsonKey(fromJson: _parseSafeString) String? job_request_date,
    @JsonKey(fromJson: _parseSafeString) String? jab_request_id,
    @JsonKey(fromJson: _parseSafeString) String? job_expiry_date,
    @JsonKey(fromJson: _parseSafeString) String? job_id,
    @JsonKey(fromJson: _parseSafeInt) int? state_id,
    @JsonKey(fromJson: _parseSafeInt) int? district_id,
    @JsonKey(fromJson: _parseSafeInt) int? gender_id,
    @JsonKey(fromJson: _parseSafeInt) int? education_id,
    @JsonKey(fromJson: _parseSafeString) String? main_category_id,
    @JsonKey(fromJson: _parseSafeString) String? job_role_id,
    @JsonKey(fromJson: _parseSafeString) String? job_role,
    @JsonKey(fromJson: _parseSafeString) String? state_name,
    @JsonKey(fromJson: _parseSafeString) String? district_name,
    @JsonKey(fromJson: _parseSafeString) String? save_date,
    @JsonKey(fromJson: _parseSafeString) String? apply_date,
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
    Object? id = freezed,
    Object? user_id = freezed,
    Object? user_name = freezed,
    Object? name = freezed,
    Object? profile_image = freezed,
    Object? save_job_id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? employer_select_status = freezed,
    Object? created_at = freezed,
    Object? created_date = freezed,
    Object? aadhar_no = freezed,
    Object? mobile_no = freezed,
    Object? company_name = freezed,
    Object? cin_no = freezed,
    Object? gender = freezed,
    Object? skill = freezed,
    Object? education = freezed,
    Object? experience = freezed,
    Object? image = freezed,
    Object? user_profile_image = freezed,
    Object? salary_range = freezed,
    Object? salary_range_id = freezed,
    Object? salary = freezed,
    Object? salary_amount = freezed,
    Object? salary_type_id = freezed,
    Object? salary_type = freezed,
    Object? key_responsibilities = freezed,
    Object? qualification = freezed,
    Object? company_description = freezed,
    Object? main_category_name = freezed,
    Object? apply_status = freezed,
    Object? save_status = freezed,
    Object? job_request_status = freezed,
    Object? job_request_date = freezed,
    Object? jab_request_id = freezed,
    Object? job_expiry_date = freezed,
    Object? job_id = freezed,
    Object? state_id = freezed,
    Object? district_id = freezed,
    Object? gender_id = freezed,
    Object? education_id = freezed,
    Object? main_category_id = freezed,
    Object? job_role_id = freezed,
    Object? job_role = freezed,
    Object? state_name = freezed,
    Object? district_name = freezed,
    Object? save_date = freezed,
    Object? apply_date = freezed,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            user_id: freezed == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            user_name: freezed == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            profile_image: freezed == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String?,
            save_job_id: freezed == save_job_id
                ? _value.save_job_id
                : save_job_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            employer_select_status: freezed == employer_select_status
                ? _value.employer_select_status
                : employer_select_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            created_at: freezed == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String?,
            created_date: freezed == created_date
                ? _value.created_date
                : created_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            aadhar_no: freezed == aadhar_no
                ? _value.aadhar_no
                : aadhar_no // ignore: cast_nullable_to_non_nullable
                      as String?,
            mobile_no: freezed == mobile_no
                ? _value.mobile_no
                : mobile_no // ignore: cast_nullable_to_non_nullable
                      as String?,
            company_name: freezed == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            cin_no: freezed == cin_no
                ? _value.cin_no
                : cin_no // ignore: cast_nullable_to_non_nullable
                      as String?,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String?,
            skill: freezed == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String?,
            education: freezed == education
                ? _value.education
                : education // ignore: cast_nullable_to_non_nullable
                      as String?,
            experience: freezed == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            user_profile_image: freezed == user_profile_image
                ? _value.user_profile_image
                : user_profile_image // ignore: cast_nullable_to_non_nullable
                      as String?,
            salary_range: freezed == salary_range
                ? _value.salary_range
                : salary_range // ignore: cast_nullable_to_non_nullable
                      as String?,
            salary_range_id: freezed == salary_range_id
                ? _value.salary_range_id
                : salary_range_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            salary: freezed == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String?,
            salary_amount: freezed == salary_amount
                ? _value.salary_amount
                : salary_amount // ignore: cast_nullable_to_non_nullable
                      as String?,
            salary_type_id: freezed == salary_type_id
                ? _value.salary_type_id
                : salary_type_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            salary_type: freezed == salary_type
                ? _value.salary_type
                : salary_type // ignore: cast_nullable_to_non_nullable
                      as String?,
            key_responsibilities: freezed == key_responsibilities
                ? _value.key_responsibilities
                : key_responsibilities // ignore: cast_nullable_to_non_nullable
                      as String?,
            qualification: freezed == qualification
                ? _value.qualification
                : qualification // ignore: cast_nullable_to_non_nullable
                      as String?,
            company_description: freezed == company_description
                ? _value.company_description
                : company_description // ignore: cast_nullable_to_non_nullable
                      as String?,
            main_category_name: freezed == main_category_name
                ? _value.main_category_name
                : main_category_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            apply_status: freezed == apply_status
                ? _value.apply_status
                : apply_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            save_status: freezed == save_status
                ? _value.save_status
                : save_status // ignore: cast_nullable_to_non_nullable
                      as bool?,
            job_request_status: freezed == job_request_status
                ? _value.job_request_status
                : job_request_status // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_request_date: freezed == job_request_date
                ? _value.job_request_date
                : job_request_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            jab_request_id: freezed == jab_request_id
                ? _value.jab_request_id
                : jab_request_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_expiry_date: freezed == job_expiry_date
                ? _value.job_expiry_date
                : job_expiry_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_id: freezed == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            state_id: freezed == state_id
                ? _value.state_id
                : state_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            district_id: freezed == district_id
                ? _value.district_id
                : district_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            gender_id: freezed == gender_id
                ? _value.gender_id
                : gender_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            education_id: freezed == education_id
                ? _value.education_id
                : education_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            main_category_id: freezed == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_role_id: freezed == job_role_id
                ? _value.job_role_id
                : job_role_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_role: freezed == job_role
                ? _value.job_role
                : job_role // ignore: cast_nullable_to_non_nullable
                      as String?,
            state_name: freezed == state_name
                ? _value.state_name
                : state_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            district_name: freezed == district_name
                ? _value.district_name
                : district_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            save_date: freezed == save_date
                ? _value.save_date
                : save_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            apply_date: freezed == apply_date
                ? _value.apply_date
                : apply_date // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(fromJson: _parseSafeString) String? user_id,
    @JsonKey(fromJson: _parseSafeString) String? user_name,
    @JsonKey(fromJson: _parseSafeString) String? name,
    @JsonKey(fromJson: _parseSafeString) String? profile_image,
    @JsonKey(fromJson: _parseSafeString) String? save_job_id,
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? description,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? employer_select_status,
    @JsonKey(fromJson: _parseSafeString) String? created_at,
    @JsonKey(fromJson: _parseSafeString) String? created_date,
    @JsonKey(fromJson: _parseSafeString) String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) String? mobile_no,
    @JsonKey(fromJson: _parseSafeString) String? company_name,
    @JsonKey(fromJson: _parseSafeString) String? cin_no,
    @JsonKey(fromJson: _parseSafeString) String? gender,
    @JsonKey(fromJson: _parseSafeString) String? skill,
    @JsonKey(fromJson: _parseSafeString) String? education,
    @JsonKey(fromJson: _parseSafeString) String? experience,
    @JsonKey(fromJson: _parseSafeString) String? image,
    @JsonKey(fromJson: _parseSafeString) String? user_profile_image,
    @JsonKey(fromJson: _parseSafeString) String? salary_range,
    @JsonKey(fromJson: _parseSafeInt) int? salary_range_id,
    @JsonKey(fromJson: _parseSafeString) String? salary,
    @JsonKey(fromJson: _parseSafeString) String? salary_amount,
    @JsonKey(fromJson: _parseSafeInt) int? salary_type_id,
    @JsonKey(fromJson: _parseSafeString) String? salary_type,
    @JsonKey(fromJson: _parseSafeString) String? key_responsibilities,
    @JsonKey(fromJson: _parseSafeString) String? qualification,
    @JsonKey(fromJson: _parseSafeString) String? company_description,
    @JsonKey(fromJson: _parseSafeString) String? main_category_name,
    @JsonKey(fromJson: _parseSafeString) String? apply_status,
    @JsonKey(fromJson: _parseSafeNullableBool) bool? save_status,
    @JsonKey(fromJson: _parseSafeString) String? job_request_status,
    @JsonKey(fromJson: _parseSafeString) String? job_request_date,
    @JsonKey(fromJson: _parseSafeString) String? jab_request_id,
    @JsonKey(fromJson: _parseSafeString) String? job_expiry_date,
    @JsonKey(fromJson: _parseSafeString) String? job_id,
    @JsonKey(fromJson: _parseSafeInt) int? state_id,
    @JsonKey(fromJson: _parseSafeInt) int? district_id,
    @JsonKey(fromJson: _parseSafeInt) int? gender_id,
    @JsonKey(fromJson: _parseSafeInt) int? education_id,
    @JsonKey(fromJson: _parseSafeString) String? main_category_id,
    @JsonKey(fromJson: _parseSafeString) String? job_role_id,
    @JsonKey(fromJson: _parseSafeString) String? job_role,
    @JsonKey(fromJson: _parseSafeString) String? state_name,
    @JsonKey(fromJson: _parseSafeString) String? district_name,
    @JsonKey(fromJson: _parseSafeString) String? save_date,
    @JsonKey(fromJson: _parseSafeString) String? apply_date,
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
    Object? id = freezed,
    Object? user_id = freezed,
    Object? user_name = freezed,
    Object? name = freezed,
    Object? profile_image = freezed,
    Object? save_job_id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? employer_select_status = freezed,
    Object? created_at = freezed,
    Object? created_date = freezed,
    Object? aadhar_no = freezed,
    Object? mobile_no = freezed,
    Object? company_name = freezed,
    Object? cin_no = freezed,
    Object? gender = freezed,
    Object? skill = freezed,
    Object? education = freezed,
    Object? experience = freezed,
    Object? image = freezed,
    Object? user_profile_image = freezed,
    Object? salary_range = freezed,
    Object? salary_range_id = freezed,
    Object? salary = freezed,
    Object? salary_amount = freezed,
    Object? salary_type_id = freezed,
    Object? salary_type = freezed,
    Object? key_responsibilities = freezed,
    Object? qualification = freezed,
    Object? company_description = freezed,
    Object? main_category_name = freezed,
    Object? apply_status = freezed,
    Object? save_status = freezed,
    Object? job_request_status = freezed,
    Object? job_request_date = freezed,
    Object? jab_request_id = freezed,
    Object? job_expiry_date = freezed,
    Object? job_id = freezed,
    Object? state_id = freezed,
    Object? district_id = freezed,
    Object? gender_id = freezed,
    Object? education_id = freezed,
    Object? main_category_id = freezed,
    Object? job_role_id = freezed,
    Object? job_role = freezed,
    Object? state_name = freezed,
    Object? district_name = freezed,
    Object? save_date = freezed,
    Object? apply_date = freezed,
    Object? job_types = null,
    Object? categories = null,
    Object? sub_categories = null,
  }) {
    return _then(
      _$JobImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        user_id: freezed == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        user_name: freezed == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        profile_image: freezed == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String?,
        save_job_id: freezed == save_job_id
            ? _value.save_job_id
            : save_job_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        employer_select_status: freezed == employer_select_status
            ? _value.employer_select_status
            : employer_select_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        created_at: freezed == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String?,
        created_date: freezed == created_date
            ? _value.created_date
            : created_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        aadhar_no: freezed == aadhar_no
            ? _value.aadhar_no
            : aadhar_no // ignore: cast_nullable_to_non_nullable
                  as String?,
        mobile_no: freezed == mobile_no
            ? _value.mobile_no
            : mobile_no // ignore: cast_nullable_to_non_nullable
                  as String?,
        company_name: freezed == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        cin_no: freezed == cin_no
            ? _value.cin_no
            : cin_no // ignore: cast_nullable_to_non_nullable
                  as String?,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String?,
        skill: freezed == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String?,
        education: freezed == education
            ? _value.education
            : education // ignore: cast_nullable_to_non_nullable
                  as String?,
        experience: freezed == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        user_profile_image: freezed == user_profile_image
            ? _value.user_profile_image
            : user_profile_image // ignore: cast_nullable_to_non_nullable
                  as String?,
        salary_range: freezed == salary_range
            ? _value.salary_range
            : salary_range // ignore: cast_nullable_to_non_nullable
                  as String?,
        salary_range_id: freezed == salary_range_id
            ? _value.salary_range_id
            : salary_range_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        salary: freezed == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String?,
        salary_amount: freezed == salary_amount
            ? _value.salary_amount
            : salary_amount // ignore: cast_nullable_to_non_nullable
                  as String?,
        salary_type_id: freezed == salary_type_id
            ? _value.salary_type_id
            : salary_type_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        salary_type: freezed == salary_type
            ? _value.salary_type
            : salary_type // ignore: cast_nullable_to_non_nullable
                  as String?,
        key_responsibilities: freezed == key_responsibilities
            ? _value.key_responsibilities
            : key_responsibilities // ignore: cast_nullable_to_non_nullable
                  as String?,
        qualification: freezed == qualification
            ? _value.qualification
            : qualification // ignore: cast_nullable_to_non_nullable
                  as String?,
        company_description: freezed == company_description
            ? _value.company_description
            : company_description // ignore: cast_nullable_to_non_nullable
                  as String?,
        main_category_name: freezed == main_category_name
            ? _value.main_category_name
            : main_category_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        apply_status: freezed == apply_status
            ? _value.apply_status
            : apply_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        save_status: freezed == save_status
            ? _value.save_status
            : save_status // ignore: cast_nullable_to_non_nullable
                  as bool?,
        job_request_status: freezed == job_request_status
            ? _value.job_request_status
            : job_request_status // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_request_date: freezed == job_request_date
            ? _value.job_request_date
            : job_request_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        jab_request_id: freezed == jab_request_id
            ? _value.jab_request_id
            : jab_request_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_expiry_date: freezed == job_expiry_date
            ? _value.job_expiry_date
            : job_expiry_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_id: freezed == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        state_id: freezed == state_id
            ? _value.state_id
            : state_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        district_id: freezed == district_id
            ? _value.district_id
            : district_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        gender_id: freezed == gender_id
            ? _value.gender_id
            : gender_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        education_id: freezed == education_id
            ? _value.education_id
            : education_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        main_category_id: freezed == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_role_id: freezed == job_role_id
            ? _value.job_role_id
            : job_role_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_role: freezed == job_role
            ? _value.job_role
            : job_role // ignore: cast_nullable_to_non_nullable
                  as String?,
        state_name: freezed == state_name
            ? _value.state_name
            : state_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        district_name: freezed == district_name
            ? _value.district_name
            : district_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        save_date: freezed == save_date
            ? _value.save_date
            : save_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        apply_date: freezed == apply_date
            ? _value.apply_date
            : apply_date // ignore: cast_nullable_to_non_nullable
                  as String?,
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
    @JsonKey(fromJson: _parseSafeString) this.id,
    @JsonKey(fromJson: _parseSafeString) this.user_id,
    @JsonKey(fromJson: _parseSafeString) this.user_name,
    @JsonKey(fromJson: _parseSafeString) this.name,
    @JsonKey(fromJson: _parseSafeString) this.profile_image,
    @JsonKey(fromJson: _parseSafeString) this.save_job_id,
    @JsonKey(fromJson: _parseSafeString) this.title,
    @JsonKey(fromJson: _parseSafeString) this.description,
    @JsonKey(fromJson: _parseSafeString) this.location,
    @JsonKey(fromJson: _parseSafeString) this.employer_select_status,
    @JsonKey(fromJson: _parseSafeString) this.created_at,
    @JsonKey(fromJson: _parseSafeString) this.created_date,
    @JsonKey(fromJson: _parseSafeString) this.aadhar_no,
    @JsonKey(fromJson: _parseSafeString) this.mobile_no,
    @JsonKey(fromJson: _parseSafeString) this.company_name,
    @JsonKey(fromJson: _parseSafeString) this.cin_no,
    @JsonKey(fromJson: _parseSafeString) this.gender,
    @JsonKey(fromJson: _parseSafeString) this.skill,
    @JsonKey(fromJson: _parseSafeString) this.education,
    @JsonKey(fromJson: _parseSafeString) this.experience,
    @JsonKey(fromJson: _parseSafeString) this.image,
    @JsonKey(fromJson: _parseSafeString) this.user_profile_image,
    @JsonKey(fromJson: _parseSafeString) this.salary_range,
    @JsonKey(fromJson: _parseSafeInt) this.salary_range_id,
    @JsonKey(fromJson: _parseSafeString) this.salary,
    @JsonKey(fromJson: _parseSafeString) this.salary_amount,
    @JsonKey(fromJson: _parseSafeInt) this.salary_type_id,
    @JsonKey(fromJson: _parseSafeString) this.salary_type,
    @JsonKey(fromJson: _parseSafeString) this.key_responsibilities,
    @JsonKey(fromJson: _parseSafeString) this.qualification,
    @JsonKey(fromJson: _parseSafeString) this.company_description,
    @JsonKey(fromJson: _parseSafeString) this.main_category_name,
    @JsonKey(fromJson: _parseSafeString) this.apply_status,
    @JsonKey(fromJson: _parseSafeNullableBool) this.save_status,
    @JsonKey(fromJson: _parseSafeString) this.job_request_status,
    @JsonKey(fromJson: _parseSafeString) this.job_request_date,
    @JsonKey(fromJson: _parseSafeString) this.jab_request_id,
    @JsonKey(fromJson: _parseSafeString) this.job_expiry_date,
    @JsonKey(fromJson: _parseSafeString) this.job_id,
    @JsonKey(fromJson: _parseSafeInt) this.state_id,
    @JsonKey(fromJson: _parseSafeInt) this.district_id,
    @JsonKey(fromJson: _parseSafeInt) this.gender_id,
    @JsonKey(fromJson: _parseSafeInt) this.education_id,
    @JsonKey(fromJson: _parseSafeString) this.main_category_id,
    @JsonKey(fromJson: _parseSafeString) this.job_role_id,
    @JsonKey(fromJson: _parseSafeString) this.job_role,
    @JsonKey(fromJson: _parseSafeString) this.state_name,
    @JsonKey(fromJson: _parseSafeString) this.district_name,
    @JsonKey(fromJson: _parseSafeString) this.save_date,
    @JsonKey(fromJson: _parseSafeString) this.apply_date,
    final List<JobType> job_types = const [],
    final List<Category> categories = const [],
    final List<SubCategory> sub_categories = const [],
  }) : _job_types = job_types,
       _categories = categories,
       _sub_categories = sub_categories;

  factory _$JobImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? user_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? user_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? profile_image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? save_job_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? title;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? description;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? location;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? employer_select_status;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? created_at;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? created_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? aadhar_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? mobile_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? company_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? cin_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? gender;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? skill;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? education;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? experience;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? user_profile_image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? salary_range;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? salary_range_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? salary;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? salary_amount;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? salary_type_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? salary_type;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? key_responsibilities;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? qualification;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? company_description;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? main_category_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? apply_status;
  @override
  @JsonKey(fromJson: _parseSafeNullableBool)
  final bool? save_status;
  // var Boolean? in Kotlin — nullable + mutable UI state
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_request_status;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_request_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? jab_request_id;
  // typo preserved from Kotlin
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_expiry_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? state_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? district_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? gender_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? education_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? main_category_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_role_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_role;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? state_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? district_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? save_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? apply_date;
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
    return 'Job(id: $id, user_id: $user_id, user_name: $user_name, name: $name, profile_image: $profile_image, save_job_id: $save_job_id, title: $title, description: $description, location: $location, employer_select_status: $employer_select_status, created_at: $created_at, created_date: $created_date, aadhar_no: $aadhar_no, mobile_no: $mobile_no, company_name: $company_name, cin_no: $cin_no, gender: $gender, skill: $skill, education: $education, experience: $experience, image: $image, user_profile_image: $user_profile_image, salary_range: $salary_range, salary_range_id: $salary_range_id, salary: $salary, salary_amount: $salary_amount, salary_type_id: $salary_type_id, salary_type: $salary_type, key_responsibilities: $key_responsibilities, qualification: $qualification, company_description: $company_description, main_category_name: $main_category_name, apply_status: $apply_status, save_status: $save_status, job_request_status: $job_request_status, job_request_date: $job_request_date, jab_request_id: $jab_request_id, job_expiry_date: $job_expiry_date, job_id: $job_id, state_id: $state_id, district_id: $district_id, gender_id: $gender_id, education_id: $education_id, main_category_id: $main_category_id, job_role_id: $job_role_id, job_role: $job_role, state_name: $state_name, district_name: $district_name, save_date: $save_date, apply_date: $apply_date, job_types: $job_types, categories: $categories, sub_categories: $sub_categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobImpl &&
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
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.created_date, created_date) ||
                other.created_date == created_date) &&
            (identical(other.aadhar_no, aadhar_no) ||
                other.aadhar_no == aadhar_no) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.cin_no, cin_no) || other.cin_no == cin_no) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.education, education) ||
                other.education == education) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.user_profile_image, user_profile_image) ||
                other.user_profile_image == user_profile_image) &&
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
            (identical(other.job_role_id, job_role_id) ||
                other.job_role_id == job_role_id) &&
            (identical(other.job_role, job_role) ||
                other.job_role == job_role) &&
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
    created_at,
    created_date,
    aadhar_no,
    mobile_no,
    company_name,
    cin_no,
    gender,
    skill,
    education,
    experience,
    image,
    user_profile_image,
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
    job_role_id,
    job_role,
    state_name,
    district_name,
    save_date,
    apply_date,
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
    @JsonKey(fromJson: _parseSafeString) final String? id,
    @JsonKey(fromJson: _parseSafeString) final String? user_id,
    @JsonKey(fromJson: _parseSafeString) final String? user_name,
    @JsonKey(fromJson: _parseSafeString) final String? name,
    @JsonKey(fromJson: _parseSafeString) final String? profile_image,
    @JsonKey(fromJson: _parseSafeString) final String? save_job_id,
    @JsonKey(fromJson: _parseSafeString) final String? title,
    @JsonKey(fromJson: _parseSafeString) final String? description,
    @JsonKey(fromJson: _parseSafeString) final String? location,
    @JsonKey(fromJson: _parseSafeString) final String? employer_select_status,
    @JsonKey(fromJson: _parseSafeString) final String? created_at,
    @JsonKey(fromJson: _parseSafeString) final String? created_date,
    @JsonKey(fromJson: _parseSafeString) final String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) final String? mobile_no,
    @JsonKey(fromJson: _parseSafeString) final String? company_name,
    @JsonKey(fromJson: _parseSafeString) final String? cin_no,
    @JsonKey(fromJson: _parseSafeString) final String? gender,
    @JsonKey(fromJson: _parseSafeString) final String? skill,
    @JsonKey(fromJson: _parseSafeString) final String? education,
    @JsonKey(fromJson: _parseSafeString) final String? experience,
    @JsonKey(fromJson: _parseSafeString) final String? image,
    @JsonKey(fromJson: _parseSafeString) final String? user_profile_image,
    @JsonKey(fromJson: _parseSafeString) final String? salary_range,
    @JsonKey(fromJson: _parseSafeInt) final int? salary_range_id,
    @JsonKey(fromJson: _parseSafeString) final String? salary,
    @JsonKey(fromJson: _parseSafeString) final String? salary_amount,
    @JsonKey(fromJson: _parseSafeInt) final int? salary_type_id,
    @JsonKey(fromJson: _parseSafeString) final String? salary_type,
    @JsonKey(fromJson: _parseSafeString) final String? key_responsibilities,
    @JsonKey(fromJson: _parseSafeString) final String? qualification,
    @JsonKey(fromJson: _parseSafeString) final String? company_description,
    @JsonKey(fromJson: _parseSafeString) final String? main_category_name,
    @JsonKey(fromJson: _parseSafeString) final String? apply_status,
    @JsonKey(fromJson: _parseSafeNullableBool) final bool? save_status,
    @JsonKey(fromJson: _parseSafeString) final String? job_request_status,
    @JsonKey(fromJson: _parseSafeString) final String? job_request_date,
    @JsonKey(fromJson: _parseSafeString) final String? jab_request_id,
    @JsonKey(fromJson: _parseSafeString) final String? job_expiry_date,
    @JsonKey(fromJson: _parseSafeString) final String? job_id,
    @JsonKey(fromJson: _parseSafeInt) final int? state_id,
    @JsonKey(fromJson: _parseSafeInt) final int? district_id,
    @JsonKey(fromJson: _parseSafeInt) final int? gender_id,
    @JsonKey(fromJson: _parseSafeInt) final int? education_id,
    @JsonKey(fromJson: _parseSafeString) final String? main_category_id,
    @JsonKey(fromJson: _parseSafeString) final String? job_role_id,
    @JsonKey(fromJson: _parseSafeString) final String? job_role,
    @JsonKey(fromJson: _parseSafeString) final String? state_name,
    @JsonKey(fromJson: _parseSafeString) final String? district_name,
    @JsonKey(fromJson: _parseSafeString) final String? save_date,
    @JsonKey(fromJson: _parseSafeString) final String? apply_date,
    final List<JobType> job_types,
    final List<Category> categories,
    final List<SubCategory> sub_categories,
  }) = _$JobImpl;

  factory _Job.fromJson(Map<String, dynamic> json) = _$JobImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get user_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get user_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get profile_image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get save_job_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get title;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get description;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get location;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get employer_select_status;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get created_at;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get created_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get aadhar_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get mobile_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get company_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get cin_no;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get gender;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get skill;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get education;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get experience;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get user_profile_image;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_range;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get salary_range_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get salary;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_amount;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get salary_type_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get salary_type;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get key_responsibilities;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get qualification;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get company_description;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get main_category_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get apply_status;
  @override
  @JsonKey(fromJson: _parseSafeNullableBool)
  bool? get save_status; // var Boolean? in Kotlin — nullable + mutable UI state
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_request_status;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_request_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get jab_request_id; // typo preserved from Kotlin
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_expiry_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get state_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get district_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get gender_id;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get education_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get main_category_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_role_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_role;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get state_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get district_name;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get save_date;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get apply_date;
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
  @JsonKey(fromJson: _parseSafeInt)
  int? get job_type_ids => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type_names => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _parseSafeInt) int? job_type_ids,
    @JsonKey(fromJson: _parseSafeInt) int? id,
    @JsonKey(fromJson: _parseSafeString) String? job_type_names,
    @JsonKey(fromJson: _parseSafeString) String? job_type,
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
    Object? job_type_ids = freezed,
    Object? id = freezed,
    Object? job_type_names = freezed,
    Object? job_type = freezed,
  }) {
    return _then(
      _value.copyWith(
            job_type_ids: freezed == job_type_ids
                ? _value.job_type_ids
                : job_type_ids // ignore: cast_nullable_to_non_nullable
                      as int?,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            job_type_names: freezed == job_type_names
                ? _value.job_type_names
                : job_type_names // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_type: freezed == job_type
                ? _value.job_type
                : job_type // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    @JsonKey(fromJson: _parseSafeInt) int? job_type_ids,
    @JsonKey(fromJson: _parseSafeInt) int? id,
    @JsonKey(fromJson: _parseSafeString) String? job_type_names,
    @JsonKey(fromJson: _parseSafeString) String? job_type,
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
    Object? job_type_ids = freezed,
    Object? id = freezed,
    Object? job_type_names = freezed,
    Object? job_type = freezed,
  }) {
    return _then(
      _$JobTypeImpl(
        job_type_ids: freezed == job_type_ids
            ? _value.job_type_ids
            : job_type_ids // ignore: cast_nullable_to_non_nullable
                  as int?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        job_type_names: freezed == job_type_names
            ? _value.job_type_names
            : job_type_names // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_type: freezed == job_type
            ? _value.job_type
            : job_type // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JobTypeImpl implements _JobType {
  const _$JobTypeImpl({
    @JsonKey(fromJson: _parseSafeInt) this.job_type_ids,
    @JsonKey(fromJson: _parseSafeInt) this.id,
    @JsonKey(fromJson: _parseSafeString) this.job_type_names,
    @JsonKey(fromJson: _parseSafeString) this.job_type,
  });

  factory _$JobTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobTypeImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? job_type_ids;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_type_names;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_type;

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
    @JsonKey(fromJson: _parseSafeInt) final int? job_type_ids,
    @JsonKey(fromJson: _parseSafeInt) final int? id,
    @JsonKey(fromJson: _parseSafeString) final String? job_type_names,
    @JsonKey(fromJson: _parseSafeString) final String? job_type,
  }) = _$JobTypeImpl;

  factory _JobType.fromJson(Map<String, dynamic> json) = _$JobTypeImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get job_type_ids;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type_names;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_type;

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
  @JsonKey(fromJson: _parseSafeInt)
  int? get category_ids => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get vacancies => throw _privateConstructorUsedError; // var in Kotlin — mutable UI state
  @JsonKey(fromJson: _parseSafeString)
  String? get category_names => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeBool)
  bool get isSelected => throw _privateConstructorUsedError; // var isSelected: Boolean = false
  @JsonKey(fromJson: _parseSafeBool)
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
    @JsonKey(fromJson: _parseSafeInt) int? category_ids,
    @JsonKey(fromJson: _parseSafeInt) int? vacancies,
    @JsonKey(fromJson: _parseSafeString) String? category_names,
    @JsonKey(fromJson: _parseSafeBool) bool isSelected,
    @JsonKey(fromJson: _parseSafeBool) bool category_applied,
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
    Object? category_ids = freezed,
    Object? vacancies = freezed,
    Object? category_names = freezed,
    Object? isSelected = null,
    Object? category_applied = null,
  }) {
    return _then(
      _value.copyWith(
            category_ids: freezed == category_ids
                ? _value.category_ids
                : category_ids // ignore: cast_nullable_to_non_nullable
                      as int?,
            vacancies: freezed == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as int?,
            category_names: freezed == category_names
                ? _value.category_names
                : category_names // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    @JsonKey(fromJson: _parseSafeInt) int? category_ids,
    @JsonKey(fromJson: _parseSafeInt) int? vacancies,
    @JsonKey(fromJson: _parseSafeString) String? category_names,
    @JsonKey(fromJson: _parseSafeBool) bool isSelected,
    @JsonKey(fromJson: _parseSafeBool) bool category_applied,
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
    Object? category_ids = freezed,
    Object? vacancies = freezed,
    Object? category_names = freezed,
    Object? isSelected = null,
    Object? category_applied = null,
  }) {
    return _then(
      _$CategoryImpl(
        category_ids: freezed == category_ids
            ? _value.category_ids
            : category_ids // ignore: cast_nullable_to_non_nullable
                  as int?,
        vacancies: freezed == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as int?,
        category_names: freezed == category_names
            ? _value.category_names
            : category_names // ignore: cast_nullable_to_non_nullable
                  as String?,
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
    @JsonKey(fromJson: _parseSafeInt) this.category_ids,
    @JsonKey(fromJson: _parseSafeInt) this.vacancies,
    @JsonKey(fromJson: _parseSafeString) this.category_names,
    @JsonKey(fromJson: _parseSafeBool) this.isSelected = false,
    @JsonKey(fromJson: _parseSafeBool) this.category_applied = false,
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? category_ids;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? vacancies;
  // var in Kotlin — mutable UI state
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? category_names;
  @override
  @JsonKey(fromJson: _parseSafeBool)
  final bool isSelected;
  // var isSelected: Boolean = false
  @override
  @JsonKey(fromJson: _parseSafeBool)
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
    @JsonKey(fromJson: _parseSafeInt) final int? category_ids,
    @JsonKey(fromJson: _parseSafeInt) final int? vacancies,
    @JsonKey(fromJson: _parseSafeString) final String? category_names,
    @JsonKey(fromJson: _parseSafeBool) final bool isSelected,
    @JsonKey(fromJson: _parseSafeBool) final bool category_applied,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get category_ids;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get vacancies; // var in Kotlin — mutable UI state
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get category_names;
  @override
  @JsonKey(fromJson: _parseSafeBool)
  bool get isSelected; // var isSelected: Boolean = false
  @override
  @JsonKey(fromJson: _parseSafeBool)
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
  @JsonKey(fromJson: _parseSafeInt)
  int? get vacancies => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeInt)
  int? get sub_category_ids => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get sub_category_names => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _parseSafeInt) int? vacancies,
    @JsonKey(fromJson: _parseSafeInt) int? sub_category_ids,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_names,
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
    Object? vacancies = freezed,
    Object? sub_category_ids = freezed,
    Object? sub_category_names = freezed,
  }) {
    return _then(
      _value.copyWith(
            vacancies: freezed == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as int?,
            sub_category_ids: freezed == sub_category_ids
                ? _value.sub_category_ids
                : sub_category_ids // ignore: cast_nullable_to_non_nullable
                      as int?,
            sub_category_names: freezed == sub_category_names
                ? _value.sub_category_names
                : sub_category_names // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    @JsonKey(fromJson: _parseSafeInt) int? vacancies,
    @JsonKey(fromJson: _parseSafeInt) int? sub_category_ids,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_names,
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
    Object? vacancies = freezed,
    Object? sub_category_ids = freezed,
    Object? sub_category_names = freezed,
  }) {
    return _then(
      _$SubCategoryImpl(
        vacancies: freezed == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as int?,
        sub_category_ids: freezed == sub_category_ids
            ? _value.sub_category_ids
            : sub_category_ids // ignore: cast_nullable_to_non_nullable
                  as int?,
        sub_category_names: freezed == sub_category_names
            ? _value.sub_category_names
            : sub_category_names // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCategoryImpl implements _SubCategory {
  const _$SubCategoryImpl({
    @JsonKey(fromJson: _parseSafeInt) this.vacancies,
    @JsonKey(fromJson: _parseSafeInt) this.sub_category_ids,
    @JsonKey(fromJson: _parseSafeString) this.sub_category_names,
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? vacancies;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? sub_category_ids;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? sub_category_names;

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
    @JsonKey(fromJson: _parseSafeInt) final int? vacancies,
    @JsonKey(fromJson: _parseSafeInt) final int? sub_category_ids,
    @JsonKey(fromJson: _parseSafeString) final String? sub_category_names,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get vacancies;
  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get sub_category_ids;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get sub_category_names;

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
  @JsonKey(fromJson: _parseSafeString)
  String? get user_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get job_id => throw _privateConstructorUsedError;
  List<int> get category_id => throw _privateConstructorUsedError;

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
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? user_id,
    @JsonKey(fromJson: _parseSafeString) String? job_id,
    List<int> category_id,
  });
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
    Object? user_id = freezed,
    Object? job_id = freezed,
    Object? category_id = null,
  }) {
    return _then(
      _value.copyWith(
            user_id: freezed == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            job_id: freezed == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as List<int>,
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
  $Res call({
    @JsonKey(fromJson: _parseSafeString) String? user_id,
    @JsonKey(fromJson: _parseSafeString) String? job_id,
    List<int> category_id,
  });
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
    Object? user_id = freezed,
    Object? job_id = freezed,
    Object? category_id = null,
  }) {
    return _then(
      _$ApplyVacancyRequestImpl(
        user_id: freezed == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        job_id: freezed == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        category_id: null == category_id
            ? _value._category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as List<int>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplyVacancyRequestImpl implements _ApplyVacancyRequest {
  const _$ApplyVacancyRequestImpl({
    @JsonKey(fromJson: _parseSafeString) this.user_id,
    @JsonKey(fromJson: _parseSafeString) this.job_id,
    final List<int> category_id = const [],
  }) : _category_id = category_id;

  factory _$ApplyVacancyRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyVacancyRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? user_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? job_id;
  final List<int> _category_id;
  @override
  @JsonKey()
  List<int> get category_id {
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
    @JsonKey(fromJson: _parseSafeString) final String? user_id,
    @JsonKey(fromJson: _parseSafeString) final String? job_id,
    final List<int> category_id,
  }) = _$ApplyVacancyRequestImpl;

  factory _ApplyVacancyRequest.fromJson(Map<String, dynamic> json) =
      _$ApplyVacancyRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get user_id;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get job_id;
  @override
  List<int> get category_id;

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
  @JsonKey(fromJson: _parseSafeInt)
  int? get code => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseSafeString)
  String? get message => throw _privateConstructorUsedError;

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
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    @JsonKey(fromJson: _parseSafeString) String? message,
  });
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
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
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
  $Res call({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    @JsonKey(fromJson: _parseSafeString) String? message,
  });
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
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
  }) {
    return _then(
      _$ApplyVacancyResponseImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplyVacancyResponseImpl implements _ApplyVacancyResponse {
  const _$ApplyVacancyResponseImpl({
    @JsonKey(fromJson: _parseSafeInt) this.code,
    @JsonKey(fromJson: _parseSafeString) this.status,
    @JsonKey(fromJson: _parseSafeString) this.message,
  });

  factory _$ApplyVacancyResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyVacancyResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _parseSafeInt)
  final int? code;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? status;
  @override
  @JsonKey(fromJson: _parseSafeString)
  final String? message;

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
    @JsonKey(fromJson: _parseSafeInt) final int? code,
    @JsonKey(fromJson: _parseSafeString) final String? status,
    @JsonKey(fromJson: _parseSafeString) final String? message,
  }) = _$ApplyVacancyResponseImpl;

  factory _ApplyVacancyResponse.fromJson(Map<String, dynamic> json) =
      _$ApplyVacancyResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _parseSafeInt)
  int? get code;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get status;
  @override
  @JsonKey(fromJson: _parseSafeString)
  String? get message;

  /// Create a copy of ApplyVacancyResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplyVacancyResponseImplCopyWith<_$ApplyVacancyResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

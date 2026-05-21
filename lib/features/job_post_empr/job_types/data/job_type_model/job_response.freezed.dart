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
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<JobType> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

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
  $Res call({int code, String status, List<JobType> data, String message});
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
                      as List<JobType>,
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
abstract class _$$JobResponseImplCopyWith<$Res>
    implements $JobResponseCopyWith<$Res> {
  factory _$$JobResponseImplCopyWith(
    _$JobResponseImpl value,
    $Res Function(_$JobResponseImpl) then,
  ) = __$$JobResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<JobType> data, String message});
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
    Object? data = null,
    Object? message = null,
  }) {
    return _then(
      _$JobResponseImpl(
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
                  as List<JobType>,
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
class _$JobResponseImpl implements _JobResponse {
  const _$JobResponseImpl({
    this.code = 0,
    this.status = '',
    final List<JobType> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$JobResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<JobType> _data;
  @override
  @JsonKey()
  List<JobType> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'JobResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobResponseImpl &&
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
    final int code,
    final String status,
    final List<JobType> data,
    final String message,
  }) = _$JobResponseImpl;

  factory _JobResponse.fromJson(Map<String, dynamic> json) =
      _$JobResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<JobType> get data;
  @override
  String get message;

  /// Create a copy of JobResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobResponseImplCopyWith<_$JobResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JobType _$JobTypeFromJson(Map<String, dynamic> json) {
  return _JobType.fromJson(json);
}

/// @nodoc
mixin _$JobType {
  int get id => throw _privateConstructorUsedError;
  String get job_type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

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
  $Res call({int id, String job_type, String name});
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
  $Res call({Object? id = null, Object? job_type = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            job_type: null == job_type
                ? _value.job_type
                : job_type // ignore: cast_nullable_to_non_nullable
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
abstract class _$$JobTypeImplCopyWith<$Res> implements $JobTypeCopyWith<$Res> {
  factory _$$JobTypeImplCopyWith(
    _$JobTypeImpl value,
    $Res Function(_$JobTypeImpl) then,
  ) = __$$JobTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String job_type, String name});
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
  $Res call({Object? id = null, Object? job_type = null, Object? name = null}) {
    return _then(
      _$JobTypeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        job_type: null == job_type
            ? _value.job_type
            : job_type // ignore: cast_nullable_to_non_nullable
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
class _$JobTypeImpl implements _JobType {
  const _$JobTypeImpl({this.id = 0, this.job_type = '', this.name = ''});

  factory _$JobTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$JobTypeImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String job_type;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'JobType(id: $id, job_type: $job_type, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JobTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.job_type, job_type) ||
                other.job_type == job_type) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, job_type, name);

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
    final int id,
    final String job_type,
    final String name,
  }) = _$JobTypeImpl;

  factory _JobType.fromJson(Map<String, dynamic> json) = _$JobTypeImpl.fromJson;

  @override
  int get id;
  @override
  String get job_type;
  @override
  String get name;

  /// Create a copy of JobType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JobTypeImplCopyWith<_$JobTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExperienceResponse _$ExperienceResponseFromJson(Map<String, dynamic> json) {
  return _ExperienceResponse.fromJson(json);
}

/// @nodoc
mixin _$ExperienceResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<Experience> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this ExperienceResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExperienceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExperienceResponseCopyWith<ExperienceResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExperienceResponseCopyWith<$Res> {
  factory $ExperienceResponseCopyWith(
    ExperienceResponse value,
    $Res Function(ExperienceResponse) then,
  ) = _$ExperienceResponseCopyWithImpl<$Res, ExperienceResponse>;
  @useResult
  $Res call({int code, String status, List<Experience> data, String message});
}

/// @nodoc
class _$ExperienceResponseCopyWithImpl<$Res, $Val extends ExperienceResponse>
    implements $ExperienceResponseCopyWith<$Res> {
  _$ExperienceResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExperienceResponse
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
                      as List<Experience>,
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
abstract class _$$ExperienceResponseImplCopyWith<$Res>
    implements $ExperienceResponseCopyWith<$Res> {
  factory _$$ExperienceResponseImplCopyWith(
    _$ExperienceResponseImpl value,
    $Res Function(_$ExperienceResponseImpl) then,
  ) = __$$ExperienceResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<Experience> data, String message});
}

/// @nodoc
class __$$ExperienceResponseImplCopyWithImpl<$Res>
    extends _$ExperienceResponseCopyWithImpl<$Res, _$ExperienceResponseImpl>
    implements _$$ExperienceResponseImplCopyWith<$Res> {
  __$$ExperienceResponseImplCopyWithImpl(
    _$ExperienceResponseImpl _value,
    $Res Function(_$ExperienceResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExperienceResponse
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
      _$ExperienceResponseImpl(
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
                  as List<Experience>,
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
class _$ExperienceResponseImpl implements _ExperienceResponse {
  const _$ExperienceResponseImpl({
    this.code = 0,
    this.status = '',
    final List<Experience> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$ExperienceResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExperienceResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<Experience> _data;
  @override
  @JsonKey()
  List<Experience> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'ExperienceResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExperienceResponseImpl &&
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

  /// Create a copy of ExperienceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExperienceResponseImplCopyWith<_$ExperienceResponseImpl> get copyWith =>
      __$$ExperienceResponseImplCopyWithImpl<_$ExperienceResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExperienceResponseImplToJson(this);
  }
}

abstract class _ExperienceResponse implements ExperienceResponse {
  const factory _ExperienceResponse({
    final int code,
    final String status,
    final List<Experience> data,
    final String message,
  }) = _$ExperienceResponseImpl;

  factory _ExperienceResponse.fromJson(Map<String, dynamic> json) =
      _$ExperienceResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<Experience> get data;
  @override
  String get message;

  /// Create a copy of ExperienceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExperienceResponseImplCopyWith<_$ExperienceResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Experience _$ExperienceFromJson(Map<String, dynamic> json) {
  return _Experience.fromJson(json);
}

/// @nodoc
mixin _$Experience {
  int get id => throw _privateConstructorUsedError;
  String get experience => throw _privateConstructorUsedError;

  /// Serializes this Experience to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExperienceCopyWith<Experience> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExperienceCopyWith<$Res> {
  factory $ExperienceCopyWith(
    Experience value,
    $Res Function(Experience) then,
  ) = _$ExperienceCopyWithImpl<$Res, Experience>;
  @useResult
  $Res call({int id, String experience});
}

/// @nodoc
class _$ExperienceCopyWithImpl<$Res, $Val extends Experience>
    implements $ExperienceCopyWith<$Res> {
  _$ExperienceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? experience = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            experience: null == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExperienceImplCopyWith<$Res>
    implements $ExperienceCopyWith<$Res> {
  factory _$$ExperienceImplCopyWith(
    _$ExperienceImpl value,
    $Res Function(_$ExperienceImpl) then,
  ) = __$$ExperienceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String experience});
}

/// @nodoc
class __$$ExperienceImplCopyWithImpl<$Res>
    extends _$ExperienceCopyWithImpl<$Res, _$ExperienceImpl>
    implements _$$ExperienceImplCopyWith<$Res> {
  __$$ExperienceImplCopyWithImpl(
    _$ExperienceImpl _value,
    $Res Function(_$ExperienceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? experience = null}) {
    return _then(
      _$ExperienceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        experience: null == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExperienceImpl implements _Experience {
  const _$ExperienceImpl({this.id = 0, this.experience = ''});

  factory _$ExperienceImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExperienceImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String experience;

  @override
  String toString() {
    return 'Experience(id: $id, experience: $experience)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExperienceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.experience, experience) ||
                other.experience == experience));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, experience);

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExperienceImplCopyWith<_$ExperienceImpl> get copyWith =>
      __$$ExperienceImplCopyWithImpl<_$ExperienceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExperienceImplToJson(this);
  }
}

abstract class _Experience implements Experience {
  const factory _Experience({final int id, final String experience}) =
      _$ExperienceImpl;

  factory _Experience.fromJson(Map<String, dynamic> json) =
      _$ExperienceImpl.fromJson;

  @override
  int get id;
  @override
  String get experience;

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExperienceImplCopyWith<_$ExperienceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CurrentYearResponse _$CurrentYearResponseFromJson(Map<String, dynamic> json) {
  return _CurrentYearResponse.fromJson(json);
}

/// @nodoc
mixin _$CurrentYearResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<CurrentYear> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this CurrentYearResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrentYearResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentYearResponseCopyWith<CurrentYearResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentYearResponseCopyWith<$Res> {
  factory $CurrentYearResponseCopyWith(
    CurrentYearResponse value,
    $Res Function(CurrentYearResponse) then,
  ) = _$CurrentYearResponseCopyWithImpl<$Res, CurrentYearResponse>;
  @useResult
  $Res call({int code, String status, List<CurrentYear> data, String message});
}

/// @nodoc
class _$CurrentYearResponseCopyWithImpl<$Res, $Val extends CurrentYearResponse>
    implements $CurrentYearResponseCopyWith<$Res> {
  _$CurrentYearResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentYearResponse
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
                      as List<CurrentYear>,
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
abstract class _$$CurrentYearResponseImplCopyWith<$Res>
    implements $CurrentYearResponseCopyWith<$Res> {
  factory _$$CurrentYearResponseImplCopyWith(
    _$CurrentYearResponseImpl value,
    $Res Function(_$CurrentYearResponseImpl) then,
  ) = __$$CurrentYearResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<CurrentYear> data, String message});
}

/// @nodoc
class __$$CurrentYearResponseImplCopyWithImpl<$Res>
    extends _$CurrentYearResponseCopyWithImpl<$Res, _$CurrentYearResponseImpl>
    implements _$$CurrentYearResponseImplCopyWith<$Res> {
  __$$CurrentYearResponseImplCopyWithImpl(
    _$CurrentYearResponseImpl _value,
    $Res Function(_$CurrentYearResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CurrentYearResponse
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
      _$CurrentYearResponseImpl(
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
                  as List<CurrentYear>,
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
class _$CurrentYearResponseImpl implements _CurrentYearResponse {
  const _$CurrentYearResponseImpl({
    this.code = 0,
    this.status = '',
    final List<CurrentYear> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$CurrentYearResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentYearResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<CurrentYear> _data;
  @override
  @JsonKey()
  List<CurrentYear> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'CurrentYearResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentYearResponseImpl &&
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

  /// Create a copy of CurrentYearResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentYearResponseImplCopyWith<_$CurrentYearResponseImpl> get copyWith =>
      __$$CurrentYearResponseImplCopyWithImpl<_$CurrentYearResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentYearResponseImplToJson(this);
  }
}

abstract class _CurrentYearResponse implements CurrentYearResponse {
  const factory _CurrentYearResponse({
    final int code,
    final String status,
    final List<CurrentYear> data,
    final String message,
  }) = _$CurrentYearResponseImpl;

  factory _CurrentYearResponse.fromJson(Map<String, dynamic> json) =
      _$CurrentYearResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<CurrentYear> get data;
  @override
  String get message;

  /// Create a copy of CurrentYearResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentYearResponseImplCopyWith<_$CurrentYearResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CurrentYear _$CurrentYearFromJson(Map<String, dynamic> json) {
  return _CurrentYear.fromJson(json);
}

/// @nodoc
mixin _$CurrentYear {
  int get id => throw _privateConstructorUsedError;
  String get year => throw _privateConstructorUsedError;

  /// Serializes this CurrentYear to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrentYear
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentYearCopyWith<CurrentYear> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentYearCopyWith<$Res> {
  factory $CurrentYearCopyWith(
    CurrentYear value,
    $Res Function(CurrentYear) then,
  ) = _$CurrentYearCopyWithImpl<$Res, CurrentYear>;
  @useResult
  $Res call({int id, String year});
}

/// @nodoc
class _$CurrentYearCopyWithImpl<$Res, $Val extends CurrentYear>
    implements $CurrentYearCopyWith<$Res> {
  _$CurrentYearCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentYear
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? year = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            year: null == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CurrentYearImplCopyWith<$Res>
    implements $CurrentYearCopyWith<$Res> {
  factory _$$CurrentYearImplCopyWith(
    _$CurrentYearImpl value,
    $Res Function(_$CurrentYearImpl) then,
  ) = __$$CurrentYearImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String year});
}

/// @nodoc
class __$$CurrentYearImplCopyWithImpl<$Res>
    extends _$CurrentYearCopyWithImpl<$Res, _$CurrentYearImpl>
    implements _$$CurrentYearImplCopyWith<$Res> {
  __$$CurrentYearImplCopyWithImpl(
    _$CurrentYearImpl _value,
    $Res Function(_$CurrentYearImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CurrentYear
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? year = null}) {
    return _then(
      _$CurrentYearImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        year: null == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrentYearImpl implements _CurrentYear {
  const _$CurrentYearImpl({this.id = 0, this.year = ''});

  factory _$CurrentYearImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentYearImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String year;

  @override
  String toString() {
    return 'CurrentYear(id: $id, year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentYearImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.year, year) || other.year == year));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, year);

  /// Create a copy of CurrentYear
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentYearImplCopyWith<_$CurrentYearImpl> get copyWith =>
      __$$CurrentYearImplCopyWithImpl<_$CurrentYearImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentYearImplToJson(this);
  }
}

abstract class _CurrentYear implements CurrentYear {
  const factory _CurrentYear({final int id, final String year}) =
      _$CurrentYearImpl;

  factory _CurrentYear.fromJson(Map<String, dynamic> json) =
      _$CurrentYearImpl.fromJson;

  @override
  int get id;
  @override
  String get year;

  /// Create a copy of CurrentYear
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentYearImplCopyWith<_$CurrentYearImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GenderResponse _$GenderResponseFromJson(Map<String, dynamic> json) {
  return _GenderResponse.fromJson(json);
}

/// @nodoc
mixin _$GenderResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<GenderType> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this GenderResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GenderResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenderResponseCopyWith<GenderResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenderResponseCopyWith<$Res> {
  factory $GenderResponseCopyWith(
    GenderResponse value,
    $Res Function(GenderResponse) then,
  ) = _$GenderResponseCopyWithImpl<$Res, GenderResponse>;
  @useResult
  $Res call({int code, String status, List<GenderType> data, String message});
}

/// @nodoc
class _$GenderResponseCopyWithImpl<$Res, $Val extends GenderResponse>
    implements $GenderResponseCopyWith<$Res> {
  _$GenderResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenderResponse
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
                      as List<GenderType>,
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
abstract class _$$GenderResponseImplCopyWith<$Res>
    implements $GenderResponseCopyWith<$Res> {
  factory _$$GenderResponseImplCopyWith(
    _$GenderResponseImpl value,
    $Res Function(_$GenderResponseImpl) then,
  ) = __$$GenderResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<GenderType> data, String message});
}

/// @nodoc
class __$$GenderResponseImplCopyWithImpl<$Res>
    extends _$GenderResponseCopyWithImpl<$Res, _$GenderResponseImpl>
    implements _$$GenderResponseImplCopyWith<$Res> {
  __$$GenderResponseImplCopyWithImpl(
    _$GenderResponseImpl _value,
    $Res Function(_$GenderResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GenderResponse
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
      _$GenderResponseImpl(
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
                  as List<GenderType>,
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
class _$GenderResponseImpl implements _GenderResponse {
  const _$GenderResponseImpl({
    this.code = 0,
    this.status = '',
    final List<GenderType> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$GenderResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenderResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<GenderType> _data;
  @override
  @JsonKey()
  List<GenderType> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'GenderResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenderResponseImpl &&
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

  /// Create a copy of GenderResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenderResponseImplCopyWith<_$GenderResponseImpl> get copyWith =>
      __$$GenderResponseImplCopyWithImpl<_$GenderResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GenderResponseImplToJson(this);
  }
}

abstract class _GenderResponse implements GenderResponse {
  const factory _GenderResponse({
    final int code,
    final String status,
    final List<GenderType> data,
    final String message,
  }) = _$GenderResponseImpl;

  factory _GenderResponse.fromJson(Map<String, dynamic> json) =
      _$GenderResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<GenderType> get data;
  @override
  String get message;

  /// Create a copy of GenderResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenderResponseImplCopyWith<_$GenderResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GenderType _$GenderTypeFromJson(Map<String, dynamic> json) {
  return _GenderType.fromJson(json);
}

/// @nodoc
mixin _$GenderType {
  int get id => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;

  /// Serializes this GenderType to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GenderType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenderTypeCopyWith<GenderType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenderTypeCopyWith<$Res> {
  factory $GenderTypeCopyWith(
    GenderType value,
    $Res Function(GenderType) then,
  ) = _$GenderTypeCopyWithImpl<$Res, GenderType>;
  @useResult
  $Res call({int id, String gender});
}

/// @nodoc
class _$GenderTypeCopyWithImpl<$Res, $Val extends GenderType>
    implements $GenderTypeCopyWith<$Res> {
  _$GenderTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenderType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? gender = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            gender: null == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GenderTypeImplCopyWith<$Res>
    implements $GenderTypeCopyWith<$Res> {
  factory _$$GenderTypeImplCopyWith(
    _$GenderTypeImpl value,
    $Res Function(_$GenderTypeImpl) then,
  ) = __$$GenderTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String gender});
}

/// @nodoc
class __$$GenderTypeImplCopyWithImpl<$Res>
    extends _$GenderTypeCopyWithImpl<$Res, _$GenderTypeImpl>
    implements _$$GenderTypeImplCopyWith<$Res> {
  __$$GenderTypeImplCopyWithImpl(
    _$GenderTypeImpl _value,
    $Res Function(_$GenderTypeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GenderType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? gender = null}) {
    return _then(
      _$GenderTypeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        gender: null == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GenderTypeImpl implements _GenderType {
  const _$GenderTypeImpl({this.id = 0, this.gender = ''});

  factory _$GenderTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenderTypeImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String gender;

  @override
  String toString() {
    return 'GenderType(id: $id, gender: $gender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenderTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.gender, gender) || other.gender == gender));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, gender);

  /// Create a copy of GenderType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenderTypeImplCopyWith<_$GenderTypeImpl> get copyWith =>
      __$$GenderTypeImplCopyWithImpl<_$GenderTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GenderTypeImplToJson(this);
  }
}

abstract class _GenderType implements GenderType {
  const factory _GenderType({final int id, final String gender}) =
      _$GenderTypeImpl;

  factory _GenderType.fromJson(Map<String, dynamic> json) =
      _$GenderTypeImpl.fromJson;

  @override
  int get id;
  @override
  String get gender;

  /// Create a copy of GenderType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenderTypeImplCopyWith<_$GenderTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EducationResponse _$EducationResponseFromJson(Map<String, dynamic> json) {
  return _EducationResponse.fromJson(json);
}

/// @nodoc
mixin _$EducationResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<Education> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this EducationResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EducationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EducationResponseCopyWith<EducationResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EducationResponseCopyWith<$Res> {
  factory $EducationResponseCopyWith(
    EducationResponse value,
    $Res Function(EducationResponse) then,
  ) = _$EducationResponseCopyWithImpl<$Res, EducationResponse>;
  @useResult
  $Res call({int code, String status, List<Education> data, String message});
}

/// @nodoc
class _$EducationResponseCopyWithImpl<$Res, $Val extends EducationResponse>
    implements $EducationResponseCopyWith<$Res> {
  _$EducationResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EducationResponse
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
                      as List<Education>,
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
abstract class _$$EducationResponseImplCopyWith<$Res>
    implements $EducationResponseCopyWith<$Res> {
  factory _$$EducationResponseImplCopyWith(
    _$EducationResponseImpl value,
    $Res Function(_$EducationResponseImpl) then,
  ) = __$$EducationResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<Education> data, String message});
}

/// @nodoc
class __$$EducationResponseImplCopyWithImpl<$Res>
    extends _$EducationResponseCopyWithImpl<$Res, _$EducationResponseImpl>
    implements _$$EducationResponseImplCopyWith<$Res> {
  __$$EducationResponseImplCopyWithImpl(
    _$EducationResponseImpl _value,
    $Res Function(_$EducationResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EducationResponse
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
      _$EducationResponseImpl(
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
                  as List<Education>,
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
class _$EducationResponseImpl implements _EducationResponse {
  const _$EducationResponseImpl({
    this.code = 0,
    this.status = '',
    final List<Education> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$EducationResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$EducationResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<Education> _data;
  @override
  @JsonKey()
  List<Education> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'EducationResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EducationResponseImpl &&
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

  /// Create a copy of EducationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EducationResponseImplCopyWith<_$EducationResponseImpl> get copyWith =>
      __$$EducationResponseImplCopyWithImpl<_$EducationResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EducationResponseImplToJson(this);
  }
}

abstract class _EducationResponse implements EducationResponse {
  const factory _EducationResponse({
    final int code,
    final String status,
    final List<Education> data,
    final String message,
  }) = _$EducationResponseImpl;

  factory _EducationResponse.fromJson(Map<String, dynamic> json) =
      _$EducationResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<Education> get data;
  @override
  String get message;

  /// Create a copy of EducationResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EducationResponseImplCopyWith<_$EducationResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Education _$EducationFromJson(Map<String, dynamic> json) {
  return _Education.fromJson(json);
}

/// @nodoc
mixin _$Education {
  int get id => throw _privateConstructorUsedError;
  String get education => throw _privateConstructorUsedError;

  /// Serializes this Education to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EducationCopyWith<Education> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EducationCopyWith<$Res> {
  factory $EducationCopyWith(Education value, $Res Function(Education) then) =
      _$EducationCopyWithImpl<$Res, Education>;
  @useResult
  $Res call({int id, String education});
}

/// @nodoc
class _$EducationCopyWithImpl<$Res, $Val extends Education>
    implements $EducationCopyWith<$Res> {
  _$EducationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? education = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            education: null == education
                ? _value.education
                : education // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EducationImplCopyWith<$Res>
    implements $EducationCopyWith<$Res> {
  factory _$$EducationImplCopyWith(
    _$EducationImpl value,
    $Res Function(_$EducationImpl) then,
  ) = __$$EducationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String education});
}

/// @nodoc
class __$$EducationImplCopyWithImpl<$Res>
    extends _$EducationCopyWithImpl<$Res, _$EducationImpl>
    implements _$$EducationImplCopyWith<$Res> {
  __$$EducationImplCopyWithImpl(
    _$EducationImpl _value,
    $Res Function(_$EducationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? education = null}) {
    return _then(
      _$EducationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        education: null == education
            ? _value.education
            : education // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EducationImpl implements _Education {
  const _$EducationImpl({this.id = 0, this.education = ''});

  factory _$EducationImpl.fromJson(Map<String, dynamic> json) =>
      _$$EducationImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String education;

  @override
  String toString() {
    return 'Education(id: $id, education: $education)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EducationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.education, education) ||
                other.education == education));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, education);

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EducationImplCopyWith<_$EducationImpl> get copyWith =>
      __$$EducationImplCopyWithImpl<_$EducationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EducationImplToJson(this);
  }
}

abstract class _Education implements Education {
  const factory _Education({final int id, final String education}) =
      _$EducationImpl;

  factory _Education.fromJson(Map<String, dynamic> json) =
      _$EducationImpl.fromJson;

  @override
  int get id;
  @override
  String get education;

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EducationImplCopyWith<_$EducationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SalaryResponse _$SalaryResponseFromJson(Map<String, dynamic> json) {
  return _SalaryResponse.fromJson(json);
}

/// @nodoc
mixin _$SalaryResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<SalaryRange> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this SalaryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SalaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SalaryResponseCopyWith<SalaryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalaryResponseCopyWith<$Res> {
  factory $SalaryResponseCopyWith(
    SalaryResponse value,
    $Res Function(SalaryResponse) then,
  ) = _$SalaryResponseCopyWithImpl<$Res, SalaryResponse>;
  @useResult
  $Res call({int code, String status, List<SalaryRange> data, String message});
}

/// @nodoc
class _$SalaryResponseCopyWithImpl<$Res, $Val extends SalaryResponse>
    implements $SalaryResponseCopyWith<$Res> {
  _$SalaryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SalaryResponse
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
                      as List<SalaryRange>,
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
abstract class _$$SalaryResponseImplCopyWith<$Res>
    implements $SalaryResponseCopyWith<$Res> {
  factory _$$SalaryResponseImplCopyWith(
    _$SalaryResponseImpl value,
    $Res Function(_$SalaryResponseImpl) then,
  ) = __$$SalaryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<SalaryRange> data, String message});
}

/// @nodoc
class __$$SalaryResponseImplCopyWithImpl<$Res>
    extends _$SalaryResponseCopyWithImpl<$Res, _$SalaryResponseImpl>
    implements _$$SalaryResponseImplCopyWith<$Res> {
  __$$SalaryResponseImplCopyWithImpl(
    _$SalaryResponseImpl _value,
    $Res Function(_$SalaryResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SalaryResponse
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
      _$SalaryResponseImpl(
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
                  as List<SalaryRange>,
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
class _$SalaryResponseImpl implements _SalaryResponse {
  const _$SalaryResponseImpl({
    this.code = 0,
    this.status = '',
    final List<SalaryRange> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$SalaryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SalaryResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<SalaryRange> _data;
  @override
  @JsonKey()
  List<SalaryRange> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'SalaryResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalaryResponseImpl &&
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

  /// Create a copy of SalaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SalaryResponseImplCopyWith<_$SalaryResponseImpl> get copyWith =>
      __$$SalaryResponseImplCopyWithImpl<_$SalaryResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SalaryResponseImplToJson(this);
  }
}

abstract class _SalaryResponse implements SalaryResponse {
  const factory _SalaryResponse({
    final int code,
    final String status,
    final List<SalaryRange> data,
    final String message,
  }) = _$SalaryResponseImpl;

  factory _SalaryResponse.fromJson(Map<String, dynamic> json) =
      _$SalaryResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<SalaryRange> get data;
  @override
  String get message;

  /// Create a copy of SalaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SalaryResponseImplCopyWith<_$SalaryResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SalaryRange _$SalaryRangeFromJson(Map<String, dynamic> json) {
  return _SalaryRange.fromJson(json);
}

/// @nodoc
mixin _$SalaryRange {
  int get id => throw _privateConstructorUsedError;
  String get salary => throw _privateConstructorUsedError;
  String get salary_type => throw _privateConstructorUsedError;

  /// Serializes this SalaryRange to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SalaryRange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SalaryRangeCopyWith<SalaryRange> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalaryRangeCopyWith<$Res> {
  factory $SalaryRangeCopyWith(
    SalaryRange value,
    $Res Function(SalaryRange) then,
  ) = _$SalaryRangeCopyWithImpl<$Res, SalaryRange>;
  @useResult
  $Res call({int id, String salary, String salary_type});
}

/// @nodoc
class _$SalaryRangeCopyWithImpl<$Res, $Val extends SalaryRange>
    implements $SalaryRangeCopyWith<$Res> {
  _$SalaryRangeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SalaryRange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? salary = null,
    Object? salary_type = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            salary: null == salary
                ? _value.salary
                : salary // ignore: cast_nullable_to_non_nullable
                      as String,
            salary_type: null == salary_type
                ? _value.salary_type
                : salary_type // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SalaryRangeImplCopyWith<$Res>
    implements $SalaryRangeCopyWith<$Res> {
  factory _$$SalaryRangeImplCopyWith(
    _$SalaryRangeImpl value,
    $Res Function(_$SalaryRangeImpl) then,
  ) = __$$SalaryRangeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String salary, String salary_type});
}

/// @nodoc
class __$$SalaryRangeImplCopyWithImpl<$Res>
    extends _$SalaryRangeCopyWithImpl<$Res, _$SalaryRangeImpl>
    implements _$$SalaryRangeImplCopyWith<$Res> {
  __$$SalaryRangeImplCopyWithImpl(
    _$SalaryRangeImpl _value,
    $Res Function(_$SalaryRangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SalaryRange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? salary = null,
    Object? salary_type = null,
  }) {
    return _then(
      _$SalaryRangeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        salary: null == salary
            ? _value.salary
            : salary // ignore: cast_nullable_to_non_nullable
                  as String,
        salary_type: null == salary_type
            ? _value.salary_type
            : salary_type // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SalaryRangeImpl implements _SalaryRange {
  const _$SalaryRangeImpl({
    this.id = 0,
    this.salary = '',
    this.salary_type = '',
  });

  factory _$SalaryRangeImpl.fromJson(Map<String, dynamic> json) =>
      _$$SalaryRangeImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String salary;
  @override
  @JsonKey()
  final String salary_type;

  @override
  String toString() {
    return 'SalaryRange(id: $id, salary: $salary, salary_type: $salary_type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalaryRangeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.salary_type, salary_type) ||
                other.salary_type == salary_type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, salary, salary_type);

  /// Create a copy of SalaryRange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SalaryRangeImplCopyWith<_$SalaryRangeImpl> get copyWith =>
      __$$SalaryRangeImplCopyWithImpl<_$SalaryRangeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SalaryRangeImplToJson(this);
  }
}

abstract class _SalaryRange implements SalaryRange {
  const factory _SalaryRange({
    final int id,
    final String salary,
    final String salary_type,
  }) = _$SalaryRangeImpl;

  factory _SalaryRange.fromJson(Map<String, dynamic> json) =
      _$SalaryRangeImpl.fromJson;

  @override
  int get id;
  @override
  String get salary;
  @override
  String get salary_type;

  /// Create a copy of SalaryRange
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SalaryRangeImplCopyWith<_$SalaryRangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

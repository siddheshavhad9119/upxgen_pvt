// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SignUpResponse _$SignUpResponseFromJson(Map<String, dynamic> json) {
  return _SignUpResponse.fromJson(json);
}

/// @nodoc
mixin _$SignUpResponse {
  String get code => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get available_status => throw _privateConstructorUsedError;

  /// Serializes this SignUpResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SignUpResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignUpResponseCopyWith<SignUpResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignUpResponseCopyWith<$Res> {
  factory $SignUpResponseCopyWith(
    SignUpResponse value,
    $Res Function(SignUpResponse) then,
  ) = _$SignUpResponseCopyWithImpl<$Res, SignUpResponse>;
  @useResult
  $Res call({
    String code,
    String message,
    String status,
    String available_status,
  });
}

/// @nodoc
class _$SignUpResponseCopyWithImpl<$Res, $Val extends SignUpResponse>
    implements $SignUpResponseCopyWith<$Res> {
  _$SignUpResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignUpResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? status = null,
    Object? available_status = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            available_status: null == available_status
                ? _value.available_status
                : available_status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SignUpResponseImplCopyWith<$Res>
    implements $SignUpResponseCopyWith<$Res> {
  factory _$$SignUpResponseImplCopyWith(
    _$SignUpResponseImpl value,
    $Res Function(_$SignUpResponseImpl) then,
  ) = __$$SignUpResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String code,
    String message,
    String status,
    String available_status,
  });
}

/// @nodoc
class __$$SignUpResponseImplCopyWithImpl<$Res>
    extends _$SignUpResponseCopyWithImpl<$Res, _$SignUpResponseImpl>
    implements _$$SignUpResponseImplCopyWith<$Res> {
  __$$SignUpResponseImplCopyWithImpl(
    _$SignUpResponseImpl _value,
    $Res Function(_$SignUpResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SignUpResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? status = null,
    Object? available_status = null,
  }) {
    return _then(
      _$SignUpResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        available_status: null == available_status
            ? _value.available_status
            : available_status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SignUpResponseImpl implements _SignUpResponse {
  const _$SignUpResponseImpl({
    this.code = '',
    this.message = '',
    this.status = '',
    this.available_status = '',
  });

  factory _$SignUpResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignUpResponseImplFromJson(json);

  @override
  @JsonKey()
  final String code;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String available_status;

  @override
  String toString() {
    return 'SignUpResponse(code: $code, message: $message, status: $status, available_status: $available_status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.available_status, available_status) ||
                other.available_status == available_status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, code, message, status, available_status);

  /// Create a copy of SignUpResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpResponseImplCopyWith<_$SignUpResponseImpl> get copyWith =>
      __$$SignUpResponseImplCopyWithImpl<_$SignUpResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SignUpResponseImplToJson(this);
  }
}

abstract class _SignUpResponse implements SignUpResponse {
  const factory _SignUpResponse({
    final String code,
    final String message,
    final String status,
    final String available_status,
  }) = _$SignUpResponseImpl;

  factory _SignUpResponse.fromJson(Map<String, dynamic> json) =
      _$SignUpResponseImpl.fromJson;

  @override
  String get code;
  @override
  String get message;
  @override
  String get status;
  @override
  String get available_status;

  /// Create a copy of SignUpResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpResponseImplCopyWith<_$SignUpResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SignUpRequest _$SignUpRequestFromJson(Map<String, dynamic> json) {
  return _SignUpRequest.fromJson(json);
}

/// @nodoc
mixin _$SignUpRequest {
  String get key => throw _privateConstructorUsedError;
  String get iv => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get district => throw _privateConstructorUsedError;
  String get pincode => throw _privateConstructorUsedError;
  String get gender_id => throw _privateConstructorUsedError;
  String get education_id => throw _privateConstructorUsedError;
  String get experience => throw _privateConstructorUsedError;
  String get main_category_id => throw _privateConstructorUsedError;
  String get category_id =>
      throw _privateConstructorUsedError; // String — List<Int> version commented out
  String get sub_category_id =>
      throw _privateConstructorUsedError; // String — List<Int> version commented out
  // Commented-out alternatives (kept for reference):
  // List<int> category_id,
  // List<int> sub_category_id,
  String get skill => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get aadhar_image => throw _privateConstructorUsedError;
  String get aadhar_no => throw _privateConstructorUsedError;
  String get aadhar_name => throw _privateConstructorUsedError;
  String get other_category_name => throw _privateConstructorUsedError;

  /// Serializes this SignUpRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SignUpRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignUpRequestCopyWith<SignUpRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignUpRequestCopyWith<$Res> {
  factory $SignUpRequestCopyWith(
    SignUpRequest value,
    $Res Function(SignUpRequest) then,
  ) = _$SignUpRequestCopyWithImpl<$Res, SignUpRequest>;
  @useResult
  $Res call({
    String key,
    String iv,
    String profile_image,
    String name,
    String mobile_no,
    String email,
    String address,
    String state,
    String district,
    String pincode,
    String gender_id,
    String education_id,
    String experience,
    String main_category_id,
    String category_id,
    String sub_category_id,
    String skill,
    String role,
    String company_name,
    String designation,
    String aadhar_image,
    String aadhar_no,
    String aadhar_name,
    String other_category_name,
  });
}

/// @nodoc
class _$SignUpRequestCopyWithImpl<$Res, $Val extends SignUpRequest>
    implements $SignUpRequestCopyWith<$Res> {
  _$SignUpRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignUpRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? iv = null,
    Object? profile_image = null,
    Object? name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? address = null,
    Object? state = null,
    Object? district = null,
    Object? pincode = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? experience = null,
    Object? main_category_id = null,
    Object? category_id = null,
    Object? sub_category_id = null,
    Object? skill = null,
    Object? role = null,
    Object? company_name = null,
    Object? designation = null,
    Object? aadhar_image = null,
    Object? aadhar_no = null,
    Object? aadhar_name = null,
    Object? other_category_name = null,
  }) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            iv: null == iv
                ? _value.iv
                : iv // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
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
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
            district: null == district
                ? _value.district
                : district // ignore: cast_nullable_to_non_nullable
                      as String,
            pincode: null == pincode
                ? _value.pincode
                : pincode // ignore: cast_nullable_to_non_nullable
                      as String,
            gender_id: null == gender_id
                ? _value.gender_id
                : gender_id // ignore: cast_nullable_to_non_nullable
                      as String,
            education_id: null == education_id
                ? _value.education_id
                : education_id // ignore: cast_nullable_to_non_nullable
                      as String,
            experience: null == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            sub_category_id: null == sub_category_id
                ? _value.sub_category_id
                : sub_category_id // ignore: cast_nullable_to_non_nullable
                      as String,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_image: null == aadhar_image
                ? _value.aadhar_image
                : aadhar_image // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_no: null == aadhar_no
                ? _value.aadhar_no
                : aadhar_no // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_name: null == aadhar_name
                ? _value.aadhar_name
                : aadhar_name // ignore: cast_nullable_to_non_nullable
                      as String,
            other_category_name: null == other_category_name
                ? _value.other_category_name
                : other_category_name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SignUpRequestImplCopyWith<$Res>
    implements $SignUpRequestCopyWith<$Res> {
  factory _$$SignUpRequestImplCopyWith(
    _$SignUpRequestImpl value,
    $Res Function(_$SignUpRequestImpl) then,
  ) = __$$SignUpRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String key,
    String iv,
    String profile_image,
    String name,
    String mobile_no,
    String email,
    String address,
    String state,
    String district,
    String pincode,
    String gender_id,
    String education_id,
    String experience,
    String main_category_id,
    String category_id,
    String sub_category_id,
    String skill,
    String role,
    String company_name,
    String designation,
    String aadhar_image,
    String aadhar_no,
    String aadhar_name,
    String other_category_name,
  });
}

/// @nodoc
class __$$SignUpRequestImplCopyWithImpl<$Res>
    extends _$SignUpRequestCopyWithImpl<$Res, _$SignUpRequestImpl>
    implements _$$SignUpRequestImplCopyWith<$Res> {
  __$$SignUpRequestImplCopyWithImpl(
    _$SignUpRequestImpl _value,
    $Res Function(_$SignUpRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SignUpRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? iv = null,
    Object? profile_image = null,
    Object? name = null,
    Object? mobile_no = null,
    Object? email = null,
    Object? address = null,
    Object? state = null,
    Object? district = null,
    Object? pincode = null,
    Object? gender_id = null,
    Object? education_id = null,
    Object? experience = null,
    Object? main_category_id = null,
    Object? category_id = null,
    Object? sub_category_id = null,
    Object? skill = null,
    Object? role = null,
    Object? company_name = null,
    Object? designation = null,
    Object? aadhar_image = null,
    Object? aadhar_no = null,
    Object? aadhar_name = null,
    Object? other_category_name = null,
  }) {
    return _then(
      _$SignUpRequestImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        iv: null == iv
            ? _value.iv
            : iv // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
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
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
        district: null == district
            ? _value.district
            : district // ignore: cast_nullable_to_non_nullable
                  as String,
        pincode: null == pincode
            ? _value.pincode
            : pincode // ignore: cast_nullable_to_non_nullable
                  as String,
        gender_id: null == gender_id
            ? _value.gender_id
            : gender_id // ignore: cast_nullable_to_non_nullable
                  as String,
        education_id: null == education_id
            ? _value.education_id
            : education_id // ignore: cast_nullable_to_non_nullable
                  as String,
        experience: null == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        category_id: null == category_id
            ? _value.category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        sub_category_id: null == sub_category_id
            ? _value.sub_category_id
            : sub_category_id // ignore: cast_nullable_to_non_nullable
                  as String,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_image: null == aadhar_image
            ? _value.aadhar_image
            : aadhar_image // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_no: null == aadhar_no
            ? _value.aadhar_no
            : aadhar_no // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_name: null == aadhar_name
            ? _value.aadhar_name
            : aadhar_name // ignore: cast_nullable_to_non_nullable
                  as String,
        other_category_name: null == other_category_name
            ? _value.other_category_name
            : other_category_name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SignUpRequestImpl implements _SignUpRequest {
  const _$SignUpRequestImpl({
    this.key = '',
    this.iv = '',
    this.profile_image = '',
    this.name = '',
    this.mobile_no = '',
    this.email = '',
    this.address = '',
    this.state = '',
    this.district = '',
    this.pincode = '',
    this.gender_id = '',
    this.education_id = '',
    this.experience = '',
    this.main_category_id = '',
    this.category_id = '',
    this.sub_category_id = '',
    this.skill = '',
    this.role = '',
    this.company_name = '',
    this.designation = '',
    this.aadhar_image = '',
    this.aadhar_no = '',
    this.aadhar_name = '',
    this.other_category_name = '',
  });

  factory _$SignUpRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignUpRequestImplFromJson(json);

  @override
  @JsonKey()
  final String key;
  @override
  @JsonKey()
  final String iv;
  @override
  @JsonKey()
  final String profile_image;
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
  final String state;
  @override
  @JsonKey()
  final String district;
  @override
  @JsonKey()
  final String pincode;
  @override
  @JsonKey()
  final String gender_id;
  @override
  @JsonKey()
  final String education_id;
  @override
  @JsonKey()
  final String experience;
  @override
  @JsonKey()
  final String main_category_id;
  @override
  @JsonKey()
  final String category_id;
  // String — List<Int> version commented out
  @override
  @JsonKey()
  final String sub_category_id;
  // String — List<Int> version commented out
  // Commented-out alternatives (kept for reference):
  // List<int> category_id,
  // List<int> sub_category_id,
  @override
  @JsonKey()
  final String skill;
  @override
  @JsonKey()
  final String role;
  @override
  @JsonKey()
  final String company_name;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String aadhar_image;
  @override
  @JsonKey()
  final String aadhar_no;
  @override
  @JsonKey()
  final String aadhar_name;
  @override
  @JsonKey()
  final String other_category_name;

  @override
  String toString() {
    return 'SignUpRequest(key: $key, iv: $iv, profile_image: $profile_image, name: $name, mobile_no: $mobile_no, email: $email, address: $address, state: $state, district: $district, pincode: $pincode, gender_id: $gender_id, education_id: $education_id, experience: $experience, main_category_id: $main_category_id, category_id: $category_id, sub_category_id: $sub_category_id, skill: $skill, role: $role, company_name: $company_name, designation: $designation, aadhar_image: $aadhar_image, aadhar_no: $aadhar_no, aadhar_name: $aadhar_name, other_category_name: $other_category_name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpRequestImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.iv, iv) || other.iv == iv) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.district, district) ||
                other.district == district) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.gender_id, gender_id) ||
                other.gender_id == gender_id) &&
            (identical(other.education_id, education_id) ||
                other.education_id == education_id) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.sub_category_id, sub_category_id) ||
                other.sub_category_id == sub_category_id) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.aadhar_image, aadhar_image) ||
                other.aadhar_image == aadhar_image) &&
            (identical(other.aadhar_no, aadhar_no) ||
                other.aadhar_no == aadhar_no) &&
            (identical(other.aadhar_name, aadhar_name) ||
                other.aadhar_name == aadhar_name) &&
            (identical(other.other_category_name, other_category_name) ||
                other.other_category_name == other_category_name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    key,
    iv,
    profile_image,
    name,
    mobile_no,
    email,
    address,
    state,
    district,
    pincode,
    gender_id,
    education_id,
    experience,
    main_category_id,
    category_id,
    sub_category_id,
    skill,
    role,
    company_name,
    designation,
    aadhar_image,
    aadhar_no,
    aadhar_name,
    other_category_name,
  ]);

  /// Create a copy of SignUpRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpRequestImplCopyWith<_$SignUpRequestImpl> get copyWith =>
      __$$SignUpRequestImplCopyWithImpl<_$SignUpRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SignUpRequestImplToJson(this);
  }
}

abstract class _SignUpRequest implements SignUpRequest {
  const factory _SignUpRequest({
    final String key,
    final String iv,
    final String profile_image,
    final String name,
    final String mobile_no,
    final String email,
    final String address,
    final String state,
    final String district,
    final String pincode,
    final String gender_id,
    final String education_id,
    final String experience,
    final String main_category_id,
    final String category_id,
    final String sub_category_id,
    final String skill,
    final String role,
    final String company_name,
    final String designation,
    final String aadhar_image,
    final String aadhar_no,
    final String aadhar_name,
    final String other_category_name,
  }) = _$SignUpRequestImpl;

  factory _SignUpRequest.fromJson(Map<String, dynamic> json) =
      _$SignUpRequestImpl.fromJson;

  @override
  String get key;
  @override
  String get iv;
  @override
  String get profile_image;
  @override
  String get name;
  @override
  String get mobile_no;
  @override
  String get email;
  @override
  String get address;
  @override
  String get state;
  @override
  String get district;
  @override
  String get pincode;
  @override
  String get gender_id;
  @override
  String get education_id;
  @override
  String get experience;
  @override
  String get main_category_id;
  @override
  String get category_id; // String — List<Int> version commented out
  @override
  String get sub_category_id; // String — List<Int> version commented out
  // Commented-out alternatives (kept for reference):
  // List<int> category_id,
  // List<int> sub_category_id,
  @override
  String get skill;
  @override
  String get role;
  @override
  String get company_name;
  @override
  String get designation;
  @override
  String get aadhar_image;
  @override
  String get aadhar_no;
  @override
  String get aadhar_name;
  @override
  String get other_category_name;

  /// Create a copy of SignUpRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpRequestImplCopyWith<_$SignUpRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

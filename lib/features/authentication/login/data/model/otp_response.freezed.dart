// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

OtpResponse _$OtpResponseFromJson(Map<String, dynamic> json) {
  return _OtpResponse.fromJson(json);
}

/// @nodoc
mixin _$OtpResponse {
  @_StringConverter()
  String get code => throw _privateConstructorUsedError;
  @_StringConverter()
  String get status => throw _privateConstructorUsedError;
  @_StringConverter()
  String get key => throw _privateConstructorUsedError;
  @_StringConverter()
  String get iv => throw _privateConstructorUsedError;
  @_StringConverter()
  String get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'privacy_policy_url')
  @_StringConverter()
  String get privacyPolicyUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'terms_and_conditions_url')
  @_StringConverter()
  String get termsAndConditionsUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'how_it_works_url')
  @_StringConverter()
  String get howItWorksUrl => throw _privateConstructorUsedError;
  List<LoginData> get data => throw _privateConstructorUsedError;

  /// Serializes this OtpResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OtpResponseCopyWith<OtpResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OtpResponseCopyWith<$Res> {
  factory $OtpResponseCopyWith(
    OtpResponse value,
    $Res Function(OtpResponse) then,
  ) = _$OtpResponseCopyWithImpl<$Res, OtpResponse>;
  @useResult
  $Res call({
    @_StringConverter() String code,
    @_StringConverter() String status,
    @_StringConverter() String key,
    @_StringConverter() String iv,
    @_StringConverter() String message,
    @JsonKey(name: 'privacy_policy_url')
    @_StringConverter()
    String privacyPolicyUrl,
    @JsonKey(name: 'terms_and_conditions_url')
    @_StringConverter()
    String termsAndConditionsUrl,
    @JsonKey(name: 'how_it_works_url') @_StringConverter() String howItWorksUrl,
    List<LoginData> data,
  });
}

/// @nodoc
class _$OtpResponseCopyWithImpl<$Res, $Val extends OtpResponse>
    implements $OtpResponseCopyWith<$Res> {
  _$OtpResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? key = null,
    Object? iv = null,
    Object? message = null,
    Object? privacyPolicyUrl = null,
    Object? termsAndConditionsUrl = null,
    Object? howItWorksUrl = null,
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
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            iv: null == iv
                ? _value.iv
                : iv // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            privacyPolicyUrl: null == privacyPolicyUrl
                ? _value.privacyPolicyUrl
                : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            termsAndConditionsUrl: null == termsAndConditionsUrl
                ? _value.termsAndConditionsUrl
                : termsAndConditionsUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            howItWorksUrl: null == howItWorksUrl
                ? _value.howItWorksUrl
                : howItWorksUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<LoginData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OtpResponseImplCopyWith<$Res>
    implements $OtpResponseCopyWith<$Res> {
  factory _$$OtpResponseImplCopyWith(
    _$OtpResponseImpl value,
    $Res Function(_$OtpResponseImpl) then,
  ) = __$$OtpResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String code,
    @_StringConverter() String status,
    @_StringConverter() String key,
    @_StringConverter() String iv,
    @_StringConverter() String message,
    @JsonKey(name: 'privacy_policy_url')
    @_StringConverter()
    String privacyPolicyUrl,
    @JsonKey(name: 'terms_and_conditions_url')
    @_StringConverter()
    String termsAndConditionsUrl,
    @JsonKey(name: 'how_it_works_url') @_StringConverter() String howItWorksUrl,
    List<LoginData> data,
  });
}

/// @nodoc
class __$$OtpResponseImplCopyWithImpl<$Res>
    extends _$OtpResponseCopyWithImpl<$Res, _$OtpResponseImpl>
    implements _$$OtpResponseImplCopyWith<$Res> {
  __$$OtpResponseImplCopyWithImpl(
    _$OtpResponseImpl _value,
    $Res Function(_$OtpResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? key = null,
    Object? iv = null,
    Object? message = null,
    Object? privacyPolicyUrl = null,
    Object? termsAndConditionsUrl = null,
    Object? howItWorksUrl = null,
    Object? data = null,
  }) {
    return _then(
      _$OtpResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        iv: null == iv
            ? _value.iv
            : iv // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        privacyPolicyUrl: null == privacyPolicyUrl
            ? _value.privacyPolicyUrl
            : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        termsAndConditionsUrl: null == termsAndConditionsUrl
            ? _value.termsAndConditionsUrl
            : termsAndConditionsUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        howItWorksUrl: null == howItWorksUrl
            ? _value.howItWorksUrl
            : howItWorksUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<LoginData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OtpResponseImpl implements _OtpResponse {
  const _$OtpResponseImpl({
    @_StringConverter() this.code = '',
    @_StringConverter() this.status = '',
    @_StringConverter() this.key = '',
    @_StringConverter() this.iv = '',
    @_StringConverter() this.message = '',
    @JsonKey(name: 'privacy_policy_url')
    @_StringConverter()
    this.privacyPolicyUrl = '',
    @JsonKey(name: 'terms_and_conditions_url')
    @_StringConverter()
    this.termsAndConditionsUrl = '',
    @JsonKey(name: 'how_it_works_url')
    @_StringConverter()
    this.howItWorksUrl = '',
    final List<LoginData> data = const [],
  }) : _data = data;

  factory _$OtpResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$OtpResponseImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String code;
  @override
  @JsonKey()
  @_StringConverter()
  final String status;
  @override
  @JsonKey()
  @_StringConverter()
  final String key;
  @override
  @JsonKey()
  @_StringConverter()
  final String iv;
  @override
  @JsonKey()
  @_StringConverter()
  final String message;
  @override
  @JsonKey(name: 'privacy_policy_url')
  @_StringConverter()
  final String privacyPolicyUrl;
  @override
  @JsonKey(name: 'terms_and_conditions_url')
  @_StringConverter()
  final String termsAndConditionsUrl;
  @override
  @JsonKey(name: 'how_it_works_url')
  @_StringConverter()
  final String howItWorksUrl;
  final List<LoginData> _data;
  @override
  @JsonKey()
  List<LoginData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'OtpResponse(code: $code, status: $status, key: $key, iv: $iv, message: $message, privacyPolicyUrl: $privacyPolicyUrl, termsAndConditionsUrl: $termsAndConditionsUrl, howItWorksUrl: $howItWorksUrl, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OtpResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.iv, iv) || other.iv == iv) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.privacyPolicyUrl, privacyPolicyUrl) ||
                other.privacyPolicyUrl == privacyPolicyUrl) &&
            (identical(other.termsAndConditionsUrl, termsAndConditionsUrl) ||
                other.termsAndConditionsUrl == termsAndConditionsUrl) &&
            (identical(other.howItWorksUrl, howItWorksUrl) ||
                other.howItWorksUrl == howItWorksUrl) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    key,
    iv,
    message,
    privacyPolicyUrl,
    termsAndConditionsUrl,
    howItWorksUrl,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of OtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OtpResponseImplCopyWith<_$OtpResponseImpl> get copyWith =>
      __$$OtpResponseImplCopyWithImpl<_$OtpResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OtpResponseImplToJson(this);
  }
}

abstract class _OtpResponse implements OtpResponse {
  const factory _OtpResponse({
    @_StringConverter() final String code,
    @_StringConverter() final String status,
    @_StringConverter() final String key,
    @_StringConverter() final String iv,
    @_StringConverter() final String message,
    @JsonKey(name: 'privacy_policy_url')
    @_StringConverter()
    final String privacyPolicyUrl,
    @JsonKey(name: 'terms_and_conditions_url')
    @_StringConverter()
    final String termsAndConditionsUrl,
    @JsonKey(name: 'how_it_works_url')
    @_StringConverter()
    final String howItWorksUrl,
    final List<LoginData> data,
  }) = _$OtpResponseImpl;

  factory _OtpResponse.fromJson(Map<String, dynamic> json) =
      _$OtpResponseImpl.fromJson;

  @override
  @_StringConverter()
  String get code;
  @override
  @_StringConverter()
  String get status;
  @override
  @_StringConverter()
  String get key;
  @override
  @_StringConverter()
  String get iv;
  @override
  @_StringConverter()
  String get message;
  @override
  @JsonKey(name: 'privacy_policy_url')
  @_StringConverter()
  String get privacyPolicyUrl;
  @override
  @JsonKey(name: 'terms_and_conditions_url')
  @_StringConverter()
  String get termsAndConditionsUrl;
  @override
  @JsonKey(name: 'how_it_works_url')
  @_StringConverter()
  String get howItWorksUrl;
  @override
  List<LoginData> get data;

  /// Create a copy of OtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OtpResponseImplCopyWith<_$OtpResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LoginData _$LoginDataFromJson(Map<String, dynamic> json) {
  return _LoginData.fromJson(json);
}

/// @nodoc
mixin _$LoginData {
  @_StringConverter()
  String get token => throw _privateConstructorUsedError;
  @_StringConverter()
  String get id => throw _privateConstructorUsedError;
  @_StringConverter()
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'encryption_key')
  @_StringConverter()
  String get encryptionKey => throw _privateConstructorUsedError;
  @JsonKey(name: 'mobile_no')
  @_StringConverter()
  String get mobileNo => throw _privateConstructorUsedError;
  @_StringConverter()
  String get email => throw _privateConstructorUsedError;
  @_StringConverter()
  String get address => throw _privateConstructorUsedError;
  @JsonKey(name: 'state_id')
  @_StringConverter()
  String get stateId => throw _privateConstructorUsedError;
  @JsonKey(name: 'district_id')
  @_StringConverter()
  String get districtId => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_image')
  @_StringConverter()
  String get profileImage => throw _privateConstructorUsedError;
  @_StringConverter()
  String get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'company_name')
  @_StringConverter()
  String get companyName => throw _privateConstructorUsedError;
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId => throw _privateConstructorUsedError;
  @_StringConverter()
  String get role => throw _privateConstructorUsedError;
  @_StringConverter()
  String get otp => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_logged_in')
  @_IntConverter()
  int get isLoggedIn => throw _privateConstructorUsedError;

  /// Serializes this LoginData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginDataCopyWith<LoginData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginDataCopyWith<$Res> {
  factory $LoginDataCopyWith(LoginData value, $Res Function(LoginData) then) =
      _$LoginDataCopyWithImpl<$Res, LoginData>;
  @useResult
  $Res call({
    @_StringConverter() String token,
    @_StringConverter() String id,
    @_StringConverter() String name,
    @JsonKey(name: 'encryption_key') @_StringConverter() String encryptionKey,
    @JsonKey(name: 'mobile_no') @_StringConverter() String mobileNo,
    @_StringConverter() String email,
    @_StringConverter() String address,
    @JsonKey(name: 'state_id') @_StringConverter() String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() String districtId,
    @JsonKey(name: 'profile_image') @_StringConverter() String profileImage,
    @_StringConverter() String designation,
    @JsonKey(name: 'company_name') @_StringConverter() String companyName,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
    @_StringConverter() String role,
    @_StringConverter() String otp,
    @JsonKey(name: 'is_logged_in') @_IntConverter() int isLoggedIn,
  });
}

/// @nodoc
class _$LoginDataCopyWithImpl<$Res, $Val extends LoginData>
    implements $LoginDataCopyWith<$Res> {
  _$LoginDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? id = null,
    Object? name = null,
    Object? encryptionKey = null,
    Object? mobileNo = null,
    Object? email = null,
    Object? address = null,
    Object? stateId = null,
    Object? districtId = null,
    Object? profileImage = null,
    Object? designation = null,
    Object? companyName = null,
    Object? roleId = null,
    Object? role = null,
    Object? otp = null,
    Object? isLoggedIn = null,
  }) {
    return _then(
      _value.copyWith(
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            encryptionKey: null == encryptionKey
                ? _value.encryptionKey
                : encryptionKey // ignore: cast_nullable_to_non_nullable
                      as String,
            mobileNo: null == mobileNo
                ? _value.mobileNo
                : mobileNo // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            stateId: null == stateId
                ? _value.stateId
                : stateId // ignore: cast_nullable_to_non_nullable
                      as String,
            districtId: null == districtId
                ? _value.districtId
                : districtId // ignore: cast_nullable_to_non_nullable
                      as String,
            profileImage: null == profileImage
                ? _value.profileImage
                : profileImage // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            companyName: null == companyName
                ? _value.companyName
                : companyName // ignore: cast_nullable_to_non_nullable
                      as String,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            otp: null == otp
                ? _value.otp
                : otp // ignore: cast_nullable_to_non_nullable
                      as String,
            isLoggedIn: null == isLoggedIn
                ? _value.isLoggedIn
                : isLoggedIn // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LoginDataImplCopyWith<$Res>
    implements $LoginDataCopyWith<$Res> {
  factory _$$LoginDataImplCopyWith(
    _$LoginDataImpl value,
    $Res Function(_$LoginDataImpl) then,
  ) = __$$LoginDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @_StringConverter() String token,
    @_StringConverter() String id,
    @_StringConverter() String name,
    @JsonKey(name: 'encryption_key') @_StringConverter() String encryptionKey,
    @JsonKey(name: 'mobile_no') @_StringConverter() String mobileNo,
    @_StringConverter() String email,
    @_StringConverter() String address,
    @JsonKey(name: 'state_id') @_StringConverter() String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() String districtId,
    @JsonKey(name: 'profile_image') @_StringConverter() String profileImage,
    @_StringConverter() String designation,
    @JsonKey(name: 'company_name') @_StringConverter() String companyName,
    @JsonKey(name: 'role_id') @_StringConverter() String roleId,
    @_StringConverter() String role,
    @_StringConverter() String otp,
    @JsonKey(name: 'is_logged_in') @_IntConverter() int isLoggedIn,
  });
}

/// @nodoc
class __$$LoginDataImplCopyWithImpl<$Res>
    extends _$LoginDataCopyWithImpl<$Res, _$LoginDataImpl>
    implements _$$LoginDataImplCopyWith<$Res> {
  __$$LoginDataImplCopyWithImpl(
    _$LoginDataImpl _value,
    $Res Function(_$LoginDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? id = null,
    Object? name = null,
    Object? encryptionKey = null,
    Object? mobileNo = null,
    Object? email = null,
    Object? address = null,
    Object? stateId = null,
    Object? districtId = null,
    Object? profileImage = null,
    Object? designation = null,
    Object? companyName = null,
    Object? roleId = null,
    Object? role = null,
    Object? otp = null,
    Object? isLoggedIn = null,
  }) {
    return _then(
      _$LoginDataImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        encryptionKey: null == encryptionKey
            ? _value.encryptionKey
            : encryptionKey // ignore: cast_nullable_to_non_nullable
                  as String,
        mobileNo: null == mobileNo
            ? _value.mobileNo
            : mobileNo // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        stateId: null == stateId
            ? _value.stateId
            : stateId // ignore: cast_nullable_to_non_nullable
                  as String,
        districtId: null == districtId
            ? _value.districtId
            : districtId // ignore: cast_nullable_to_non_nullable
                  as String,
        profileImage: null == profileImage
            ? _value.profileImage
            : profileImage // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        companyName: null == companyName
            ? _value.companyName
            : companyName // ignore: cast_nullable_to_non_nullable
                  as String,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        otp: null == otp
            ? _value.otp
            : otp // ignore: cast_nullable_to_non_nullable
                  as String,
        isLoggedIn: null == isLoggedIn
            ? _value.isLoggedIn
            : isLoggedIn // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginDataImpl implements _LoginData {
  const _$LoginDataImpl({
    @_StringConverter() this.token = '',
    @_StringConverter() this.id = '',
    @_StringConverter() this.name = '',
    @JsonKey(name: 'encryption_key')
    @_StringConverter()
    this.encryptionKey = '',
    @JsonKey(name: 'mobile_no') @_StringConverter() this.mobileNo = '',
    @_StringConverter() this.email = '',
    @_StringConverter() this.address = '',
    @JsonKey(name: 'state_id') @_StringConverter() this.stateId = '',
    @JsonKey(name: 'district_id') @_StringConverter() this.districtId = '',
    @JsonKey(name: 'profile_image') @_StringConverter() this.profileImage = '',
    @_StringConverter() this.designation = '',
    @JsonKey(name: 'company_name') @_StringConverter() this.companyName = '',
    @JsonKey(name: 'role_id') @_StringConverter() this.roleId = '',
    @_StringConverter() this.role = '',
    @_StringConverter() this.otp = '',
    @JsonKey(name: 'is_logged_in') @_IntConverter() this.isLoggedIn = 0,
  });

  factory _$LoginDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginDataImplFromJson(json);

  @override
  @JsonKey()
  @_StringConverter()
  final String token;
  @override
  @JsonKey()
  @_StringConverter()
  final String id;
  @override
  @JsonKey()
  @_StringConverter()
  final String name;
  @override
  @JsonKey(name: 'encryption_key')
  @_StringConverter()
  final String encryptionKey;
  @override
  @JsonKey(name: 'mobile_no')
  @_StringConverter()
  final String mobileNo;
  @override
  @JsonKey()
  @_StringConverter()
  final String email;
  @override
  @JsonKey()
  @_StringConverter()
  final String address;
  @override
  @JsonKey(name: 'state_id')
  @_StringConverter()
  final String stateId;
  @override
  @JsonKey(name: 'district_id')
  @_StringConverter()
  final String districtId;
  @override
  @JsonKey(name: 'profile_image')
  @_StringConverter()
  final String profileImage;
  @override
  @JsonKey()
  @_StringConverter()
  final String designation;
  @override
  @JsonKey(name: 'company_name')
  @_StringConverter()
  final String companyName;
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  final String roleId;
  @override
  @JsonKey()
  @_StringConverter()
  final String role;
  @override
  @JsonKey()
  @_StringConverter()
  final String otp;
  @override
  @JsonKey(name: 'is_logged_in')
  @_IntConverter()
  final int isLoggedIn;

  @override
  String toString() {
    return 'LoginData(token: $token, id: $id, name: $name, encryptionKey: $encryptionKey, mobileNo: $mobileNo, email: $email, address: $address, stateId: $stateId, districtId: $districtId, profileImage: $profileImage, designation: $designation, companyName: $companyName, roleId: $roleId, role: $role, otp: $otp, isLoggedIn: $isLoggedIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginDataImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.encryptionKey, encryptionKey) ||
                other.encryptionKey == encryptionKey) &&
            (identical(other.mobileNo, mobileNo) ||
                other.mobileNo == mobileNo) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.stateId, stateId) || other.stateId == stateId) &&
            (identical(other.districtId, districtId) ||
                other.districtId == districtId) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.isLoggedIn, isLoggedIn) ||
                other.isLoggedIn == isLoggedIn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    token,
    id,
    name,
    encryptionKey,
    mobileNo,
    email,
    address,
    stateId,
    districtId,
    profileImage,
    designation,
    companyName,
    roleId,
    role,
    otp,
    isLoggedIn,
  );

  /// Create a copy of LoginData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginDataImplCopyWith<_$LoginDataImpl> get copyWith =>
      __$$LoginDataImplCopyWithImpl<_$LoginDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginDataImplToJson(this);
  }
}

abstract class _LoginData implements LoginData {
  const factory _LoginData({
    @_StringConverter() final String token,
    @_StringConverter() final String id,
    @_StringConverter() final String name,
    @JsonKey(name: 'encryption_key')
    @_StringConverter()
    final String encryptionKey,
    @JsonKey(name: 'mobile_no') @_StringConverter() final String mobileNo,
    @_StringConverter() final String email,
    @_StringConverter() final String address,
    @JsonKey(name: 'state_id') @_StringConverter() final String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() final String districtId,
    @JsonKey(name: 'profile_image')
    @_StringConverter()
    final String profileImage,
    @_StringConverter() final String designation,
    @JsonKey(name: 'company_name') @_StringConverter() final String companyName,
    @JsonKey(name: 'role_id') @_StringConverter() final String roleId,
    @_StringConverter() final String role,
    @_StringConverter() final String otp,
    @JsonKey(name: 'is_logged_in') @_IntConverter() final int isLoggedIn,
  }) = _$LoginDataImpl;

  factory _LoginData.fromJson(Map<String, dynamic> json) =
      _$LoginDataImpl.fromJson;

  @override
  @_StringConverter()
  String get token;
  @override
  @_StringConverter()
  String get id;
  @override
  @_StringConverter()
  String get name;
  @override
  @JsonKey(name: 'encryption_key')
  @_StringConverter()
  String get encryptionKey;
  @override
  @JsonKey(name: 'mobile_no')
  @_StringConverter()
  String get mobileNo;
  @override
  @_StringConverter()
  String get email;
  @override
  @_StringConverter()
  String get address;
  @override
  @JsonKey(name: 'state_id')
  @_StringConverter()
  String get stateId;
  @override
  @JsonKey(name: 'district_id')
  @_StringConverter()
  String get districtId;
  @override
  @JsonKey(name: 'profile_image')
  @_StringConverter()
  String get profileImage;
  @override
  @_StringConverter()
  String get designation;
  @override
  @JsonKey(name: 'company_name')
  @_StringConverter()
  String get companyName;
  @override
  @JsonKey(name: 'role_id')
  @_StringConverter()
  String get roleId;
  @override
  @_StringConverter()
  String get role;
  @override
  @_StringConverter()
  String get otp;
  @override
  @JsonKey(name: 'is_logged_in')
  @_IntConverter()
  int get isLoggedIn;

  /// Create a copy of LoginData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginDataImplCopyWith<_$LoginDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

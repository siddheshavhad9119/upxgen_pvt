// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_otp_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VerifyOtpResponse _$VerifyOtpResponseFromJson(Map<String, dynamic> json) {
  return _VerifyOtpResponse.fromJson(json);
}

/// @nodoc
mixin _$VerifyOtpResponse {
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  @JsonKey(fromJson: intOrStringToString)
  String get otp => throw _privateConstructorUsedError;
  @JsonKey(name: 'role_id', fromJson: intOrStringToString)
  String get roleId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: intOrStringToString)
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
  String get isLoggedIn => throw _privateConstructorUsedError;
  int get code => throw _privateConstructorUsedError;
  List<VerifyData> get data => throw _privateConstructorUsedError;

  /// Serializes this VerifyOtpResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VerifyOtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VerifyOtpResponseCopyWith<VerifyOtpResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyOtpResponseCopyWith<$Res> {
  factory $VerifyOtpResponseCopyWith(
    VerifyOtpResponse value,
    $Res Function(VerifyOtpResponse) then,
  ) = _$VerifyOtpResponseCopyWithImpl<$Res, VerifyOtpResponse>;
  @useResult
  $Res call({
    String status,
    String message,
    @JsonKey(fromJson: intOrStringToString) String otp,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString) String roleId,
    @JsonKey(name: 'user_id', fromJson: intOrStringToString) String userId,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    String isLoggedIn,
    int code,
    List<VerifyData> data,
  });
}

/// @nodoc
class _$VerifyOtpResponseCopyWithImpl<$Res, $Val extends VerifyOtpResponse>
    implements $VerifyOtpResponseCopyWith<$Res> {
  _$VerifyOtpResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VerifyOtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? otp = null,
    Object? roleId = null,
    Object? userId = null,
    Object? isLoggedIn = null,
    Object? code = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            otp: null == otp
                ? _value.otp
                : otp // ignore: cast_nullable_to_non_nullable
                      as String,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            isLoggedIn: null == isLoggedIn
                ? _value.isLoggedIn
                : isLoggedIn // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<VerifyData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VerifyOtpResponseImplCopyWith<$Res>
    implements $VerifyOtpResponseCopyWith<$Res> {
  factory _$$VerifyOtpResponseImplCopyWith(
    _$VerifyOtpResponseImpl value,
    $Res Function(_$VerifyOtpResponseImpl) then,
  ) = __$$VerifyOtpResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String status,
    String message,
    @JsonKey(fromJson: intOrStringToString) String otp,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString) String roleId,
    @JsonKey(name: 'user_id', fromJson: intOrStringToString) String userId,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    String isLoggedIn,
    int code,
    List<VerifyData> data,
  });
}

/// @nodoc
class __$$VerifyOtpResponseImplCopyWithImpl<$Res>
    extends _$VerifyOtpResponseCopyWithImpl<$Res, _$VerifyOtpResponseImpl>
    implements _$$VerifyOtpResponseImplCopyWith<$Res> {
  __$$VerifyOtpResponseImplCopyWithImpl(
    _$VerifyOtpResponseImpl _value,
    $Res Function(_$VerifyOtpResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VerifyOtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? otp = null,
    Object? roleId = null,
    Object? userId = null,
    Object? isLoggedIn = null,
    Object? code = null,
    Object? data = null,
  }) {
    return _then(
      _$VerifyOtpResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        otp: null == otp
            ? _value.otp
            : otp // ignore: cast_nullable_to_non_nullable
                  as String,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        isLoggedIn: null == isLoggedIn
            ? _value.isLoggedIn
            : isLoggedIn // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<VerifyData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyOtpResponseImpl implements _VerifyOtpResponse {
  const _$VerifyOtpResponseImpl({
    required this.status,
    required this.message,
    @JsonKey(fromJson: intOrStringToString) required this.otp,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString)
    required this.roleId,
    @JsonKey(name: 'user_id', fromJson: intOrStringToString)
    required this.userId,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    required this.isLoggedIn,
    required this.code,
    required final List<VerifyData> data,
  }) : _data = data;

  factory _$VerifyOtpResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyOtpResponseImplFromJson(json);

  @override
  final String status;
  @override
  final String message;
  @override
  @JsonKey(fromJson: intOrStringToString)
  final String otp;
  @override
  @JsonKey(name: 'role_id', fromJson: intOrStringToString)
  final String roleId;
  @override
  @JsonKey(name: 'user_id', fromJson: intOrStringToString)
  final String userId;
  @override
  @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
  final String isLoggedIn;
  @override
  final int code;
  final List<VerifyData> _data;
  @override
  List<VerifyData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'VerifyOtpResponse(status: $status, message: $message, otp: $otp, roleId: $roleId, userId: $userId, isLoggedIn: $isLoggedIn, code: $code, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.isLoggedIn, isLoggedIn) ||
                other.isLoggedIn == isLoggedIn) &&
            (identical(other.code, code) || other.code == code) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    message,
    otp,
    roleId,
    userId,
    isLoggedIn,
    code,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of VerifyOtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpResponseImplCopyWith<_$VerifyOtpResponseImpl> get copyWith =>
      __$$VerifyOtpResponseImplCopyWithImpl<_$VerifyOtpResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyOtpResponseImplToJson(this);
  }
}

abstract class _VerifyOtpResponse implements VerifyOtpResponse {
  const factory _VerifyOtpResponse({
    required final String status,
    required final String message,
    @JsonKey(fromJson: intOrStringToString) required final String otp,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString)
    required final String roleId,
    @JsonKey(name: 'user_id', fromJson: intOrStringToString)
    required final String userId,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    required final String isLoggedIn,
    required final int code,
    required final List<VerifyData> data,
  }) = _$VerifyOtpResponseImpl;

  factory _VerifyOtpResponse.fromJson(Map<String, dynamic> json) =
      _$VerifyOtpResponseImpl.fromJson;

  @override
  String get status;
  @override
  String get message;
  @override
  @JsonKey(fromJson: intOrStringToString)
  String get otp;
  @override
  @JsonKey(name: 'role_id', fromJson: intOrStringToString)
  String get roleId;
  @override
  @JsonKey(name: 'user_id', fromJson: intOrStringToString)
  String get userId;
  @override
  @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
  String get isLoggedIn;
  @override
  int get code;
  @override
  List<VerifyData> get data;

  /// Create a copy of VerifyOtpResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyOtpResponseImplCopyWith<_$VerifyOtpResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VerifyData _$VerifyDataFromJson(Map<String, dynamic> json) {
  return _VerifyData.fromJson(json);
}

/// @nodoc
mixin _$VerifyData {
  String get token => throw _privateConstructorUsedError;
  @JsonKey(fromJson: intOrStringToString)
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'encryption_key')
  String get encryptionKey => throw _privateConstructorUsedError;
  @JsonKey(name: 'mobile_no')
  String get mobileNo => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  @JsonKey(name: 'state_id', fromJson: intOrStringToString)
  String get stateId => throw _privateConstructorUsedError;
  @JsonKey(name: 'district_id', fromJson: intOrStringToString)
  String get districtId => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_image')
  String get profileImage => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'company_name')
  String get companyName => throw _privateConstructorUsedError;
  @JsonKey(name: 'role_id', fromJson: intOrStringToString)
  String get roleId => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  @JsonKey(fromJson: intOrStringToString)
  String get otp => throw _privateConstructorUsedError;
  @JsonKey(name: 'coin_count', fromJson: intOrStringToString)
  String get coinCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
  String get isLoggedIn => throw _privateConstructorUsedError;

  /// Serializes this VerifyData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VerifyData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VerifyDataCopyWith<VerifyData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyDataCopyWith<$Res> {
  factory $VerifyDataCopyWith(
    VerifyData value,
    $Res Function(VerifyData) then,
  ) = _$VerifyDataCopyWithImpl<$Res, VerifyData>;
  @useResult
  $Res call({
    String token,
    @JsonKey(fromJson: intOrStringToString) String id,
    String name,
    @JsonKey(name: 'encryption_key') String encryptionKey,
    @JsonKey(name: 'mobile_no') String mobileNo,
    String email,
    String address,
    @JsonKey(name: 'state_id', fromJson: intOrStringToString) String stateId,
    @JsonKey(name: 'district_id', fromJson: intOrStringToString)
    String districtId,
    @JsonKey(name: 'profile_image') String profileImage,
    String designation,
    @JsonKey(name: 'company_name') String companyName,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString) String roleId,
    String role,
    @JsonKey(fromJson: intOrStringToString) String otp,
    @JsonKey(name: 'coin_count', fromJson: intOrStringToString)
    String coinCount,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    String isLoggedIn,
  });
}

/// @nodoc
class _$VerifyDataCopyWithImpl<$Res, $Val extends VerifyData>
    implements $VerifyDataCopyWith<$Res> {
  _$VerifyDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VerifyData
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
    Object? coinCount = null,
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
            coinCount: null == coinCount
                ? _value.coinCount
                : coinCount // ignore: cast_nullable_to_non_nullable
                      as String,
            isLoggedIn: null == isLoggedIn
                ? _value.isLoggedIn
                : isLoggedIn // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VerifyDataImplCopyWith<$Res>
    implements $VerifyDataCopyWith<$Res> {
  factory _$$VerifyDataImplCopyWith(
    _$VerifyDataImpl value,
    $Res Function(_$VerifyDataImpl) then,
  ) = __$$VerifyDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String token,
    @JsonKey(fromJson: intOrStringToString) String id,
    String name,
    @JsonKey(name: 'encryption_key') String encryptionKey,
    @JsonKey(name: 'mobile_no') String mobileNo,
    String email,
    String address,
    @JsonKey(name: 'state_id', fromJson: intOrStringToString) String stateId,
    @JsonKey(name: 'district_id', fromJson: intOrStringToString)
    String districtId,
    @JsonKey(name: 'profile_image') String profileImage,
    String designation,
    @JsonKey(name: 'company_name') String companyName,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString) String roleId,
    String role,
    @JsonKey(fromJson: intOrStringToString) String otp,
    @JsonKey(name: 'coin_count', fromJson: intOrStringToString)
    String coinCount,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    String isLoggedIn,
  });
}

/// @nodoc
class __$$VerifyDataImplCopyWithImpl<$Res>
    extends _$VerifyDataCopyWithImpl<$Res, _$VerifyDataImpl>
    implements _$$VerifyDataImplCopyWith<$Res> {
  __$$VerifyDataImplCopyWithImpl(
    _$VerifyDataImpl _value,
    $Res Function(_$VerifyDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VerifyData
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
    Object? coinCount = null,
    Object? isLoggedIn = null,
  }) {
    return _then(
      _$VerifyDataImpl(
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
        coinCount: null == coinCount
            ? _value.coinCount
            : coinCount // ignore: cast_nullable_to_non_nullable
                  as String,
        isLoggedIn: null == isLoggedIn
            ? _value.isLoggedIn
            : isLoggedIn // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyDataImpl implements _VerifyData {
  const _$VerifyDataImpl({
    required this.token,
    @JsonKey(fromJson: intOrStringToString) required this.id,
    required this.name,
    @JsonKey(name: 'encryption_key') required this.encryptionKey,
    @JsonKey(name: 'mobile_no') required this.mobileNo,
    required this.email,
    required this.address,
    @JsonKey(name: 'state_id', fromJson: intOrStringToString)
    required this.stateId,
    @JsonKey(name: 'district_id', fromJson: intOrStringToString)
    required this.districtId,
    @JsonKey(name: 'profile_image') required this.profileImage,
    required this.designation,
    @JsonKey(name: 'company_name') required this.companyName,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString)
    required this.roleId,
    required this.role,
    @JsonKey(fromJson: intOrStringToString) required this.otp,
    @JsonKey(name: 'coin_count', fromJson: intOrStringToString)
    required this.coinCount,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    required this.isLoggedIn,
  });

  factory _$VerifyDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyDataImplFromJson(json);

  @override
  final String token;
  @override
  @JsonKey(fromJson: intOrStringToString)
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'encryption_key')
  final String encryptionKey;
  @override
  @JsonKey(name: 'mobile_no')
  final String mobileNo;
  @override
  final String email;
  @override
  final String address;
  @override
  @JsonKey(name: 'state_id', fromJson: intOrStringToString)
  final String stateId;
  @override
  @JsonKey(name: 'district_id', fromJson: intOrStringToString)
  final String districtId;
  @override
  @JsonKey(name: 'profile_image')
  final String profileImage;
  @override
  final String designation;
  @override
  @JsonKey(name: 'company_name')
  final String companyName;
  @override
  @JsonKey(name: 'role_id', fromJson: intOrStringToString)
  final String roleId;
  @override
  final String role;
  @override
  @JsonKey(fromJson: intOrStringToString)
  final String otp;
  @override
  @JsonKey(name: 'coin_count', fromJson: intOrStringToString)
  final String coinCount;
  @override
  @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
  final String isLoggedIn;

  @override
  String toString() {
    return 'VerifyData(token: $token, id: $id, name: $name, encryptionKey: $encryptionKey, mobileNo: $mobileNo, email: $email, address: $address, stateId: $stateId, districtId: $districtId, profileImage: $profileImage, designation: $designation, companyName: $companyName, roleId: $roleId, role: $role, otp: $otp, coinCount: $coinCount, isLoggedIn: $isLoggedIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyDataImpl &&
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
            (identical(other.coinCount, coinCount) ||
                other.coinCount == coinCount) &&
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
    coinCount,
    isLoggedIn,
  );

  /// Create a copy of VerifyData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyDataImplCopyWith<_$VerifyDataImpl> get copyWith =>
      __$$VerifyDataImplCopyWithImpl<_$VerifyDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyDataImplToJson(this);
  }
}

abstract class _VerifyData implements VerifyData {
  const factory _VerifyData({
    required final String token,
    @JsonKey(fromJson: intOrStringToString) required final String id,
    required final String name,
    @JsonKey(name: 'encryption_key') required final String encryptionKey,
    @JsonKey(name: 'mobile_no') required final String mobileNo,
    required final String email,
    required final String address,
    @JsonKey(name: 'state_id', fromJson: intOrStringToString)
    required final String stateId,
    @JsonKey(name: 'district_id', fromJson: intOrStringToString)
    required final String districtId,
    @JsonKey(name: 'profile_image') required final String profileImage,
    required final String designation,
    @JsonKey(name: 'company_name') required final String companyName,
    @JsonKey(name: 'role_id', fromJson: intOrStringToString)
    required final String roleId,
    required final String role,
    @JsonKey(fromJson: intOrStringToString) required final String otp,
    @JsonKey(name: 'coin_count', fromJson: intOrStringToString)
    required final String coinCount,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
    required final String isLoggedIn,
  }) = _$VerifyDataImpl;

  factory _VerifyData.fromJson(Map<String, dynamic> json) =
      _$VerifyDataImpl.fromJson;

  @override
  String get token;
  @override
  @JsonKey(fromJson: intOrStringToString)
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'encryption_key')
  String get encryptionKey;
  @override
  @JsonKey(name: 'mobile_no')
  String get mobileNo;
  @override
  String get email;
  @override
  String get address;
  @override
  @JsonKey(name: 'state_id', fromJson: intOrStringToString)
  String get stateId;
  @override
  @JsonKey(name: 'district_id', fromJson: intOrStringToString)
  String get districtId;
  @override
  @JsonKey(name: 'profile_image')
  String get profileImage;
  @override
  String get designation;
  @override
  @JsonKey(name: 'company_name')
  String get companyName;
  @override
  @JsonKey(name: 'role_id', fromJson: intOrStringToString)
  String get roleId;
  @override
  String get role;
  @override
  @JsonKey(fromJson: intOrStringToString)
  String get otp;
  @override
  @JsonKey(name: 'coin_count', fromJson: intOrStringToString)
  String get coinCount;
  @override
  @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString)
  String get isLoggedIn;

  /// Create a copy of VerifyData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyDataImplCopyWith<_$VerifyDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

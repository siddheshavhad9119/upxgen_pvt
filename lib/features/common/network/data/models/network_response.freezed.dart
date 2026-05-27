// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Network _$NetworkFromJson(Map<String, dynamic> json) {
  return _Network.fromJson(json);
}

/// @nodoc
mixin _$Network {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get institution => throw _privateConstructorUsedError;
  dynamic get imageUrl => throw _privateConstructorUsedError;

  /// Serializes this Network to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Network
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkCopyWith<Network> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkCopyWith<$Res> {
  factory $NetworkCopyWith(Network value, $Res Function(Network) then) =
      _$NetworkCopyWithImpl<$Res, Network>;
  @useResult
  $Res call({
    String name,
    String description,
    String institution,
    dynamic imageUrl,
  });
}

/// @nodoc
class _$NetworkCopyWithImpl<$Res, $Val extends Network>
    implements $NetworkCopyWith<$Res> {
  _$NetworkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Network
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? institution = null,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            institution: null == institution
                ? _value.institution
                : institution // ignore: cast_nullable_to_non_nullable
                      as String,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as dynamic,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NetworkImplCopyWith<$Res> implements $NetworkCopyWith<$Res> {
  factory _$$NetworkImplCopyWith(
    _$NetworkImpl value,
    $Res Function(_$NetworkImpl) then,
  ) = __$$NetworkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String description,
    String institution,
    dynamic imageUrl,
  });
}

/// @nodoc
class __$$NetworkImplCopyWithImpl<$Res>
    extends _$NetworkCopyWithImpl<$Res, _$NetworkImpl>
    implements _$$NetworkImplCopyWith<$Res> {
  __$$NetworkImplCopyWithImpl(
    _$NetworkImpl _value,
    $Res Function(_$NetworkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Network
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? institution = null,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _$NetworkImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        institution: null == institution
            ? _value.institution
            : institution // ignore: cast_nullable_to_non_nullable
                  as String,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as dynamic,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkImpl implements _Network {
  const _$NetworkImpl({
    this.name = '',
    this.description = '',
    this.institution = '',
    this.imageUrl,
  });

  factory _$NetworkImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkImplFromJson(json);

  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String institution;
  @override
  final dynamic imageUrl;

  @override
  String toString() {
    return 'Network(name: $name, description: $description, institution: $institution, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.institution, institution) ||
                other.institution == institution) &&
            const DeepCollectionEquality().equals(other.imageUrl, imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    institution,
    const DeepCollectionEquality().hash(imageUrl),
  );

  /// Create a copy of Network
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkImplCopyWith<_$NetworkImpl> get copyWith =>
      __$$NetworkImplCopyWithImpl<_$NetworkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkImplToJson(this);
  }
}

abstract class _Network implements Network {
  const factory _Network({
    final String name,
    final String description,
    final String institution,
    final dynamic imageUrl,
  }) = _$NetworkImpl;

  factory _Network.fromJson(Map<String, dynamic> json) = _$NetworkImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String get institution;
  @override
  dynamic get imageUrl;

  /// Create a copy of Network
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkImplCopyWith<_$NetworkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NetworkResponse _$NetworkResponseFromJson(Map<String, dynamic> json) {
  return _NetworkResponse.fromJson(json);
}

/// @nodoc
mixin _$NetworkResponse {
  @JsonKey(fromJson: _strFromJson)
  String get code => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get count => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get message => throw _privateConstructorUsedError;
  int? get position => throw _privateConstructorUsedError;
  List<NetworkData> get data => throw _privateConstructorUsedError;

  /// Serializes this NetworkResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkResponseCopyWith<NetworkResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkResponseCopyWith<$Res> {
  factory $NetworkResponseCopyWith(
    NetworkResponse value,
    $Res Function(NetworkResponse) then,
  ) = _$NetworkResponseCopyWithImpl<$Res, NetworkResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _strFromJson) String code,
    @JsonKey(fromJson: _strFromJson) String status,
    @JsonKey(fromJson: _strFromJson) String count,
    @JsonKey(fromJson: _strFromJson) String message,
    int? position,
    List<NetworkData> data,
  });
}

/// @nodoc
class _$NetworkResponseCopyWithImpl<$Res, $Val extends NetworkResponse>
    implements $NetworkResponseCopyWith<$Res> {
  _$NetworkResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? count = null,
    Object? message = null,
    Object? position = freezed,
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
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            position: freezed == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as int?,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<NetworkData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NetworkResponseImplCopyWith<$Res>
    implements $NetworkResponseCopyWith<$Res> {
  factory _$$NetworkResponseImplCopyWith(
    _$NetworkResponseImpl value,
    $Res Function(_$NetworkResponseImpl) then,
  ) = __$$NetworkResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _strFromJson) String code,
    @JsonKey(fromJson: _strFromJson) String status,
    @JsonKey(fromJson: _strFromJson) String count,
    @JsonKey(fromJson: _strFromJson) String message,
    int? position,
    List<NetworkData> data,
  });
}

/// @nodoc
class __$$NetworkResponseImplCopyWithImpl<$Res>
    extends _$NetworkResponseCopyWithImpl<$Res, _$NetworkResponseImpl>
    implements _$$NetworkResponseImplCopyWith<$Res> {
  __$$NetworkResponseImplCopyWithImpl(
    _$NetworkResponseImpl _value,
    $Res Function(_$NetworkResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? count = null,
    Object? message = null,
    Object? position = freezed,
    Object? data = null,
  }) {
    return _then(
      _$NetworkResponseImpl(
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
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        position: freezed == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<NetworkData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkResponseImpl implements _NetworkResponse {
  const _$NetworkResponseImpl({
    @JsonKey(fromJson: _strFromJson) this.code = '',
    @JsonKey(fromJson: _strFromJson) this.status = '',
    @JsonKey(fromJson: _strFromJson) this.count = '',
    @JsonKey(fromJson: _strFromJson) this.message = '',
    this.position,
    final List<NetworkData> data = const [],
  }) : _data = data;

  factory _$NetworkResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _strFromJson)
  final String code;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String status;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String count;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String message;
  @override
  final int? position;
  final List<NetworkData> _data;
  @override
  @JsonKey()
  List<NetworkData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'NetworkResponse(code: $code, status: $status, count: $count, message: $message, position: $position, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.position, position) ||
                other.position == position) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    count,
    message,
    position,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkResponseImplCopyWith<_$NetworkResponseImpl> get copyWith =>
      __$$NetworkResponseImplCopyWithImpl<_$NetworkResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkResponseImplToJson(this);
  }
}

abstract class _NetworkResponse implements NetworkResponse {
  const factory _NetworkResponse({
    @JsonKey(fromJson: _strFromJson) final String code,
    @JsonKey(fromJson: _strFromJson) final String status,
    @JsonKey(fromJson: _strFromJson) final String count,
    @JsonKey(fromJson: _strFromJson) final String message,
    final int? position,
    final List<NetworkData> data,
  }) = _$NetworkResponseImpl;

  factory _NetworkResponse.fromJson(Map<String, dynamic> json) =
      _$NetworkResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _strFromJson)
  String get code;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get status;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get count;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get message;
  @override
  int? get position;
  @override
  List<NetworkData> get data;

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkResponseImplCopyWith<_$NetworkResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NetworkData _$NetworkDataFromJson(Map<String, dynamic> json) {
  return _NetworkData.fromJson(json);
}

/// @nodoc
mixin _$NetworkData {
  @JsonKey(fromJson: _strFromJson)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get role_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get profile_image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get designation => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_designation => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get email => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get address => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get college_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get emp_company_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get skill => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get company_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_company_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get request_status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get network_connection_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get network_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get block_status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get pincode => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get aadhar_image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get state_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get district_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get mentor_skill => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get mentor_education => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get mentor_specialization => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get mentor_experience => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_profile_image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _strFromJson)
  String get category_id => throw _privateConstructorUsedError;

  /// Serializes this NetworkData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkDataCopyWith<NetworkData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkDataCopyWith<$Res> {
  factory $NetworkDataCopyWith(
    NetworkData value,
    $Res Function(NetworkData) then,
  ) = _$NetworkDataCopyWithImpl<$Res, NetworkData>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _strFromJson) String id,
    @JsonKey(fromJson: _strFromJson) String role_id,
    @JsonKey(fromJson: _strFromJson) String name,
    @JsonKey(fromJson: _strFromJson) String profile_image,
    @JsonKey(fromJson: _strFromJson) String designation,
    @JsonKey(fromJson: _strFromJson) String connected_user_designation,
    @JsonKey(fromJson: _strFromJson) String email,
    @JsonKey(fromJson: _strFromJson) String address,
    @JsonKey(fromJson: _strFromJson) String college_name,
    @JsonKey(fromJson: _strFromJson) String emp_company_name,
    @JsonKey(fromJson: _strFromJson) String skill,
    @JsonKey(fromJson: _strFromJson) String company_name,
    @JsonKey(fromJson: _strFromJson) String connected_user_company_name,
    @JsonKey(fromJson: _strFromJson) String request_status,
    @JsonKey(fromJson: _strFromJson) String network_connection_id,
    @JsonKey(fromJson: _strFromJson) String network_id,
    @JsonKey(fromJson: _strFromJson) String connected_user_id,
    @JsonKey(fromJson: _strFromJson) String connected_user_name,
    @JsonKey(fromJson: _strFromJson) String block_status,
    @JsonKey(fromJson: _strFromJson) String pincode,
    @JsonKey(fromJson: _strFromJson) String aadhar_image,
    @JsonKey(fromJson: _strFromJson) String state_name,
    @JsonKey(fromJson: _strFromJson) String district_name,
    @JsonKey(fromJson: _strFromJson) String mentor_skill,
    @JsonKey(fromJson: _strFromJson) String mentor_education,
    @JsonKey(fromJson: _strFromJson) String mentor_specialization,
    @JsonKey(fromJson: _strFromJson) String mentor_experience,
    @JsonKey(fromJson: _strFromJson) String connected_user_profile_image,
    @JsonKey(fromJson: _strFromJson) String category_id,
  });
}

/// @nodoc
class _$NetworkDataCopyWithImpl<$Res, $Val extends NetworkData>
    implements $NetworkDataCopyWith<$Res> {
  _$NetworkDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? role_id = null,
    Object? name = null,
    Object? profile_image = null,
    Object? designation = null,
    Object? connected_user_designation = null,
    Object? email = null,
    Object? address = null,
    Object? college_name = null,
    Object? emp_company_name = null,
    Object? skill = null,
    Object? company_name = null,
    Object? connected_user_company_name = null,
    Object? request_status = null,
    Object? network_connection_id = null,
    Object? network_id = null,
    Object? connected_user_id = null,
    Object? connected_user_name = null,
    Object? block_status = null,
    Object? pincode = null,
    Object? aadhar_image = null,
    Object? state_name = null,
    Object? district_name = null,
    Object? mentor_skill = null,
    Object? mentor_education = null,
    Object? mentor_specialization = null,
    Object? mentor_experience = null,
    Object? connected_user_profile_image = null,
    Object? category_id = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            role_id: null == role_id
                ? _value.role_id
                : role_id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            connected_user_designation: null == connected_user_designation
                ? _value.connected_user_designation
                : connected_user_designation // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            college_name: null == college_name
                ? _value.college_name
                : college_name // ignore: cast_nullable_to_non_nullable
                      as String,
            emp_company_name: null == emp_company_name
                ? _value.emp_company_name
                : emp_company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            skill: null == skill
                ? _value.skill
                : skill // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            connected_user_company_name: null == connected_user_company_name
                ? _value.connected_user_company_name
                : connected_user_company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            request_status: null == request_status
                ? _value.request_status
                : request_status // ignore: cast_nullable_to_non_nullable
                      as String,
            network_connection_id: null == network_connection_id
                ? _value.network_connection_id
                : network_connection_id // ignore: cast_nullable_to_non_nullable
                      as String,
            network_id: null == network_id
                ? _value.network_id
                : network_id // ignore: cast_nullable_to_non_nullable
                      as String,
            connected_user_id: null == connected_user_id
                ? _value.connected_user_id
                : connected_user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            connected_user_name: null == connected_user_name
                ? _value.connected_user_name
                : connected_user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            block_status: null == block_status
                ? _value.block_status
                : block_status // ignore: cast_nullable_to_non_nullable
                      as String,
            pincode: null == pincode
                ? _value.pincode
                : pincode // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhar_image: null == aadhar_image
                ? _value.aadhar_image
                : aadhar_image // ignore: cast_nullable_to_non_nullable
                      as String,
            state_name: null == state_name
                ? _value.state_name
                : state_name // ignore: cast_nullable_to_non_nullable
                      as String,
            district_name: null == district_name
                ? _value.district_name
                : district_name // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_skill: null == mentor_skill
                ? _value.mentor_skill
                : mentor_skill // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_education: null == mentor_education
                ? _value.mentor_education
                : mentor_education // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_specialization: null == mentor_specialization
                ? _value.mentor_specialization
                : mentor_specialization // ignore: cast_nullable_to_non_nullable
                      as String,
            mentor_experience: null == mentor_experience
                ? _value.mentor_experience
                : mentor_experience // ignore: cast_nullable_to_non_nullable
                      as String,
            connected_user_profile_image: null == connected_user_profile_image
                ? _value.connected_user_profile_image
                : connected_user_profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NetworkDataImplCopyWith<$Res>
    implements $NetworkDataCopyWith<$Res> {
  factory _$$NetworkDataImplCopyWith(
    _$NetworkDataImpl value,
    $Res Function(_$NetworkDataImpl) then,
  ) = __$$NetworkDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _strFromJson) String id,
    @JsonKey(fromJson: _strFromJson) String role_id,
    @JsonKey(fromJson: _strFromJson) String name,
    @JsonKey(fromJson: _strFromJson) String profile_image,
    @JsonKey(fromJson: _strFromJson) String designation,
    @JsonKey(fromJson: _strFromJson) String connected_user_designation,
    @JsonKey(fromJson: _strFromJson) String email,
    @JsonKey(fromJson: _strFromJson) String address,
    @JsonKey(fromJson: _strFromJson) String college_name,
    @JsonKey(fromJson: _strFromJson) String emp_company_name,
    @JsonKey(fromJson: _strFromJson) String skill,
    @JsonKey(fromJson: _strFromJson) String company_name,
    @JsonKey(fromJson: _strFromJson) String connected_user_company_name,
    @JsonKey(fromJson: _strFromJson) String request_status,
    @JsonKey(fromJson: _strFromJson) String network_connection_id,
    @JsonKey(fromJson: _strFromJson) String network_id,
    @JsonKey(fromJson: _strFromJson) String connected_user_id,
    @JsonKey(fromJson: _strFromJson) String connected_user_name,
    @JsonKey(fromJson: _strFromJson) String block_status,
    @JsonKey(fromJson: _strFromJson) String pincode,
    @JsonKey(fromJson: _strFromJson) String aadhar_image,
    @JsonKey(fromJson: _strFromJson) String state_name,
    @JsonKey(fromJson: _strFromJson) String district_name,
    @JsonKey(fromJson: _strFromJson) String mentor_skill,
    @JsonKey(fromJson: _strFromJson) String mentor_education,
    @JsonKey(fromJson: _strFromJson) String mentor_specialization,
    @JsonKey(fromJson: _strFromJson) String mentor_experience,
    @JsonKey(fromJson: _strFromJson) String connected_user_profile_image,
    @JsonKey(fromJson: _strFromJson) String category_id,
  });
}

/// @nodoc
class __$$NetworkDataImplCopyWithImpl<$Res>
    extends _$NetworkDataCopyWithImpl<$Res, _$NetworkDataImpl>
    implements _$$NetworkDataImplCopyWith<$Res> {
  __$$NetworkDataImplCopyWithImpl(
    _$NetworkDataImpl _value,
    $Res Function(_$NetworkDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? role_id = null,
    Object? name = null,
    Object? profile_image = null,
    Object? designation = null,
    Object? connected_user_designation = null,
    Object? email = null,
    Object? address = null,
    Object? college_name = null,
    Object? emp_company_name = null,
    Object? skill = null,
    Object? company_name = null,
    Object? connected_user_company_name = null,
    Object? request_status = null,
    Object? network_connection_id = null,
    Object? network_id = null,
    Object? connected_user_id = null,
    Object? connected_user_name = null,
    Object? block_status = null,
    Object? pincode = null,
    Object? aadhar_image = null,
    Object? state_name = null,
    Object? district_name = null,
    Object? mentor_skill = null,
    Object? mentor_education = null,
    Object? mentor_specialization = null,
    Object? mentor_experience = null,
    Object? connected_user_profile_image = null,
    Object? category_id = null,
  }) {
    return _then(
      _$NetworkDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        role_id: null == role_id
            ? _value.role_id
            : role_id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        connected_user_designation: null == connected_user_designation
            ? _value.connected_user_designation
            : connected_user_designation // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        college_name: null == college_name
            ? _value.college_name
            : college_name // ignore: cast_nullable_to_non_nullable
                  as String,
        emp_company_name: null == emp_company_name
            ? _value.emp_company_name
            : emp_company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        skill: null == skill
            ? _value.skill
            : skill // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        connected_user_company_name: null == connected_user_company_name
            ? _value.connected_user_company_name
            : connected_user_company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        request_status: null == request_status
            ? _value.request_status
            : request_status // ignore: cast_nullable_to_non_nullable
                  as String,
        network_connection_id: null == network_connection_id
            ? _value.network_connection_id
            : network_connection_id // ignore: cast_nullable_to_non_nullable
                  as String,
        network_id: null == network_id
            ? _value.network_id
            : network_id // ignore: cast_nullable_to_non_nullable
                  as String,
        connected_user_id: null == connected_user_id
            ? _value.connected_user_id
            : connected_user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        connected_user_name: null == connected_user_name
            ? _value.connected_user_name
            : connected_user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        block_status: null == block_status
            ? _value.block_status
            : block_status // ignore: cast_nullable_to_non_nullable
                  as String,
        pincode: null == pincode
            ? _value.pincode
            : pincode // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhar_image: null == aadhar_image
            ? _value.aadhar_image
            : aadhar_image // ignore: cast_nullable_to_non_nullable
                  as String,
        state_name: null == state_name
            ? _value.state_name
            : state_name // ignore: cast_nullable_to_non_nullable
                  as String,
        district_name: null == district_name
            ? _value.district_name
            : district_name // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_skill: null == mentor_skill
            ? _value.mentor_skill
            : mentor_skill // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_education: null == mentor_education
            ? _value.mentor_education
            : mentor_education // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_specialization: null == mentor_specialization
            ? _value.mentor_specialization
            : mentor_specialization // ignore: cast_nullable_to_non_nullable
                  as String,
        mentor_experience: null == mentor_experience
            ? _value.mentor_experience
            : mentor_experience // ignore: cast_nullable_to_non_nullable
                  as String,
        connected_user_profile_image: null == connected_user_profile_image
            ? _value.connected_user_profile_image
            : connected_user_profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        category_id: null == category_id
            ? _value.category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkDataImpl implements _NetworkData {
  const _$NetworkDataImpl({
    @JsonKey(fromJson: _strFromJson) this.id = '',
    @JsonKey(fromJson: _strFromJson) this.role_id = '',
    @JsonKey(fromJson: _strFromJson) this.name = '',
    @JsonKey(fromJson: _strFromJson) this.profile_image = '',
    @JsonKey(fromJson: _strFromJson) this.designation = '',
    @JsonKey(fromJson: _strFromJson) this.connected_user_designation = '',
    @JsonKey(fromJson: _strFromJson) this.email = '',
    @JsonKey(fromJson: _strFromJson) this.address = '',
    @JsonKey(fromJson: _strFromJson) this.college_name = '',
    @JsonKey(fromJson: _strFromJson) this.emp_company_name = '',
    @JsonKey(fromJson: _strFromJson) this.skill = '',
    @JsonKey(fromJson: _strFromJson) this.company_name = '',
    @JsonKey(fromJson: _strFromJson) this.connected_user_company_name = '',
    @JsonKey(fromJson: _strFromJson) this.request_status = '',
    @JsonKey(fromJson: _strFromJson) this.network_connection_id = '',
    @JsonKey(fromJson: _strFromJson) this.network_id = '',
    @JsonKey(fromJson: _strFromJson) this.connected_user_id = '',
    @JsonKey(fromJson: _strFromJson) this.connected_user_name = '',
    @JsonKey(fromJson: _strFromJson) this.block_status = '',
    @JsonKey(fromJson: _strFromJson) this.pincode = '',
    @JsonKey(fromJson: _strFromJson) this.aadhar_image = '',
    @JsonKey(fromJson: _strFromJson) this.state_name = '',
    @JsonKey(fromJson: _strFromJson) this.district_name = '',
    @JsonKey(fromJson: _strFromJson) this.mentor_skill = '',
    @JsonKey(fromJson: _strFromJson) this.mentor_education = '',
    @JsonKey(fromJson: _strFromJson) this.mentor_specialization = '',
    @JsonKey(fromJson: _strFromJson) this.mentor_experience = '',
    @JsonKey(fromJson: _strFromJson) this.connected_user_profile_image = '',
    @JsonKey(fromJson: _strFromJson) this.category_id = '',
  });

  factory _$NetworkDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkDataImplFromJson(json);

  @override
  @JsonKey(fromJson: _strFromJson)
  final String id;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String role_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String profile_image;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String designation;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String connected_user_designation;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String email;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String address;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String college_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String emp_company_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String skill;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String company_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String connected_user_company_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String request_status;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String network_connection_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String network_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String connected_user_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String connected_user_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String block_status;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String pincode;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String aadhar_image;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String state_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String district_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String mentor_skill;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String mentor_education;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String mentor_specialization;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String mentor_experience;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String connected_user_profile_image;
  @override
  @JsonKey(fromJson: _strFromJson)
  final String category_id;

  @override
  String toString() {
    return 'NetworkData(id: $id, role_id: $role_id, name: $name, profile_image: $profile_image, designation: $designation, connected_user_designation: $connected_user_designation, email: $email, address: $address, college_name: $college_name, emp_company_name: $emp_company_name, skill: $skill, company_name: $company_name, connected_user_company_name: $connected_user_company_name, request_status: $request_status, network_connection_id: $network_connection_id, network_id: $network_id, connected_user_id: $connected_user_id, connected_user_name: $connected_user_name, block_status: $block_status, pincode: $pincode, aadhar_image: $aadhar_image, state_name: $state_name, district_name: $district_name, mentor_skill: $mentor_skill, mentor_education: $mentor_education, mentor_specialization: $mentor_specialization, mentor_experience: $mentor_experience, connected_user_profile_image: $connected_user_profile_image, category_id: $category_id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.role_id, role_id) || other.role_id == role_id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(
                  other.connected_user_designation,
                  connected_user_designation,
                ) ||
                other.connected_user_designation ==
                    connected_user_designation) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.college_name, college_name) ||
                other.college_name == college_name) &&
            (identical(other.emp_company_name, emp_company_name) ||
                other.emp_company_name == emp_company_name) &&
            (identical(other.skill, skill) || other.skill == skill) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(
                  other.connected_user_company_name,
                  connected_user_company_name,
                ) ||
                other.connected_user_company_name ==
                    connected_user_company_name) &&
            (identical(other.request_status, request_status) ||
                other.request_status == request_status) &&
            (identical(other.network_connection_id, network_connection_id) ||
                other.network_connection_id == network_connection_id) &&
            (identical(other.network_id, network_id) ||
                other.network_id == network_id) &&
            (identical(other.connected_user_id, connected_user_id) ||
                other.connected_user_id == connected_user_id) &&
            (identical(other.connected_user_name, connected_user_name) ||
                other.connected_user_name == connected_user_name) &&
            (identical(other.block_status, block_status) ||
                other.block_status == block_status) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.aadhar_image, aadhar_image) ||
                other.aadhar_image == aadhar_image) &&
            (identical(other.state_name, state_name) ||
                other.state_name == state_name) &&
            (identical(other.district_name, district_name) ||
                other.district_name == district_name) &&
            (identical(other.mentor_skill, mentor_skill) ||
                other.mentor_skill == mentor_skill) &&
            (identical(other.mentor_education, mentor_education) ||
                other.mentor_education == mentor_education) &&
            (identical(other.mentor_specialization, mentor_specialization) ||
                other.mentor_specialization == mentor_specialization) &&
            (identical(other.mentor_experience, mentor_experience) ||
                other.mentor_experience == mentor_experience) &&
            (identical(
                  other.connected_user_profile_image,
                  connected_user_profile_image,
                ) ||
                other.connected_user_profile_image ==
                    connected_user_profile_image) &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    role_id,
    name,
    profile_image,
    designation,
    connected_user_designation,
    email,
    address,
    college_name,
    emp_company_name,
    skill,
    company_name,
    connected_user_company_name,
    request_status,
    network_connection_id,
    network_id,
    connected_user_id,
    connected_user_name,
    block_status,
    pincode,
    aadhar_image,
    state_name,
    district_name,
    mentor_skill,
    mentor_education,
    mentor_specialization,
    mentor_experience,
    connected_user_profile_image,
    category_id,
  ]);

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkDataImplCopyWith<_$NetworkDataImpl> get copyWith =>
      __$$NetworkDataImplCopyWithImpl<_$NetworkDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkDataImplToJson(this);
  }
}

abstract class _NetworkData implements NetworkData {
  const factory _NetworkData({
    @JsonKey(fromJson: _strFromJson) final String id,
    @JsonKey(fromJson: _strFromJson) final String role_id,
    @JsonKey(fromJson: _strFromJson) final String name,
    @JsonKey(fromJson: _strFromJson) final String profile_image,
    @JsonKey(fromJson: _strFromJson) final String designation,
    @JsonKey(fromJson: _strFromJson) final String connected_user_designation,
    @JsonKey(fromJson: _strFromJson) final String email,
    @JsonKey(fromJson: _strFromJson) final String address,
    @JsonKey(fromJson: _strFromJson) final String college_name,
    @JsonKey(fromJson: _strFromJson) final String emp_company_name,
    @JsonKey(fromJson: _strFromJson) final String skill,
    @JsonKey(fromJson: _strFromJson) final String company_name,
    @JsonKey(fromJson: _strFromJson) final String connected_user_company_name,
    @JsonKey(fromJson: _strFromJson) final String request_status,
    @JsonKey(fromJson: _strFromJson) final String network_connection_id,
    @JsonKey(fromJson: _strFromJson) final String network_id,
    @JsonKey(fromJson: _strFromJson) final String connected_user_id,
    @JsonKey(fromJson: _strFromJson) final String connected_user_name,
    @JsonKey(fromJson: _strFromJson) final String block_status,
    @JsonKey(fromJson: _strFromJson) final String pincode,
    @JsonKey(fromJson: _strFromJson) final String aadhar_image,
    @JsonKey(fromJson: _strFromJson) final String state_name,
    @JsonKey(fromJson: _strFromJson) final String district_name,
    @JsonKey(fromJson: _strFromJson) final String mentor_skill,
    @JsonKey(fromJson: _strFromJson) final String mentor_education,
    @JsonKey(fromJson: _strFromJson) final String mentor_specialization,
    @JsonKey(fromJson: _strFromJson) final String mentor_experience,
    @JsonKey(fromJson: _strFromJson) final String connected_user_profile_image,
    @JsonKey(fromJson: _strFromJson) final String category_id,
  }) = _$NetworkDataImpl;

  factory _NetworkData.fromJson(Map<String, dynamic> json) =
      _$NetworkDataImpl.fromJson;

  @override
  @JsonKey(fromJson: _strFromJson)
  String get id;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get role_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get profile_image;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get designation;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_designation;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get email;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get address;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get college_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get emp_company_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get skill;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get company_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_company_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get request_status;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get network_connection_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get network_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_id;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get block_status;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get pincode;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get aadhar_image;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get state_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get district_name;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get mentor_skill;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get mentor_education;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get mentor_specialization;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get mentor_experience;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get connected_user_profile_image;
  @override
  @JsonKey(fromJson: _strFromJson)
  String get category_id;

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkDataImplCopyWith<_$NetworkDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VerifyOtpResponseImpl _$$VerifyOtpResponseImplFromJson(
  Map<String, dynamic> json,
) => _$VerifyOtpResponseImpl(
  status: json['status'] as String,
  message: json['message'] as String,
  otp: intOrStringToString(json['otp']),
  roleId: intOrStringToString(json['role_id']),
  userId: intOrStringToString(json['user_id']),
  isLoggedIn: intOrStringToString(json['is_logged_in']),
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>)
      .map((e) => VerifyData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$VerifyOtpResponseImplToJson(
  _$VerifyOtpResponseImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'otp': instance.otp,
  'role_id': instance.roleId,
  'user_id': instance.userId,
  'is_logged_in': instance.isLoggedIn,
  'code': instance.code,
  'data': instance.data,
};

_$VerifyDataImpl _$$VerifyDataImplFromJson(Map<String, dynamic> json) =>
    _$VerifyDataImpl(
      token: json['token'] as String,
      id: intOrStringToString(json['id']),
      name: json['name'] as String,
      encryptionKey: json['encryption_key'] as String,
      mobileNo: json['mobile_no'] as String,
      email: json['email'] as String,
      address: json['address'] as String,
      stateId: intOrStringToString(json['state_id']),
      districtId: intOrStringToString(json['district_id']),
      profileImage: json['profile_image'] as String,
      designation: json['designation'] as String,
      companyName: json['company_name'] as String,
      roleId: intOrStringToString(json['role_id']),
      role: json['role'] as String,
      otp: intOrStringToString(json['otp']),
      coinCount: intOrStringToString(json['coin_count']),
      isLoggedIn: intOrStringToString(json['is_logged_in']),
    );

Map<String, dynamic> _$$VerifyDataImplToJson(_$VerifyDataImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'id': instance.id,
      'name': instance.name,
      'encryption_key': instance.encryptionKey,
      'mobile_no': instance.mobileNo,
      'email': instance.email,
      'address': instance.address,
      'state_id': instance.stateId,
      'district_id': instance.districtId,
      'profile_image': instance.profileImage,
      'designation': instance.designation,
      'company_name': instance.companyName,
      'role_id': instance.roleId,
      'role': instance.role,
      'otp': instance.otp,
      'coin_count': instance.coinCount,
      'is_logged_in': instance.isLoggedIn,
    };

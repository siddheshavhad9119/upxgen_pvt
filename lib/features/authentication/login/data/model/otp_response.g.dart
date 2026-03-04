// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OtpResponseImpl _$$OtpResponseImplFromJson(Map<String, dynamic> json) =>
    _$OtpResponseImpl(
      code: json['code'] as String,
      status: json['status'] as String,
      key: json['key'] as String,
      iv: json['iv'] as String,
      message: json['message'] as String,
      privacyPolicyUrl: json['privacy_policy_url'] as String,
      termsAndConditionsUrl: json['terms_and_conditions_url'] as String,
      howItWorksUrl: json['how_it_works_url'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => LoginData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$OtpResponseImplToJson(_$OtpResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'key': instance.key,
      'iv': instance.iv,
      'message': instance.message,
      'privacy_policy_url': instance.privacyPolicyUrl,
      'terms_and_conditions_url': instance.termsAndConditionsUrl,
      'how_it_works_url': instance.howItWorksUrl,
      'data': instance.data,
    };

_$LoginDataImpl _$$LoginDataImplFromJson(Map<String, dynamic> json) =>
    _$LoginDataImpl(
      token: json['token'] as String,
      id: json['id'] as String,
      name: json['name'] as String,
      encryptionKey: json['encryption_key'] as String,
      mobileNo: json['mobile_no'] as String,
      email: json['email'] as String,
      address: json['address'] as String,
      stateId: json['state_id'] as String,
      districtId: json['district_id'] as String,
      profileImage: json['profile_image'] as String,
      designation: json['designation'] as String,
      companyName: json['company_name'] as String,
      roleId: json['role_id'] as String,
      role: json['role'] as String,
      otp: json['otp'] as String,
      isLoggedIn: (json['is_logged_in'] as num).toInt(),
    );

Map<String, dynamic> _$$LoginDataImplToJson(_$LoginDataImpl instance) =>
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
      'is_logged_in': instance.isLoggedIn,
    };

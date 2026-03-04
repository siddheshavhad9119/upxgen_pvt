// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OtpResponseImpl _$$OtpResponseImplFromJson(Map<String, dynamic> json) =>
    _$OtpResponseImpl(
      code: json['code'] == null
          ? ''
          : const _StringConverter().fromJson(json['code']),
      status: json['status'] == null
          ? ''
          : const _StringConverter().fromJson(json['status']),
      key: json['key'] == null
          ? ''
          : const _StringConverter().fromJson(json['key']),
      iv: json['iv'] == null
          ? ''
          : const _StringConverter().fromJson(json['iv']),
      message: json['message'] == null
          ? ''
          : const _StringConverter().fromJson(json['message']),
      privacyPolicyUrl: json['privacy_policy_url'] == null
          ? ''
          : const _StringConverter().fromJson(json['privacy_policy_url']),
      termsAndConditionsUrl: json['terms_and_conditions_url'] == null
          ? ''
          : const _StringConverter().fromJson(json['terms_and_conditions_url']),
      howItWorksUrl: json['how_it_works_url'] == null
          ? ''
          : const _StringConverter().fromJson(json['how_it_works_url']),
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => LoginData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$OtpResponseImplToJson(
  _$OtpResponseImpl instance,
) => <String, dynamic>{
  'code': const _StringConverter().toJson(instance.code),
  'status': const _StringConverter().toJson(instance.status),
  'key': const _StringConverter().toJson(instance.key),
  'iv': const _StringConverter().toJson(instance.iv),
  'message': const _StringConverter().toJson(instance.message),
  'privacy_policy_url': const _StringConverter().toJson(
    instance.privacyPolicyUrl,
  ),
  'terms_and_conditions_url': const _StringConverter().toJson(
    instance.termsAndConditionsUrl,
  ),
  'how_it_works_url': const _StringConverter().toJson(instance.howItWorksUrl),
  'data': instance.data,
};

_$LoginDataImpl _$$LoginDataImplFromJson(Map<String, dynamic> json) =>
    _$LoginDataImpl(
      token: json['token'] == null
          ? ''
          : const _StringConverter().fromJson(json['token']),
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      name: json['name'] == null
          ? ''
          : const _StringConverter().fromJson(json['name']),
      encryptionKey: json['encryption_key'] == null
          ? ''
          : const _StringConverter().fromJson(json['encryption_key']),
      mobileNo: json['mobile_no'] == null
          ? ''
          : const _StringConverter().fromJson(json['mobile_no']),
      email: json['email'] == null
          ? ''
          : const _StringConverter().fromJson(json['email']),
      address: json['address'] == null
          ? ''
          : const _StringConverter().fromJson(json['address']),
      stateId: json['state_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['state_id']),
      districtId: json['district_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['district_id']),
      profileImage: json['profile_image'] == null
          ? ''
          : const _StringConverter().fromJson(json['profile_image']),
      designation: json['designation'] == null
          ? ''
          : const _StringConverter().fromJson(json['designation']),
      companyName: json['company_name'] == null
          ? ''
          : const _StringConverter().fromJson(json['company_name']),
      roleId: json['role_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['role_id']),
      role: json['role'] == null
          ? ''
          : const _StringConverter().fromJson(json['role']),
      otp: json['otp'] == null
          ? ''
          : const _StringConverter().fromJson(json['otp']),
      isLoggedIn: json['is_logged_in'] == null
          ? 0
          : const _IntConverter().fromJson(json['is_logged_in']),
    );

Map<String, dynamic> _$$LoginDataImplToJson(_$LoginDataImpl instance) =>
    <String, dynamic>{
      'token': const _StringConverter().toJson(instance.token),
      'id': const _StringConverter().toJson(instance.id),
      'name': const _StringConverter().toJson(instance.name),
      'encryption_key': const _StringConverter().toJson(instance.encryptionKey),
      'mobile_no': const _StringConverter().toJson(instance.mobileNo),
      'email': const _StringConverter().toJson(instance.email),
      'address': const _StringConverter().toJson(instance.address),
      'state_id': const _StringConverter().toJson(instance.stateId),
      'district_id': const _StringConverter().toJson(instance.districtId),
      'profile_image': const _StringConverter().toJson(instance.profileImage),
      'designation': const _StringConverter().toJson(instance.designation),
      'company_name': const _StringConverter().toJson(instance.companyName),
      'role_id': const _StringConverter().toJson(instance.roleId),
      'role': const _StringConverter().toJson(instance.role),
      'otp': const _StringConverter().toJson(instance.otp),
      'is_logged_in': const _IntConverter().toJson(instance.isLoggedIn),
    };

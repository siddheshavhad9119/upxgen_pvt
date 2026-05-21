// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignUpResponseImpl _$$SignUpResponseImplFromJson(Map<String, dynamic> json) =>
    _$SignUpResponseImpl(
      code: json['code'] as String? ?? '',
      message: json['message'] as String? ?? '',
      status: json['status'] as String? ?? '',
      available_status: json['available_status'] as String? ?? '',
    );

Map<String, dynamic> _$$SignUpResponseImplToJson(
  _$SignUpResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'status': instance.status,
  'available_status': instance.available_status,
};

_$SignUpRequestImpl _$$SignUpRequestImplFromJson(Map<String, dynamic> json) =>
    _$SignUpRequestImpl(
      key: json['key'] as String? ?? '',
      iv: json['iv'] as String? ?? '',
      profile_image: json['profile_image'] as String? ?? '',
      name: json['name'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      email: json['email'] as String? ?? '',
      address: json['address'] as String? ?? '',
      state: json['state'] as String? ?? '',
      district: json['district'] as String? ?? '',
      pincode: json['pincode'] as String? ?? '',
      gender_id: json['gender_id'] as String? ?? '',
      education_id: json['education_id'] as String? ?? '',
      experience: json['experience'] as String? ?? '',
      main_category_id: json['main_category_id'] as String? ?? '',
      category_id: json['category_id'] as String? ?? '',
      sub_category_id: json['sub_category_id'] as String? ?? '',
      skill: json['skill'] as String? ?? '',
      role: json['role'] as String? ?? '',
      company_name: json['company_name'] as String? ?? '',
      designation: json['designation'] as String? ?? '',
      aadhar_image: json['aadhar_image'] as String? ?? '',
      aadhar_no: json['aadhar_no'] as String? ?? '',
      aadhar_name: json['aadhar_name'] as String? ?? '',
      other_category_name: json['other_category_name'] as String? ?? '',
    );

Map<String, dynamic> _$$SignUpRequestImplToJson(_$SignUpRequestImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'iv': instance.iv,
      'profile_image': instance.profile_image,
      'name': instance.name,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'address': instance.address,
      'state': instance.state,
      'district': instance.district,
      'pincode': instance.pincode,
      'gender_id': instance.gender_id,
      'education_id': instance.education_id,
      'experience': instance.experience,
      'main_category_id': instance.main_category_id,
      'category_id': instance.category_id,
      'sub_category_id': instance.sub_category_id,
      'skill': instance.skill,
      'role': instance.role,
      'company_name': instance.company_name,
      'designation': instance.designation,
      'aadhar_image': instance.aadhar_image,
      'aadhar_no': instance.aadhar_no,
      'aadhar_name': instance.aadhar_name,
      'other_category_name': instance.other_category_name,
    };

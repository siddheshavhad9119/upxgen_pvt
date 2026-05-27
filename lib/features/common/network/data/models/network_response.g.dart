// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NetworkImpl _$$NetworkImplFromJson(Map<String, dynamic> json) =>
    _$NetworkImpl(
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      institution: json['institution'] as String? ?? '',
      imageUrl: json['imageUrl'],
    );

Map<String, dynamic> _$$NetworkImplToJson(_$NetworkImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'institution': instance.institution,
      'imageUrl': instance.imageUrl,
    };

_$NetworkResponseImpl _$$NetworkResponseImplFromJson(
  Map<String, dynamic> json,
) => _$NetworkResponseImpl(
  code: json['code'] == null ? '' : _strFromJson(json['code']),
  status: json['status'] == null ? '' : _strFromJson(json['status']),
  count: json['count'] == null ? '' : _strFromJson(json['count']),
  message: json['message'] == null ? '' : _strFromJson(json['message']),
  position: (json['position'] as num?)?.toInt(),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => NetworkData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$NetworkResponseImplToJson(
  _$NetworkResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'count': instance.count,
  'message': instance.message,
  'position': instance.position,
  'data': instance.data,
};

_$NetworkDataImpl _$$NetworkDataImplFromJson(Map<String, dynamic> json) =>
    _$NetworkDataImpl(
      id: json['id'] == null ? '' : _strFromJson(json['id']),
      role_id: json['role_id'] == null ? '' : _strFromJson(json['role_id']),
      name: json['name'] == null ? '' : _strFromJson(json['name']),
      profile_image: json['profile_image'] == null
          ? ''
          : _strFromJson(json['profile_image']),
      designation: json['designation'] == null
          ? ''
          : _strFromJson(json['designation']),
      connected_user_designation: json['connected_user_designation'] == null
          ? ''
          : _strFromJson(json['connected_user_designation']),
      email: json['email'] == null ? '' : _strFromJson(json['email']),
      address: json['address'] == null ? '' : _strFromJson(json['address']),
      college_name: json['college_name'] == null
          ? ''
          : _strFromJson(json['college_name']),
      emp_company_name: json['emp_company_name'] == null
          ? ''
          : _strFromJson(json['emp_company_name']),
      skill: json['skill'] == null ? '' : _strFromJson(json['skill']),
      company_name: json['company_name'] == null
          ? ''
          : _strFromJson(json['company_name']),
      connected_user_company_name: json['connected_user_company_name'] == null
          ? ''
          : _strFromJson(json['connected_user_company_name']),
      request_status: json['request_status'] == null
          ? ''
          : _strFromJson(json['request_status']),
      network_connection_id: json['network_connection_id'] == null
          ? ''
          : _strFromJson(json['network_connection_id']),
      network_id: json['network_id'] == null
          ? ''
          : _strFromJson(json['network_id']),
      connected_user_id: json['connected_user_id'] == null
          ? ''
          : _strFromJson(json['connected_user_id']),
      connected_user_name: json['connected_user_name'] == null
          ? ''
          : _strFromJson(json['connected_user_name']),
      block_status: json['block_status'] == null
          ? ''
          : _strFromJson(json['block_status']),
      pincode: json['pincode'] == null ? '' : _strFromJson(json['pincode']),
      aadhar_image: json['aadhar_image'] == null
          ? ''
          : _strFromJson(json['aadhar_image']),
      state_name: json['state_name'] == null
          ? ''
          : _strFromJson(json['state_name']),
      district_name: json['district_name'] == null
          ? ''
          : _strFromJson(json['district_name']),
      mentor_skill: json['mentor_skill'] == null
          ? ''
          : _strFromJson(json['mentor_skill']),
      mentor_education: json['mentor_education'] == null
          ? ''
          : _strFromJson(json['mentor_education']),
      mentor_specialization: json['mentor_specialization'] == null
          ? ''
          : _strFromJson(json['mentor_specialization']),
      mentor_experience: json['mentor_experience'] == null
          ? ''
          : _strFromJson(json['mentor_experience']),
      connected_user_profile_image: json['connected_user_profile_image'] == null
          ? ''
          : _strFromJson(json['connected_user_profile_image']),
      category_id: json['category_id'] == null
          ? ''
          : _strFromJson(json['category_id']),
    );

Map<String, dynamic> _$$NetworkDataImplToJson(_$NetworkDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role_id': instance.role_id,
      'name': instance.name,
      'profile_image': instance.profile_image,
      'designation': instance.designation,
      'connected_user_designation': instance.connected_user_designation,
      'email': instance.email,
      'address': instance.address,
      'college_name': instance.college_name,
      'emp_company_name': instance.emp_company_name,
      'skill': instance.skill,
      'company_name': instance.company_name,
      'connected_user_company_name': instance.connected_user_company_name,
      'request_status': instance.request_status,
      'network_connection_id': instance.network_connection_id,
      'network_id': instance.network_id,
      'connected_user_id': instance.connected_user_id,
      'connected_user_name': instance.connected_user_name,
      'block_status': instance.block_status,
      'pincode': instance.pincode,
      'aadhar_image': instance.aadhar_image,
      'state_name': instance.state_name,
      'district_name': instance.district_name,
      'mentor_skill': instance.mentor_skill,
      'mentor_education': instance.mentor_education,
      'mentor_specialization': instance.mentor_specialization,
      'mentor_experience': instance.mentor_experience,
      'connected_user_profile_image': instance.connected_user_profile_image,
      'category_id': instance.category_id,
    };

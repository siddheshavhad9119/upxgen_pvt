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
  code: (json['code'] ?? '').toString(),
  status: json['status'] as String? ?? '',
  count: (json['count'] ?? '').toString(),
  message: json['message'] as String? ?? '',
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
      id: json['id'] as String? ?? '',
      role_id: json['role_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      profile_image: json['profile_image'] as String? ?? '',
      designation: json['designation'] as String? ?? '',
      connected_user_designation:
          json['connected_user_designation'] as String? ?? '',
      email: json['email'] as String? ?? '',
      address: json['address'] as String? ?? '',
      college_name: json['college_name'] as String? ?? '',
      emp_company_name: json['emp_company_name'] as String? ?? '',
      skill: json['skill'] as String? ?? '',
      company_name: json['company_name'] as String? ?? '',
      connected_user_company_name:
          json['connected_user_company_name'] as String? ?? '',
      request_status: json['request_status'] as String? ?? '',
      network_connection_id: json['network_connection_id'] as String? ?? '',
      network_id: json['network_id'] as String? ?? '',
      connected_user_id: json['connected_user_id'] as String? ?? '',
      connected_user_name: json['connected_user_name'] as String? ?? '',
      block_status: json['block_status'] as String? ?? '',
      pincode: json['pincode'] as String? ?? '',
      aadhar_image: json['aadhar_image'] as String? ?? '',
      state_name: json['state_name'] as String? ?? '',
      district_name: json['district_name'] as String? ?? '',
      mentor_skill: json['mentor_skill'] as String? ?? '',
      mentor_education: json['mentor_education'] as String? ?? '',
      mentor_specialization: json['mentor_specialization'] as String? ?? '',
      mentor_experience: json['mentor_experience'] as String? ?? '',
      connected_user_profile_image:
          json['connected_user_profile_image'] as String? ?? '',
      category_id: json['category_id'] as String? ?? '',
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

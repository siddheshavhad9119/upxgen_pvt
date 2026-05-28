// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileResponseImpl _$$ProfileResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ProfileResponseImpl(
  code: json['code'] == null ? '' : _toStr(json['code']),
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ProfileData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ProfileResponseImplToJson(
  _$ProfileResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$ProfileDataImpl _$$ProfileDataImplFromJson(
  Map<String, dynamic> json,
) => _$ProfileDataImpl(
  profile_completed_status: json['profile_completed_status'] as bool? ?? false,
  redirect_page: json['redirect_page'] as String? ?? '',
  id: json['id'] == null ? 0 : _toInt(json['id']),
  user_id: json['user_id'] as String? ?? '',
  user_name: json['user_name'] as String? ?? '',
  profile_image: json['profile_image'] == null
      ? ''
      : _toStr(json['profile_image']),
  total_columns: json['total_columns'] as String? ?? '',
  filled_columns: json['filled_columns'] as String? ?? '',
  completion_percentage: json['completion_percentage'] as String? ?? '',
  name: json['name'] as String? ?? '',
  mobile_no: json['mobile_no'] as String? ?? '',
  email: json['email'] as String? ?? '',
  address: json['address'] as String? ?? '',
  state_name: json['state_name'] as String? ?? '',
  district_name: json['district_name'] as String? ?? '',
  state_id: json['state_id'] == null ? 0 : _toInt(json['state_id']),
  state: json['state'] == null ? 0 : _toInt(json['state']),
  district_id: json['district_id'] == null ? 0 : _toInt(json['district_id']),
  district: json['district'] == null ? 0 : _toInt(json['district']),
  pincode: json['pincode'] as String? ?? '',
  gender: json['gender'] as String? ?? '',
  gender_id: json['gender_id'] == null ? 0 : _toInt(json['gender_id']),
  education_id: json['education_id'] == null ? 0 : _toInt(json['education_id']),
  work_experience_id: json['work_experience_id'] == null
      ? 0
      : _toInt(json['work_experience_id']),
  current_year_id: json['current_year_id'] == null
      ? 0
      : _toInt(json['current_year_id']),
  current_year: json['current_year'] as String? ?? '',
  work_experience: json['work_experience'] as String? ?? '',
  education: json['education'] as String? ?? '',
  university_name: json['university_name'] as String? ?? '',
  college_name: json['college_name'] as String? ?? '',
  experience: json['experience'] as String? ?? '',
  emp_company_name: json['emp_company_name'] as String? ?? '',
  main_category_id: json['main_category_id'] == null
      ? ''
      : _toStr(json['main_category_id']),
  main_category_name: json['main_category_name'] as String? ?? '',
  categories: json['category_id'] == null
      ? const []
      : _toCategoryList(json['category_id']),
  mentor_main_categories:
      (json['mentor_main_categories'] as List<dynamic>?)
          ?.map((e) => MentorCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  sub_categories: json['sub_category_id'] == null
      ? const []
      : _toSubCategoryList(json['sub_category_id']),
  skill: json['skill'] as String? ?? '',
  mentor_skill: json['mentor_skill'] as String? ?? '',
  about_me: json['about_me'] as String? ?? '',
  mentor_education: json['mentor_education'] as String? ?? '',
  mentor_experience: json['mentor_experience'] as String? ?? '',
  role: json['role'] as String? ?? '',
  role_id: json['role_id'] == null ? '' : _toStr(json['role_id']),
  company_name: json['company_name'] as String? ?? '',
  company_description: json['company_description'] as String? ?? '',
  cin_no: json['cin_no'] as String? ?? '',
  designation: json['designation'] as String? ?? '',
  aadhar_image: json['aadhar_image'] == null
      ? ''
      : _toStr(json['aadhar_image']),
  aadhar_name: json['aadhar_name'] as String? ?? '',
  aadhar_no: json['aadhar_no'] as String? ?? '',
  resume: json['resume'] as String? ?? '',
  job_title: json['job_title'] as String? ?? '',
  mentor_company_name: json['mentor_company_name'] as String? ?? '',
  latitude: json['latitude'] == null ? 0.0 : _toDouble(json['latitude']),
  longitude: json['longitude'] == null ? 0.0 : _toDouble(json['longitude']),
);

Map<String, dynamic> _$$ProfileDataImplToJson(_$ProfileDataImpl instance) =>
    <String, dynamic>{
      'profile_completed_status': instance.profile_completed_status,
      'redirect_page': instance.redirect_page,
      'id': instance.id,
      'user_id': instance.user_id,
      'user_name': instance.user_name,
      'profile_image': instance.profile_image,
      'total_columns': instance.total_columns,
      'filled_columns': instance.filled_columns,
      'completion_percentage': instance.completion_percentage,
      'name': instance.name,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'address': instance.address,
      'state_name': instance.state_name,
      'district_name': instance.district_name,
      'state_id': instance.state_id,
      'state': instance.state,
      'district_id': instance.district_id,
      'district': instance.district,
      'pincode': instance.pincode,
      'gender': instance.gender,
      'gender_id': instance.gender_id,
      'education_id': instance.education_id,
      'work_experience_id': instance.work_experience_id,
      'current_year_id': instance.current_year_id,
      'current_year': instance.current_year,
      'work_experience': instance.work_experience,
      'education': instance.education,
      'university_name': instance.university_name,
      'college_name': instance.college_name,
      'experience': instance.experience,
      'emp_company_name': instance.emp_company_name,
      'main_category_id': instance.main_category_id,
      'main_category_name': instance.main_category_name,
      'category_id': instance.categories,
      'mentor_main_categories': instance.mentor_main_categories,
      'sub_category_id': instance.sub_categories,
      'skill': instance.skill,
      'mentor_skill': instance.mentor_skill,
      'about_me': instance.about_me,
      'mentor_education': instance.mentor_education,
      'mentor_experience': instance.mentor_experience,
      'role': instance.role,
      'role_id': instance.role_id,
      'company_name': instance.company_name,
      'company_description': instance.company_description,
      'cin_no': instance.cin_no,
      'designation': instance.designation,
      'aadhar_image': instance.aadhar_image,
      'aadhar_name': instance.aadhar_name,
      'aadhar_no': instance.aadhar_no,
      'resume': instance.resume,
      'job_title': instance.job_title,
      'mentor_company_name': instance.mentor_company_name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      id: json['id'] == null ? 0 : _toInt(json['id']),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_$MentorCategoryImpl _$$MentorCategoryImplFromJson(Map<String, dynamic> json) =>
    _$MentorCategoryImpl(
      id: json['id'] == null ? 0 : _toInt(json['id']),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$MentorCategoryImplToJson(
  _$MentorCategoryImpl instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_$SubCategoryImpl _$$SubCategoryImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoryImpl(
      id: json['id'] == null ? 0 : _toInt(json['id']),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$SubCategoryImplToJson(_$SubCategoryImpl instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_$CategoryResponseImpl _$$CategoryResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryResponseImpl(
  code: json['code'] == null ? 0 : _toInt(json['code']),
  status: json['status'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => CategoryData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$CategoryResponseImplToJson(
  _$CategoryResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
};

_$CategoryDataImpl _$$CategoryDataImplFromJson(Map<String, dynamic> json) =>
    _$CategoryDataImpl(
      id: json['id'] == null ? 0 : _toInt(json['id']),
      category_name: json['category_name'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoryDataImplToJson(_$CategoryDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_name': instance.category_name,
    };

_$PrfileRequestImpl _$$PrfileRequestImplFromJson(Map<String, dynamic> json) =>
    _$PrfileRequestImpl(
      user_id: json['user_id'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      email: json['email'] as String? ?? '',
      address: json['address'] as String? ?? '',
      pincode: json['pincode'] as String? ?? '',
      skill: json['skill'] as String? ?? '',
      company_description: json['company_description'] as String? ?? '',
      cin_no: json['cin_no'] as String? ?? '',
      state: (json['state'] as num?)?.toInt() ?? 0,
      district: (json['district'] as num?)?.toInt() ?? 0,
      gender_id: (json['gender_id'] as num?)?.toInt() ?? 0,
      education_id: (json['education_id'] as num?)?.toInt() ?? 0,
      current_year_id: (json['current_year_id'] as num?)?.toInt() ?? 0,
      work_experience_id: (json['work_experience_id'] as num?)?.toInt() ?? 0,
      emp_company_name: json['emp_company_name'] as String? ?? '',
      university_name: json['university_name'] as String? ?? '',
      college_name: json['college_name'] as String? ?? '',
      main_category_id: json['main_category_id'] as String? ?? '',
      category_id:
          (json['category_id'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      role: json['role'] as String? ?? '',
      aadhar_image: json['aadhar_image'] as String? ?? '',
    );

Map<String, dynamic> _$$PrfileRequestImplToJson(_$PrfileRequestImpl instance) =>
    <String, dynamic>{
      'user_id': instance.user_id,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'address': instance.address,
      'pincode': instance.pincode,
      'skill': instance.skill,
      'company_description': instance.company_description,
      'cin_no': instance.cin_no,
      'state': instance.state,
      'district': instance.district,
      'gender_id': instance.gender_id,
      'education_id': instance.education_id,
      'current_year_id': instance.current_year_id,
      'work_experience_id': instance.work_experience_id,
      'emp_company_name': instance.emp_company_name,
      'university_name': instance.university_name,
      'college_name': instance.college_name,
      'main_category_id': instance.main_category_id,
      'category_id': instance.category_id,
      'role': instance.role,
      'aadhar_image': instance.aadhar_image,
    };

_$ProfileResponse1Impl _$$ProfileResponse1ImplFromJson(
  Map<String, dynamic> json,
) => _$ProfileResponse1Impl(
  code: json['code'] as String? ?? '',
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$ProfileResponse1ImplToJson(
  _$ProfileResponse1Impl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
};

_$PrfileRequest1Impl _$$PrfileRequest1ImplFromJson(Map<String, dynamic> json) =>
    _$PrfileRequest1Impl();

Map<String, dynamic> _$$PrfileRequest1ImplToJson(
  _$PrfileRequest1Impl instance,
) => <String, dynamic>{};

_$PrfileRequest2Impl _$$PrfileRequest2ImplFromJson(Map<String, dynamic> json) =>
    _$PrfileRequest2Impl();

Map<String, dynamic> _$$PrfileRequest2ImplToJson(
  _$PrfileRequest2Impl instance,
) => <String, dynamic>{};

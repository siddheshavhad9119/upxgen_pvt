// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MidWorkListModelImpl _$$MidWorkListModelImplFromJson(
  Map<String, dynamic> json,
) => _$MidWorkListModelImpl(
  title: _parseSafeString(json['title']),
  companyName: _parseSafeString(json['companyName']),
  vacancy: _parseSafeString(json['vacancy']),
  salary: _parseSafeString(json['salary']),
  location: _parseSafeString(json['location']),
  qualification: _parseSafeString(json['qualification']),
  experiance: _parseSafeString(json['experiance']),
  time: _parseSafeString(json['time']),
  phoneNumber: _parseSafeString(json['phoneNumber']),
);

Map<String, dynamic> _$$MidWorkListModelImplToJson(
  _$MidWorkListModelImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'companyName': instance.companyName,
  'vacancy': instance.vacancy,
  'salary': instance.salary,
  'location': instance.location,
  'qualification': instance.qualification,
  'experiance': instance.experiance,
  'time': instance.time,
  'phoneNumber': instance.phoneNumber,
};

_$JobListRespImpl _$$JobListRespImplFromJson(Map<String, dynamic> json) =>
    _$JobListRespImpl(
      code: _parseSafeInt(json['code']),
      status: _parseSafeString(json['status']),
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => JobData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: _parseSafeString(json['message']),
    );

Map<String, dynamic> _$$JobListRespImplToJson(_$JobListRespImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'message': instance.message,
    };

_$JobDataImpl _$$JobDataImplFromJson(Map<String, dynamic> json) =>
    _$JobDataImpl(
      id: _parseSafeString(json['id']),
      title: _parseSafeString(json['title']),
      job_type_id: _parseSafeString(json['job_type_id']),
      description: _parseSafeString(json['description']),
      location: _parseSafeString(json['location']),
      aadhar_no: _parseSafeString(json['aadhar_no']),
      company_name: _parseSafeString(json['company_name']),
      image: _parseSafeString(json['image']),
      salary_range: _parseSafeString(json['salary_range']),
      category_id: _parseSafeString(json['category_id']),
      sub_category_id: _parseSafeString(json['sub_category_id']),
      category_name: _parseSafeString(json['category_name']),
      sub_category_name: _parseSafeString(json['sub_category_name']),
      job_type: _parseSafeString(json['job_type']),
    );

Map<String, dynamic> _$$JobDataImplToJson(_$JobDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'job_type_id': instance.job_type_id,
      'description': instance.description,
      'location': instance.location,
      'aadhar_no': instance.aadhar_no,
      'company_name': instance.company_name,
      'image': instance.image,
      'salary_range': instance.salary_range,
      'category_id': instance.category_id,
      'sub_category_id': instance.sub_category_id,
      'category_name': instance.category_name,
      'sub_category_name': instance.sub_category_name,
      'job_type': instance.job_type,
    };

_$JobListResponseImpl _$$JobListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$JobListResponseImpl(
  code: _parseSafeInt(json['code']),
  status: _parseSafeString(json['status']),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Job.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: _parseSafeString(json['message']),
);

Map<String, dynamic> _$$JobListResponseImplToJson(
  _$JobListResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'categories': instance.categories,
  'message': instance.message,
};

_$JobImpl _$$JobImplFromJson(Map<String, dynamic> json) => _$JobImpl(
  id: _parseSafeString(json['id']),
  user_id: _parseSafeString(json['user_id']),
  user_name: _parseSafeString(json['user_name']),
  name: _parseSafeString(json['name']),
  profile_image: _parseSafeString(json['profile_image']),
  save_job_id: _parseSafeString(json['save_job_id']),
  title: _parseSafeString(json['title']),
  description: _parseSafeString(json['description']),
  location: _parseSafeString(json['location']),
  employer_select_status: _parseSafeString(json['employer_select_status']),
  created_at: _parseSafeString(json['created_at']),
  created_date: _parseSafeString(json['created_date']),
  aadhar_no: _parseSafeString(json['aadhar_no']),
  mobile_no: _parseSafeString(json['mobile_no']),
  company_name: _parseSafeString(json['company_name']),
  cin_no: _parseSafeString(json['cin_no']),
  gender: _parseSafeString(json['gender']),
  skill: _parseSafeString(json['skill']),
  education: _parseSafeString(json['education']),
  experience: _parseSafeString(json['experience']),
  image: _parseSafeString(json['image']),
  user_profile_image: _parseSafeString(json['user_profile_image']),
  salary_range: _parseSafeString(json['salary_range']),
  salary_range_id: _parseSafeInt(json['salary_range_id']),
  salary: _parseSafeString(json['salary']),
  salary_amount: _parseSafeString(json['salary_amount']),
  salary_type_id: _parseSafeInt(json['salary_type_id']),
  salary_type: _parseSafeString(json['salary_type']),
  key_responsibilities: _parseSafeString(json['key_responsibilities']),
  qualification: _parseSafeString(json['qualification']),
  company_description: _parseSafeString(json['company_description']),
  main_category_name: _parseSafeString(json['main_category_name']),
  apply_status: _parseSafeString(json['apply_status']),
  save_status: _parseSafeNullableBool(json['save_status']),
  job_request_status: _parseSafeString(json['job_request_status']),
  job_request_date: _parseSafeString(json['job_request_date']),
  jab_request_id: _parseSafeString(json['jab_request_id']),
  job_expiry_date: _parseSafeString(json['job_expiry_date']),
  job_id: _parseSafeString(json['job_id']),
  state_id: _parseSafeInt(json['state_id']),
  district_id: _parseSafeInt(json['district_id']),
  gender_id: _parseSafeInt(json['gender_id']),
  education_id: _parseSafeInt(json['education_id']),
  main_category_id: _parseSafeString(json['main_category_id']),
  job_role_id: _parseSafeString(json['job_role_id']),
  job_role: _parseSafeString(json['job_role']),
  state_name: _parseSafeString(json['state_name']),
  district_name: _parseSafeString(json['district_name']),
  save_date: _parseSafeString(json['save_date']),
  apply_date: _parseSafeString(json['apply_date']),
  job_types:
      (json['job_types'] as List<dynamic>?)
          ?.map((e) => JobType.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  sub_categories:
      (json['sub_categories'] as List<dynamic>?)
          ?.map((e) => SubCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$JobImplToJson(_$JobImpl instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.user_id,
  'user_name': instance.user_name,
  'name': instance.name,
  'profile_image': instance.profile_image,
  'save_job_id': instance.save_job_id,
  'title': instance.title,
  'description': instance.description,
  'location': instance.location,
  'employer_select_status': instance.employer_select_status,
  'created_at': instance.created_at,
  'created_date': instance.created_date,
  'aadhar_no': instance.aadhar_no,
  'mobile_no': instance.mobile_no,
  'company_name': instance.company_name,
  'cin_no': instance.cin_no,
  'gender': instance.gender,
  'skill': instance.skill,
  'education': instance.education,
  'experience': instance.experience,
  'image': instance.image,
  'user_profile_image': instance.user_profile_image,
  'salary_range': instance.salary_range,
  'salary_range_id': instance.salary_range_id,
  'salary': instance.salary,
  'salary_amount': instance.salary_amount,
  'salary_type_id': instance.salary_type_id,
  'salary_type': instance.salary_type,
  'key_responsibilities': instance.key_responsibilities,
  'qualification': instance.qualification,
  'company_description': instance.company_description,
  'main_category_name': instance.main_category_name,
  'apply_status': instance.apply_status,
  'save_status': instance.save_status,
  'job_request_status': instance.job_request_status,
  'job_request_date': instance.job_request_date,
  'jab_request_id': instance.jab_request_id,
  'job_expiry_date': instance.job_expiry_date,
  'job_id': instance.job_id,
  'state_id': instance.state_id,
  'district_id': instance.district_id,
  'gender_id': instance.gender_id,
  'education_id': instance.education_id,
  'main_category_id': instance.main_category_id,
  'job_role_id': instance.job_role_id,
  'job_role': instance.job_role,
  'state_name': instance.state_name,
  'district_name': instance.district_name,
  'save_date': instance.save_date,
  'apply_date': instance.apply_date,
  'job_types': instance.job_types,
  'categories': instance.categories,
  'sub_categories': instance.sub_categories,
};

_$JobTypeImpl _$$JobTypeImplFromJson(Map<String, dynamic> json) =>
    _$JobTypeImpl(
      job_type_ids: _parseSafeInt(json['job_type_ids']),
      id: _parseSafeInt(json['id']),
      job_type_names: _parseSafeString(json['job_type_names']),
      job_type: _parseSafeString(json['job_type']),
    );

Map<String, dynamic> _$$JobTypeImplToJson(_$JobTypeImpl instance) =>
    <String, dynamic>{
      'job_type_ids': instance.job_type_ids,
      'id': instance.id,
      'job_type_names': instance.job_type_names,
      'job_type': instance.job_type,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      category_ids: _parseSafeInt(json['category_ids']),
      vacancies: _parseSafeInt(json['vacancies']),
      category_names: _parseSafeString(json['category_names']),
      isSelected: json['isSelected'] == null
          ? false
          : _parseSafeBool(json['isSelected']),
      category_applied: json['category_applied'] == null
          ? false
          : _parseSafeBool(json['category_applied']),
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'category_ids': instance.category_ids,
      'vacancies': instance.vacancies,
      'category_names': instance.category_names,
      'isSelected': instance.isSelected,
      'category_applied': instance.category_applied,
    };

_$SubCategoryImpl _$$SubCategoryImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoryImpl(
      vacancies: _parseSafeInt(json['vacancies']),
      sub_category_ids: _parseSafeInt(json['sub_category_ids']),
      sub_category_names: _parseSafeString(json['sub_category_names']),
    );

Map<String, dynamic> _$$SubCategoryImplToJson(_$SubCategoryImpl instance) =>
    <String, dynamic>{
      'vacancies': instance.vacancies,
      'sub_category_ids': instance.sub_category_ids,
      'sub_category_names': instance.sub_category_names,
    };

_$ApplyVacancyRequestImpl _$$ApplyVacancyRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ApplyVacancyRequestImpl(
  user_id: _parseSafeString(json['user_id']),
  job_id: _parseSafeString(json['job_id']),
  category_id:
      (json['category_id'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ApplyVacancyRequestImplToJson(
  _$ApplyVacancyRequestImpl instance,
) => <String, dynamic>{
  'user_id': instance.user_id,
  'job_id': instance.job_id,
  'category_id': instance.category_id,
};

_$ApplyVacancyResponseImpl _$$ApplyVacancyResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ApplyVacancyResponseImpl(
  code: _parseSafeInt(json['code']),
  status: _parseSafeString(json['status']),
  message: _parseSafeString(json['message']),
);

Map<String, dynamic> _$$ApplyVacancyResponseImplToJson(
  _$ApplyVacancyResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
};

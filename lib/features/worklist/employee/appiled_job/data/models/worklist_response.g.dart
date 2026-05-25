// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worklist_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorklistResponseImpl _$$WorklistResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WorklistResponseImpl(
  code: _parseSafeString(json['code']),
  status: _parseSafeString(json['status']),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => WorklistData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: _parseSafeString(json['message']),
);

Map<String, dynamic> _$$WorklistResponseImplToJson(
  _$WorklistResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'categories': instance.categories,
  'message': instance.message,
};

_$WorklistDataImpl _$$WorklistDataImplFromJson(Map<String, dynamic> json) =>
    _$WorklistDataImpl(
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
      created_date: _parseSafeString(json['created_date']),
      aadhar_no: _parseSafeString(json['aadhar_no']),
      mobile_no: _parseSafeString(json['mobile_no']),
      company_name: _parseSafeString(json['company_name']),
      gender: _parseSafeString(json['gender']),
      education: _parseSafeString(json['education']),
      experience: _parseSafeString(json['experience']),
      image: _parseSafeString(json['image']),
      salary_range: _parseSafeString(json['salary_range']),
      salary_range_id: _parseSafeString(json['salary_range_id']),
      salary: _parseSafeString(json['salary']),
      salary_amount: _parseSafeString(json['salary_amount']),
      salary_type_id: _parseSafeString(json['salary_type_id']),
      salary_type: _parseSafeString(json['salary_type']),
      key_responsibilities: _parseSafeString(json['key_responsibilities']),
      qualification: _parseSafeString(json['qualification']),
      company_description: _parseSafeString(json['company_description']),
      main_category_name: _parseSafeString(json['main_category_name']),
      apply_status: _parseSafeString(json['apply_status']),
      save_status: _parseSafeString(json['save_status']),
      job_request_status: _parseSafeString(json['job_request_status']),
      job_request_date: _parseSafeString(json['job_request_date']),
      jab_request_id: _parseSafeString(json['jab_request_id']),
      job_expiry_date: _parseSafeString(json['job_expiry_date']),
      job_id: _parseSafeString(json['job_id']),
      state_id: _parseSafeString(json['state_id']),
      district_id: _parseSafeString(json['district_id']),
      gender_id: _parseSafeString(json['gender_id']),
      education_id: _parseSafeString(json['education_id']),
      main_category_id: _parseSafeString(json['main_category_id']),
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

Map<String, dynamic> _$$WorklistDataImplToJson(_$WorklistDataImpl instance) =>
    <String, dynamic>{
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
      'created_date': instance.created_date,
      'aadhar_no': instance.aadhar_no,
      'mobile_no': instance.mobile_no,
      'company_name': instance.company_name,
      'gender': instance.gender,
      'education': instance.education,
      'experience': instance.experience,
      'image': instance.image,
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
      job_type_ids: _parseSafeString(json['job_type_ids']),
      id: _parseSafeString(json['id']),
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
      category_ids: _parseSafeString(json['category_ids']),
      vacancies: _parseSafeString(json['vacancies']),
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
      vacancies: _parseSafeString(json['vacancies']),
      sub_category_ids: _parseSafeString(json['sub_category_ids']),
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
          ?.map((e) => e as String)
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
  code: _parseSafeString(json['code']),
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

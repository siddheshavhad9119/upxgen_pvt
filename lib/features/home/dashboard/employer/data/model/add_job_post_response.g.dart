// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_job_post_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddJobPostResponseImpl _$$AddJobPostResponseImplFromJson(
  Map<String, dynamic> json,
) => _$AddJobPostResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$AddJobPostResponseImplToJson(
  _$AddJobPostResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
};

_$AddJobPostRequestImpl _$$AddJobPostRequestImplFromJson(
  Map<String, dynamic> json,
) => _$AddJobPostRequestImpl(
  user_id: json['user_id'] as String? ?? '',
  job_role_id: json['job_role_id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  description: json['description'] as String? ?? '',
  state_id: (json['state_id'] as num?)?.toInt() ?? 0,
  district_id: (json['district_id'] as num?)?.toInt() ?? 0,
  gender_id: (json['gender_id'] as num?)?.toInt() ?? 0,
  location: json['location'] as String? ?? '',
  job_type_ids:
      (json['job_type_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  company_name: json['company_name'] as String? ?? '',
  cin_no: json['cin_no'] as String? ?? '',
  salary_type_id: (json['salary_type_id'] as num?)?.toInt() ?? 0,
  salary_range_id: (json['salary_range_id'] as num?)?.toInt() ?? 0,
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => CategoryVacancy.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  main_category_id: json['main_category_id'] as String? ?? '',
  sub_categories:
      (json['sub_categories'] as List<dynamic>?)
          ?.map((e) => SubCategoryVacancy.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  key_responsibilities: json['key_responsibilities'] as String? ?? '',
  skill: json['skill'] as String? ?? '',
  education_id: (json['education_id'] as num?)?.toInt() ?? 0,
  experience: json['experience'] as String? ?? '',
  qualification: json['qualification'] as String? ?? '',
  company_description: json['company_description'] as String? ?? '',
  job_expiry_date: json['job_expiry_date'] as String? ?? '',
  job_post_image: json['job_post_image'] as String? ?? '',
  salary_amount: json['salary_amount'] as String? ?? '',
);

Map<String, dynamic> _$$AddJobPostRequestImplToJson(
  _$AddJobPostRequestImpl instance,
) => <String, dynamic>{
  'user_id': instance.user_id,
  'job_role_id': instance.job_role_id,
  'title': instance.title,
  'description': instance.description,
  'state_id': instance.state_id,
  'district_id': instance.district_id,
  'gender_id': instance.gender_id,
  'location': instance.location,
  'job_type_ids': instance.job_type_ids,
  'company_name': instance.company_name,
  'cin_no': instance.cin_no,
  'salary_type_id': instance.salary_type_id,
  'salary_range_id': instance.salary_range_id,
  'categories': instance.categories,
  'main_category_id': instance.main_category_id,
  'sub_categories': instance.sub_categories,
  'key_responsibilities': instance.key_responsibilities,
  'skill': instance.skill,
  'education_id': instance.education_id,
  'experience': instance.experience,
  'qualification': instance.qualification,
  'company_description': instance.company_description,
  'job_expiry_date': instance.job_expiry_date,
  'job_post_image': instance.job_post_image,
  'salary_amount': instance.salary_amount,
};

_$CategoryVacancyImpl _$$CategoryVacancyImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryVacancyImpl(
  category_id: (json['category_id'] as num?)?.toInt() ?? 0,
  vacancies: (json['vacancies'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$CategoryVacancyImplToJson(
  _$CategoryVacancyImpl instance,
) => <String, dynamic>{
  'category_id': instance.category_id,
  'vacancies': instance.vacancies,
};

_$SubCategoryVacancyImpl _$$SubCategoryVacancyImplFromJson(
  Map<String, dynamic> json,
) => _$SubCategoryVacancyImpl(
  sub_category_id: (json['sub_category_id'] as num?)?.toInt() ?? 0,
  vacancies: (json['vacancies'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$SubCategoryVacancyImplToJson(
  _$SubCategoryVacancyImpl instance,
) => <String, dynamic>{
  'sub_category_id': instance.sub_category_id,
  'vacancies': instance.vacancies,
};

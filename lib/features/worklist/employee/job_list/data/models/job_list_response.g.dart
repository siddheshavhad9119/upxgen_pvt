// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MidWorkListModelImpl _$$MidWorkListModelImplFromJson(
  Map<String, dynamic> json,
) => _$MidWorkListModelImpl(
  title: json['title'] as String? ?? '',
  companyName: json['companyName'] as String? ?? '',
  vacancy: json['vacancy'] as String? ?? '',
  salary: json['salary'] as String? ?? '',
  location: json['location'] as String? ?? '',
  qualification: json['qualification'] as String? ?? '',
  experiance: json['experiance'] as String? ?? '',
  time: json['time'] as String? ?? '',
  phoneNumber: json['phoneNumber'] as String? ?? '',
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
      code: (json['code'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => JobData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: json['message'] as String? ?? '',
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
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      job_type_id: json['job_type_id'] as String? ?? '',
      description: json['description'] as String? ?? '',
      location: json['location'] as String? ?? '',
      aadhar_no: json['aadhar_no'] as String? ?? '',
      company_name: json['company_name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      salary_range: json['salary_range'] as String? ?? '',
      category_id: json['category_id'] as String? ?? '',
      sub_category_id: json['sub_category_id'] as String? ?? '',
      category_name: json['category_name'] as String? ?? '',
      sub_category_name: json['sub_category_name'] as String? ?? '',
      job_type: json['job_type'] as String? ?? '',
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
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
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
  message: json['message'] as String? ?? '',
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
  id: json['id'] as String? ?? '',
  user_id: json['user_id'] as String? ?? '',
  user_name: json['user_name'] as String? ?? '',
  name: json['name'] as String? ?? '',
  profile_image: json['profile_image'] as String? ?? '',
  save_job_id: json['save_job_id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  description: json['description'] as String? ?? '',
  location: json['location'] as String? ?? '',
  employer_select_status: json['employer_select_status'] as String? ?? '',
  created_at: json['created_at'] as String? ?? '',
  created_date: json['created_date'] as String? ?? '',
  aadhar_no: json['aadhar_no'] as String? ?? '',
  mobile_no: json['mobile_no'] as String? ?? '',
  company_name: json['company_name'] as String? ?? '',
  cin_no: json['cin_no'] as String? ?? '',
  gender: json['gender'] as String? ?? '',
  skill: json['skill'] as String? ?? '',
  education: json['education'] as String? ?? '',
  experience: json['experience'] as String? ?? '',
  image: json['image'] as String? ?? '',
  user_profile_image: json['user_profile_image'] as String? ?? '',
  salary_range: json['salary_range'] as String? ?? '',
  salary_range_id: (json['salary_range_id'] as num?)?.toInt() ?? 0,
  salary: json['salary'] as String? ?? '',
  salary_amount: json['salary_amount'] as String? ?? '',
  salary_type_id: (json['salary_type_id'] as num?)?.toInt() ?? 0,
  salary_type: json['salary_type'] as String? ?? '',
  key_responsibilities: json['key_responsibilities'] as String? ?? '',
  qualification: json['qualification'] as String? ?? '',
  company_description: json['company_description'] as String? ?? '',
  main_category_name: json['main_category_name'] as String? ?? '',
  apply_status: json['apply_status'] as String? ?? '',
  save_status: json['save_status'] as bool?,
  job_request_status: json['job_request_status'] as String? ?? '',
  job_request_date: json['job_request_date'] as String? ?? '',
  jab_request_id: json['jab_request_id'] as String? ?? '',
  job_expiry_date: json['job_expiry_date'] as String? ?? '',
  job_id: json['job_id'] as String? ?? '',
  state_id: (json['state_id'] as num?)?.toInt() ?? 0,
  district_id: (json['district_id'] as num?)?.toInt() ?? 0,
  gender_id: (json['gender_id'] as num?)?.toInt() ?? 0,
  education_id: (json['education_id'] as num?)?.toInt() ?? 0,
  main_category_id: json['main_category_id'] as String? ?? '',
  job_role_id: json['job_role_id'] as String? ?? '',
  job_role: json['job_role'] as String? ?? '',
  state_name: json['state_name'] as String? ?? '',
  district_name: json['district_name'] as String? ?? '',
  save_date: json['save_date'] as String? ?? '',
  apply_date: json['apply_date'] as String? ?? '',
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
      job_type_ids: (json['job_type_ids'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num?)?.toInt() ?? 0,
      job_type_names: json['job_type_names'] as String? ?? '',
      job_type: json['job_type'] as String? ?? '',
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
      category_ids: (json['category_ids'] as num?)?.toInt() ?? 0,
      vacancies: (json['vacancies'] as num?)?.toInt() ?? 0,
      category_names: json['category_names'] as String? ?? '',
      isSelected: json['isSelected'] as bool? ?? false,
      category_applied: json['category_applied'] as bool? ?? false,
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
      vacancies: (json['vacancies'] as num?)?.toInt() ?? 0,
      sub_category_ids: (json['sub_category_ids'] as num?)?.toInt() ?? 0,
      sub_category_names: json['sub_category_names'] as String? ?? '',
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
  user_id: json['user_id'] as String? ?? '',
  job_id: json['job_id'] as String? ?? '',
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
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$ApplyVacancyResponseImplToJson(
  _$ApplyVacancyResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
};

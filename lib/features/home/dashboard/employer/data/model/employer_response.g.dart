// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployeerResponseImpl _$$EmployeerResponseImplFromJson(
  Map<String, dynamic> json,
) => _$EmployeerResponseImpl(
  code: json['code'] as String? ?? '',
  status: json['status'] as String? ?? '',
  count: json['count'] as String? ?? '',
  posted_status: json['posted_status'] as bool? ?? false,
  total_jobs_posted: json['total_jobs_posted'] == null
      ? ''
      : const _StringConverter().fromJson(json['total_jobs_posted']),
  message: json['message'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => EmployeerData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$EmployeerResponseImplToJson(
  _$EmployeerResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'count': instance.count,
  'posted_status': instance.posted_status,
  'total_jobs_posted': const _StringConverter().toJson(
    instance.total_jobs_posted,
  ),
  'message': instance.message,
  'data': instance.data,
};

_$EmployeerDataImpl _$$EmployeerDataImplFromJson(
  Map<String, dynamic> json,
) => _$EmployeerDataImpl(
  id: json['id'] == null ? '' : const _StringConverter().fromJson(json['id']),
  user_id: json['user_id'] == null
      ? ''
      : const _StringConverter().fromJson(json['user_id']),
  available_status: json['available_status'] as String? ?? '',
  selected_status: json['selected_status'] as String? ?? '',
  already_applied: json['already_applied'] as String? ?? '',
  user_name: json['user_name'] as String? ?? '',
  mobile_no: json['mobile_no'] as String? ?? '',
  email: json['email'] as String? ?? '',
  mentor_education: json['mentor_education'] as String? ?? '',
  mentor_experience: json['mentor_experience'] as String? ?? '',
  skill: json['skill'] as String? ?? '',
  mentor_skill: json['mentor_skill'] as String? ?? '',
  designation: json['designation'] as String? ?? '',
  address: json['address'] as String? ?? '',
  profile_image: json['profile_image'] as String? ?? '',
  aadhar_image: json['aadhar_image'] as String? ?? '',
  image: json['image'] as String? ?? '',
  job_request_date: json['job_request_date'] as String? ?? '',
  job_request_id: json['job_request_id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  description: json['description'] as String? ?? '',
  location: json['location'] as String? ?? '',
  name: json['name'] as String? ?? '',
  company_name: json['company_name'] as String? ?? '',
  salary_amount: json['salary_amount'] == null
      ? ''
      : const _StringConverter().fromJson(json['salary_amount']),
  salary: json['salary'] == null
      ? ''
      : const _StringConverter().fromJson(json['salary']),
  salary_type: json['salary_type'] as String? ?? '',
  created_at: json['created_at'] as String? ?? '',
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
  mentor_connected_status: json['mentor_connected_status'] as bool? ?? false,
  job_title: json['job_title'] as String? ?? '',
  job_id: json['job_id'] as String? ?? '',
  empdata:
      (json['empdata'] as List<dynamic>?)
          ?.map((e) => EmpData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$EmployeerDataImplToJson(_$EmployeerDataImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'user_id': const _StringConverter().toJson(instance.user_id),
      'available_status': instance.available_status,
      'selected_status': instance.selected_status,
      'already_applied': instance.already_applied,
      'user_name': instance.user_name,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'mentor_education': instance.mentor_education,
      'mentor_experience': instance.mentor_experience,
      'skill': instance.skill,
      'mentor_skill': instance.mentor_skill,
      'designation': instance.designation,
      'address': instance.address,
      'profile_image': instance.profile_image,
      'aadhar_image': instance.aadhar_image,
      'image': instance.image,
      'job_request_date': instance.job_request_date,
      'job_request_id': instance.job_request_id,
      'title': instance.title,
      'description': instance.description,
      'location': instance.location,
      'name': instance.name,
      'company_name': instance.company_name,
      'salary_amount': const _StringConverter().toJson(instance.salary_amount),
      'salary': const _StringConverter().toJson(instance.salary),
      'salary_type': instance.salary_type,
      'created_at': instance.created_at,
      'job_types': instance.job_types,
      'categories': instance.categories,
      'sub_categories': instance.sub_categories,
      'mentor_connected_status': instance.mentor_connected_status,
      'job_title': instance.job_title,
      'job_id': instance.job_id,
      'empdata': instance.empdata,
    };

_$EmpDataImpl _$$EmpDataImplFromJson(Map<String, dynamic> json) =>
    _$EmpDataImpl(
      job_request_id: json['job_request_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['job_request_id']),
      job_id: json['job_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['job_id']),
      job_request_status: json['job_request_status'] as String?,
      job_request_date: json['job_request_date'] as String?,
      status_date: json['status_date'] as String?,
      user_id: json['user_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['user_id']),
      user_name: json['user_name'] as String? ?? '',
      mobile_no: json['mobile_no'] == null
          ? ''
          : const _StringConverter().fromJson(json['mobile_no']),
      email: json['email'] as String? ?? '',
      select_status: json['select_status'] as String?,
      apply_status: json['apply_status'] as String?,
      apply_date: json['apply_date'] as String?,
    );

Map<String, dynamic> _$$EmpDataImplToJson(
  _$EmpDataImpl instance,
) => <String, dynamic>{
  'job_request_id': const _StringConverter().toJson(instance.job_request_id),
  'job_id': const _StringConverter().toJson(instance.job_id),
  'job_request_status': instance.job_request_status,
  'job_request_date': instance.job_request_date,
  'status_date': instance.status_date,
  'user_id': const _StringConverter().toJson(instance.user_id),
  'user_name': instance.user_name,
  'mobile_no': const _StringConverter().toJson(instance.mobile_no),
  'email': instance.email,
  'select_status': instance.select_status,
  'apply_status': instance.apply_status,
  'apply_date': instance.apply_date,
};

_$JobTypeImpl _$$JobTypeImplFromJson(Map<String, dynamic> json) =>
    _$JobTypeImpl(
      job_type_ids: json['job_type_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['job_type_ids']),
      job_type_names: json['job_type_names'] as String? ?? '',
    );

Map<String, dynamic> _$$JobTypeImplToJson(_$JobTypeImpl instance) =>
    <String, dynamic>{
      'job_type_ids': const _StringConverter().toJson(instance.job_type_ids),
      'job_type_names': instance.job_type_names,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      category_ids: json['category_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['category_ids']),
      category_names: json['category_names'] as String? ?? '',
      vacancies: json['vacancies'] == null
          ? ''
          : const _StringConverter().fromJson(json['vacancies']),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'category_ids': const _StringConverter().toJson(instance.category_ids),
      'category_names': instance.category_names,
      'vacancies': const _StringConverter().toJson(instance.vacancies),
      'name': instance.name,
    };

_$SubCategoryImpl _$$SubCategoryImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoryImpl(
      sub_category_ids: json['sub_category_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['sub_category_ids']),
      sub_category_names: json['sub_category_names'] as String? ?? '',
      name: json['name'] as String? ?? '',
      vacancies: json['vacancies'] == null
          ? ''
          : const _StringConverter().fromJson(json['vacancies']),
    );

Map<String, dynamic> _$$SubCategoryImplToJson(_$SubCategoryImpl instance) =>
    <String, dynamic>{
      'sub_category_ids': const _StringConverter().toJson(
        instance.sub_category_ids,
      ),
      'sub_category_names': instance.sub_category_names,
      'name': instance.name,
      'vacancies': const _StringConverter().toJson(instance.vacancies),
    };

_$EmployeerRequestImpl _$$EmployeerRequestImplFromJson(
  Map<String, dynamic> json,
) => _$EmployeerRequestImpl(
  token: json['token'] as String? ?? '',
  user_id: json['user_id'] as String? ?? '',
  job_id: json['job_id'] as String? ?? '',
  employee_ids:
      (json['employee_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$$EmployeerRequestImplToJson(
  _$EmployeerRequestImpl instance,
) => <String, dynamic>{
  'token': instance.token,
  'user_id': instance.user_id,
  'job_id': instance.job_id,
  'employee_ids': instance.employee_ids,
};

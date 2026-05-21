// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JobResponseImpl _$$JobResponseImplFromJson(Map<String, dynamic> json) =>
    _$JobResponseImpl(
      code: (json['code'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => JobType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$$JobResponseImplToJson(_$JobResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'message': instance.message,
    };

_$JobTypeImpl _$$JobTypeImplFromJson(Map<String, dynamic> json) =>
    _$JobTypeImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      job_type: json['job_type'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$JobTypeImplToJson(_$JobTypeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'job_type': instance.job_type,
      'name': instance.name,
    };

_$ExperienceResponseImpl _$$ExperienceResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ExperienceResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Experience.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$ExperienceResponseImplToJson(
  _$ExperienceResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$ExperienceImpl _$$ExperienceImplFromJson(Map<String, dynamic> json) =>
    _$ExperienceImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      experience: json['experience'] as String? ?? '',
    );

Map<String, dynamic> _$$ExperienceImplToJson(_$ExperienceImpl instance) =>
    <String, dynamic>{'id': instance.id, 'experience': instance.experience};

_$CurrentYearResponseImpl _$$CurrentYearResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CurrentYearResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => CurrentYear.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$CurrentYearResponseImplToJson(
  _$CurrentYearResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$CurrentYearImpl _$$CurrentYearImplFromJson(Map<String, dynamic> json) =>
    _$CurrentYearImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      year: json['year'] as String? ?? '',
    );

Map<String, dynamic> _$$CurrentYearImplToJson(_$CurrentYearImpl instance) =>
    <String, dynamic>{'id': instance.id, 'year': instance.year};

_$GenderResponseImpl _$$GenderResponseImplFromJson(Map<String, dynamic> json) =>
    _$GenderResponseImpl(
      code: (json['code'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => GenderType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$$GenderResponseImplToJson(
  _$GenderResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$GenderTypeImpl _$$GenderTypeImplFromJson(Map<String, dynamic> json) =>
    _$GenderTypeImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      gender: json['gender'] as String? ?? '',
    );

Map<String, dynamic> _$$GenderTypeImplToJson(_$GenderTypeImpl instance) =>
    <String, dynamic>{'id': instance.id, 'gender': instance.gender};

_$EducationResponseImpl _$$EducationResponseImplFromJson(
  Map<String, dynamic> json,
) => _$EducationResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Education.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$EducationResponseImplToJson(
  _$EducationResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$EducationImpl _$$EducationImplFromJson(Map<String, dynamic> json) =>
    _$EducationImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      education: json['education'] as String? ?? '',
    );

Map<String, dynamic> _$$EducationImplToJson(_$EducationImpl instance) =>
    <String, dynamic>{'id': instance.id, 'education': instance.education};

_$SalaryResponseImpl _$$SalaryResponseImplFromJson(Map<String, dynamic> json) =>
    _$SalaryResponseImpl(
      code: (json['code'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => SalaryRange.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$$SalaryResponseImplToJson(
  _$SalaryResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$SalaryRangeImpl _$$SalaryRangeImplFromJson(Map<String, dynamic> json) =>
    _$SalaryRangeImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      salary: json['salary'] as String? ?? '',
      salary_type: json['salary_type'] as String? ?? '',
    );

Map<String, dynamic> _$$SalaryRangeImplToJson(_$SalaryRangeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'salary': instance.salary,
      'salary_type': instance.salary_type,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuizListResponse _$QuizListResponseFromJson(Map<String, dynamic> json) =>
    QuizListResponse(
      code: (json['code'] as num?)?.toInt(),
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => QuizData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuizListResponseToJson(QuizListResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

QuizData _$QuizDataFromJson(Map<String, dynamic> json) => QuizData(
  id: _strFromJson(json['id']),
  title: _strFromJson(json['title']),
  url: _strFromJson(json['url']),
  image: _strFromJson(json['image']),
  courseId: _strFromJson(json['course_id']),
  lessons: json['lessons'] == null
      ? const []
      : _lessonsFromJson(json['lessons']),
);

Map<String, dynamic> _$QuizDataToJson(QuizData instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'url': instance.url,
  'image': instance.image,
  'course_id': instance.courseId,
  'lessons': instance.lessons,
};

QuizLesson _$QuizLessonFromJson(Map<String, dynamic> json) => QuizLesson(
  id: _strFromJson(json['id']),
  title: _strFromJson(json['title']),
  duration: _strFromJson(json['duration']),
  lessonType: _strFromJson(json['lesson_type']),
  videoType: _strFromJson(json['video_type']),
  videoUrl: _strFromJson(json['video_url']),
  sectionId: _strFromJson(json['section_id']),
  isFree: _strFromJson(json['is_free']),
  order: _strFromJson(json['order']),
);

Map<String, dynamic> _$QuizLessonToJson(QuizLesson instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'duration': instance.duration,
      'lesson_type': instance.lessonType,
      'video_type': instance.videoType,
      'video_url': instance.videoUrl,
      'section_id': instance.sectionId,
      'is_free': instance.isFree,
      'order': instance.order,
    };

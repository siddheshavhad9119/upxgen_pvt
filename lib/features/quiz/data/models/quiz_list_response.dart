// lib/features/quiz/data/models/quiz_list_response.dart

import 'package:json_annotation/json_annotation.dart';

part 'quiz_list_response.g.dart';

String? _strFromJson(dynamic v) => v?.toString();

List<QuizLesson> _lessonsFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.whereType<Map<String, dynamic>>().map(QuizLesson.fromJson).toList();
}

@JsonSerializable()
class QuizListResponse {
  @JsonKey(name: 'code')
  final int? code;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<QuizData>? data;

  const QuizListResponse({this.code, this.status, this.message, this.data});

  factory QuizListResponse.fromJson(Map<String, dynamic> json) =>
      _$QuizListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$QuizListResponseToJson(this);
}

@JsonSerializable()
class QuizData {
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String? id;
  @JsonKey(name: 'title', fromJson: _strFromJson)
  final String? title;
  @JsonKey(name: 'url', fromJson: _strFromJson)
  final String? url;
  @JsonKey(name: 'image', fromJson: _strFromJson)
  final String? image;
  @JsonKey(name: 'course_id', fromJson: _strFromJson)
  final String? courseId;
  @JsonKey(name: 'lessons', fromJson: _lessonsFromJson)
  final List<QuizLesson> lessons;

  const QuizData({
    this.id,
    this.title,
    this.url,
    this.image,
    this.courseId,
    this.lessons = const [],
  });

  factory QuizData.fromJson(Map<String, dynamic> json) =>
      _$QuizDataFromJson(json);

  Map<String, dynamic> toJson() => _$QuizDataToJson(this);
}

@JsonSerializable()
class QuizLesson {
  @JsonKey(name: 'id', fromJson: _strFromJson)
  final String? id;
  @JsonKey(name: 'title', fromJson: _strFromJson)
  final String? title;
  @JsonKey(name: 'duration', fromJson: _strFromJson)
  final String? duration;
  @JsonKey(name: 'lesson_type', fromJson: _strFromJson)
  final String? lessonType;
  @JsonKey(name: 'video_type', fromJson: _strFromJson)
  final String? videoType;
  @JsonKey(name: 'video_url', fromJson: _strFromJson)
  final String? videoUrl;
  @JsonKey(name: 'section_id', fromJson: _strFromJson)
  final String? sectionId;
  @JsonKey(name: 'is_free', fromJson: _strFromJson)
  final String? isFree;
  @JsonKey(name: 'order', fromJson: _strFromJson)
  final String? order;

  const QuizLesson({
    this.id,
    this.title,
    this.duration,
    this.lessonType,
    this.videoType,
    this.videoUrl,
    this.sectionId,
    this.isFree,
    this.order,
  });

  factory QuizLesson.fromJson(Map<String, dynamic> json) =>
      _$QuizLessonFromJson(json);

  Map<String, dynamic> toJson() => _$QuizLessonToJson(this);
}

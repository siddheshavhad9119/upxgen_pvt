// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total_strick_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TotalStrickResponseImpl _$$TotalStrickResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TotalStrickResponseImpl(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  totalCount: json['total_count'] as String?,
  totalStrickCount: json['total_strick_count'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => StrickData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  streakMaster:
      (json['streak_master'] as List<dynamic>?)
          ?.map((e) => StreakMaster.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$TotalStrickResponseImplToJson(
  _$TotalStrickResponseImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'total_count': instance.totalCount,
  'total_strick_count': instance.totalStrickCount,
  'data': instance.data,
  'streak_master': instance.streakMaster,
};

_$DailyActivityImpl _$$DailyActivityImplFromJson(Map<String, dynamic> json) =>
    _$DailyActivityImpl(
      count: json['count'] as String?,
      percentage: json['percentage'] as String?,
    );

Map<String, dynamic> _$$DailyActivityImplToJson(_$DailyActivityImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'percentage': instance.percentage,
    };

_$NetworkingImpl _$$NetworkingImplFromJson(Map<String, dynamic> json) =>
    _$NetworkingImpl(
      count: json['count'] as String?,
      percentage: json['percentage'] as String?,
    );

Map<String, dynamic> _$$NetworkingImplToJson(_$NetworkingImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'percentage': instance.percentage,
    };

_$QuizImpl _$$QuizImplFromJson(Map<String, dynamic> json) => _$QuizImpl(
  count: json['count'] as String?,
  percentage: json['percentage'] as String?,
);

Map<String, dynamic> _$$QuizImplToJson(_$QuizImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'percentage': instance.percentage,
    };

_$StrickDataImpl _$$StrickDataImplFromJson(Map<String, dynamic> json) =>
    _$StrickDataImpl(
      dailyActivity: ActivityData.fromJson(
        json['daily_activity'] as Map<String, dynamic>,
      ),
      networking: ActivityData.fromJson(
        json['networking'] as Map<String, dynamic>,
      ),
      quiz: ActivityData.fromJson(json['quiz'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$StrickDataImplToJson(_$StrickDataImpl instance) =>
    <String, dynamic>{
      'daily_activity': instance.dailyActivity,
      'networking': instance.networking,
      'quiz': instance.quiz,
    };

_$ActivityDataImpl _$$ActivityDataImplFromJson(Map<String, dynamic> json) =>
    _$ActivityDataImpl(
      count: json['count'] as String? ?? '',
      percentage: json['percentage'] as String? ?? '',
    );

Map<String, dynamic> _$$ActivityDataImplToJson(_$ActivityDataImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'percentage': instance.percentage,
    };

_$StreakMasterImpl _$$StreakMasterImplFromJson(Map<String, dynamic> json) =>
    _$StreakMasterImpl(
      id: json['id'] as String?,
      type: json['type'] as String?,
      taskName: json['task_name'] as String?,
      strickValue: json['strick_value'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$StreakMasterImplToJson(_$StreakMasterImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'task_name': instance.taskName,
      'strick_value': instance.strickValue,
      'description': instance.description,
    };

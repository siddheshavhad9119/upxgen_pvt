// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuizResponseImpl _$$QuizResponseImplFromJson(Map<String, dynamic> json) =>
    _$QuizResponseImpl(
      code: (json['code'] as num?)?.toInt(),
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => QuizData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$QuizResponseImplToJson(_$QuizResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$QuizDataImpl _$$QuizDataImplFromJson(Map<String, dynamic> json) =>
    _$QuizDataImpl(
      strickValue: json['strick_value'] as String?,
      strickCount: json['strick_count'] as String?,
      totalStrickCount: (json['total_strick_count'] as num?)?.toInt(),
      quizId: json['quiz_id'] as String?,
    );

Map<String, dynamic> _$$QuizDataImplToJson(_$QuizDataImpl instance) =>
    <String, dynamic>{
      'strick_value': instance.strickValue,
      'strick_count': instance.strickCount,
      'total_strick_count': instance.totalStrickCount,
      'quiz_id': instance.quizId,
    };

_$ClaimResponseImpl _$$ClaimResponseImplFromJson(Map<String, dynamic> json) =>
    _$ClaimResponseImpl(
      code: (json['code'] as num?)?.toInt(),
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ClaimData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ClaimResponseImplToJson(_$ClaimResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$ClaimDataImpl _$$ClaimDataImplFromJson(Map<String, dynamic> json) =>
    _$ClaimDataImpl(
      day: json['day'] as String? ?? '',
      isClaimed: json['is_claimed'] as String? ?? '',
      isToday: json['is_today'] as String? ?? '',
      claimedToday: json['claimed_today'] as String? ?? '',
      totalStrickCount: json['total_strick_count'] as String? ?? '',
      requestedStreak: json['requested_streak'] as String? ?? '',
      convertedStreak: json['converted_streak'] as String? ?? '',
      coinsAdded: json['coins_added'] as String? ?? '',
      remainingStreak: json['remaining_streak'] as String? ?? '',
      totalCoins: json['total_coins'] as String? ?? '',
    );

Map<String, dynamic> _$$ClaimDataImplToJson(_$ClaimDataImpl instance) =>
    <String, dynamic>{
      'day': instance.day,
      'is_claimed': instance.isClaimed,
      'is_today': instance.isToday,
      'claimed_today': instance.claimedToday,
      'total_strick_count': instance.totalStrickCount,
      'requested_streak': instance.requestedStreak,
      'converted_streak': instance.convertedStreak,
      'coins_added': instance.coinsAdded,
      'remaining_streak': instance.remainingStreak,
      'total_coins': instance.totalCoins,
    };

_$CoinResponseImpl _$$CoinResponseImplFromJson(Map<String, dynamic> json) =>
    _$CoinResponseImpl(
      code: (json['code'] as num?)?.toInt(),
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CoinData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CoinResponseImplToJson(_$CoinResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$CoinDataImpl _$$CoinDataImplFromJson(Map<String, dynamic> json) =>
    _$CoinDataImpl(
      coinCount: json['coin_count'] as String?,
      totalCoinCount: (json['total_coin_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$CoinDataImplToJson(_$CoinDataImpl instance) =>
    <String, dynamic>{
      'coin_count': instance.coinCount,
      'total_coin_count': instance.totalCoinCount,
    };

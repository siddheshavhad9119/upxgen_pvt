// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_awards_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CoinTaskResponseImpl _$$CoinTaskResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CoinTaskResponseImpl(
  status: json['status'] as bool? ?? false,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => CoinTaskDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$CoinTaskResponseImplToJson(
  _$CoinTaskResponseImpl instance,
) => <String, dynamic>{'status': instance.status, 'data': instance.data};

_$CoinTaskDtoImpl _$$CoinTaskDtoImplFromJson(Map<String, dynamic> json) =>
    _$CoinTaskDtoImpl(
      task_name: json['task_name'] as String? ?? '',
      coin_master_id: json['coin_master_id'] as String? ?? '',
      description: json['description'] as String? ?? '',
      coin_value: json['coin_value'] as String? ?? '',
    );

Map<String, dynamic> _$$CoinTaskDtoImplToJson(_$CoinTaskDtoImpl instance) =>
    <String, dynamic>{
      'task_name': instance.task_name,
      'coin_master_id': instance.coin_master_id,
      'description': instance.description,
      'coin_value': instance.coin_value,
    };

_$CoinTaskModelImpl _$$CoinTaskModelImplFromJson(Map<String, dynamic> json) =>
    _$CoinTaskModelImpl(
      title: json['title'] as String? ?? '',
      coins: json['coins'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );

Map<String, dynamic> _$$CoinTaskModelImplToJson(_$CoinTaskModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'coins': instance.coins,
      'description': instance.description,
    };

_$CoinAwardsDataResponseImpl _$$CoinAwardsDataResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CoinAwardsDataResponseImpl(
  code: json['code'] == null
      ? ''
      : const _StringConverter().fromJson(json['code']),
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
  user_total_coins: json['user_total_coins'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => CoinAwardsData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$CoinAwardsDataResponseImplToJson(
  _$CoinAwardsDataResponseImpl instance,
) => <String, dynamic>{
  'code': const _StringConverter().toJson(instance.code),
  'status': instance.status,
  'message': instance.message,
  'user_total_coins': instance.user_total_coins,
  'data': instance.data,
};

_$CoinAwardsDataImpl _$$CoinAwardsDataImplFromJson(Map<String, dynamic> json) =>
    _$CoinAwardsDataImpl(
      award_id: json['award_id'] as String? ?? '',
      award_name: json['award_name'] as String? ?? '',
      coin_status: json['coin_status'] as String? ?? '',
      award_coins: json['award_coins'] as String? ?? '',
      award_description: json['award_description'] as String? ?? '',
      created_at: json['created_at'] as String? ?? '',
      redeemed: json['redeemed'] as String? ?? '',
      remaining: json['remaining'] as String? ?? '',
    );

Map<String, dynamic> _$$CoinAwardsDataImplToJson(
  _$CoinAwardsDataImpl instance,
) => <String, dynamic>{
  'award_id': instance.award_id,
  'award_name': instance.award_name,
  'coin_status': instance.coin_status,
  'award_coins': instance.award_coins,
  'award_description': instance.award_description,
  'created_at': instance.created_at,
  'redeemed': instance.redeemed,
  'remaining': instance.remaining,
};

_$CoinDetailsResponseImpl _$$CoinDetailsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CoinDetailsResponseImpl(
  code: json['code'] == null
      ? ''
      : const _StringConverter().fromJson(json['code']),
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
  total_coins: json['total_coins'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => CoinsData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$CoinDetailsResponseImplToJson(
  _$CoinDetailsResponseImpl instance,
) => <String, dynamic>{
  'code': const _StringConverter().toJson(instance.code),
  'status': instance.status,
  'message': instance.message,
  'total_coins': instance.total_coins,
  'data': instance.data,
};

_$CoinsDataImpl _$$CoinsDataImplFromJson(Map<String, dynamic> json) =>
    _$CoinsDataImpl(
      task: json['task'] as String? ?? '',
      user_coins: json['user_coins'] as String? ?? '',
      coin_value: json['coin_value'] == null
          ? ''
          : const _StringConverter().fromJson(json['coin_value']),
      description: json['description'] as String? ?? '',
    );

Map<String, dynamic> _$$CoinsDataImplToJson(_$CoinsDataImpl instance) =>
    <String, dynamic>{
      'task': instance.task,
      'user_coins': instance.user_coins,
      'coin_value': const _StringConverter().toJson(instance.coin_value),
      'description': instance.description,
    };

_$RedeemHistoryResponseImpl _$$RedeemHistoryResponseImplFromJson(
  Map<String, dynamic> json,
) => _$RedeemHistoryResponseImpl(
  code: json['code'] == null
      ? ''
      : const _StringConverter().fromJson(json['code']),
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
  coin_balance: json['coin_balance'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => RedeemHistoryData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$RedeemHistoryResponseImplToJson(
  _$RedeemHistoryResponseImpl instance,
) => <String, dynamic>{
  'code': const _StringConverter().toJson(instance.code),
  'status': instance.status,
  'message': instance.message,
  'coin_balance': instance.coin_balance,
  'data': instance.data,
};

_$RedeemHistoryDataImpl _$$RedeemHistoryDataImplFromJson(
  Map<String, dynamic> json,
) => _$RedeemHistoryDataImpl(
  redeem_id: json['redeem_id'] as String? ?? '',
  award_id: json['award_id'] as String? ?? '',
  award_name: json['award_name'] as String? ?? '',
  award_description: json['award_description'] as String? ?? '',
  redeem_coins: json['redeem_coins'] as String? ?? '',
  redeem_date: json['redeem_date'] as String? ?? '',
);

Map<String, dynamic> _$$RedeemHistoryDataImplToJson(
  _$RedeemHistoryDataImpl instance,
) => <String, dynamic>{
  'redeem_id': instance.redeem_id,
  'award_id': instance.award_id,
  'award_name': instance.award_name,
  'award_description': instance.award_description,
  'redeem_coins': instance.redeem_coins,
  'redeem_date': instance.redeem_date,
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WalletResponseImpl _$$WalletResponseImplFromJson(Map<String, dynamic> json) =>
    _$WalletResponseImpl(
      status: json['status'] as bool,
      alreadyDeducted: json['alreadyDeducted'] as bool? ?? false,
      callSuccessFound: json['callSuccessFound'] as bool? ?? false,
      message: json['message'] as String,
      freeCallCount: (json['freeCallCount'] as num?)?.toInt() ?? 0,
      statusCode: (json['statusCode'] as num).toInt(),
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) => RazorpayOrderData.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WalletResponseImplToJson(
  _$WalletResponseImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'alreadyDeducted': instance.alreadyDeducted,
  'callSuccessFound': instance.callSuccessFound,
  'message': instance.message,
  'freeCallCount': instance.freeCallCount,
  'statusCode': instance.statusCode,
  'data': instance.data,
};

_$RazorpayOrderDataImpl _$$RazorpayOrderDataImplFromJson(
  Map<String, dynamic> json,
) => _$RazorpayOrderDataImpl(
  balance: json['balance'] as String,
  orderId: json['orderId'] as String,
  amount: json['amount'] as String,
  currency: json['currency'] as String,
);

Map<String, dynamic> _$$RazorpayOrderDataImplToJson(
  _$RazorpayOrderDataImpl instance,
) => <String, dynamic>{
  'balance': instance.balance,
  'orderId': instance.orderId,
  'amount': instance.amount,
  'currency': instance.currency,
};

_$WalletHistoryResponseImpl _$$WalletHistoryResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WalletHistoryResponseImpl(
  status: json['status'] as bool,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => WalletHistoryData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$WalletHistoryResponseImplToJson(
  _$WalletHistoryResponseImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$WalletHistoryDataImpl _$$WalletHistoryDataImplFromJson(
  Map<String, dynamic> json,
) => _$WalletHistoryDataImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  type: json['type'] as String,
  name: json['name'] as String,
  amount: json['amount'] as String,
  paymentId: json['paymentId'] as String,
  description: json['description'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$$WalletHistoryDataImplToJson(
  _$WalletHistoryDataImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'type': instance.type,
  'name': instance.name,
  'amount': instance.amount,
  'paymentId': instance.paymentId,
  'description': instance.description,
  'createdAt': instance.createdAt,
};

_$FreeCallResponseImpl _$$FreeCallResponseImplFromJson(
  Map<String, dynamic> json,
) => _$FreeCallResponseImpl(
  status: json['status'] as bool,
  alreadyDeducted: json['alreadyDeducted'] as bool,
  message: json['message'] as String,
  statusCode: (json['statusCode'] as num).toInt(),
  freeCallCount: (json['freeCallCount'] as num).toInt(),
);

Map<String, dynamic> _$$FreeCallResponseImplToJson(
  _$FreeCallResponseImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'alreadyDeducted': instance.alreadyDeducted,
  'message': instance.message,
  'statusCode': instance.statusCode,
  'freeCallCount': instance.freeCallCount,
};

_$InsertCallResponseImpl _$$InsertCallResponseImplFromJson(
  Map<String, dynamic> json,
) => _$InsertCallResponseImpl(
  code: (json['code'] as num).toInt(),
  status: json['status'] as bool,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => InsertCallData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$InsertCallResponseImplToJson(
  _$InsertCallResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$InsertCallDataImpl _$$InsertCallDataImplFromJson(Map<String, dynamic> json) =>
    _$InsertCallDataImpl(
      employeeId: json['employeeId'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$$InsertCallDataImplToJson(
  _$InsertCallDataImpl instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'message': instance.message,
};

_$LanguageStatusResponseImpl _$$LanguageStatusResponseImplFromJson(
  Map<String, dynamic> json,
) => _$LanguageStatusResponseImpl(
  code: (json['code'] as num).toInt(),
  status: json['status'] as String,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => LanguageData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$LanguageStatusResponseImplToJson(
  _$LanguageStatusResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$LanguageDataImpl _$$LanguageDataImplFromJson(Map<String, dynamic> json) =>
    _$LanguageDataImpl(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      language: json['language'] as String,
    );

Map<String, dynamic> _$$LanguageDataImplToJson(_$LanguageDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'type': instance.type,
      'name': instance.name,
      'language': instance.language,
    };

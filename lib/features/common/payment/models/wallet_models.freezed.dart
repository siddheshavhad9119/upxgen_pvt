// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WalletResponse _$WalletResponseFromJson(Map<String, dynamic> json) {
  return _WalletResponse.fromJson(json);
}

/// @nodoc
mixin _$WalletResponse {
  bool get status => throw _privateConstructorUsedError;
  bool get alreadyDeducted => throw _privateConstructorUsedError;
  bool get callSuccessFound => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  int get freeCallCount => throw _privateConstructorUsedError;
  int get statusCode => throw _privateConstructorUsedError;
  List<RazorpayOrderData> get data => throw _privateConstructorUsedError;

  /// Serializes this WalletResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletResponseCopyWith<WalletResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletResponseCopyWith<$Res> {
  factory $WalletResponseCopyWith(
    WalletResponse value,
    $Res Function(WalletResponse) then,
  ) = _$WalletResponseCopyWithImpl<$Res, WalletResponse>;
  @useResult
  $Res call({
    bool status,
    bool alreadyDeducted,
    bool callSuccessFound,
    String message,
    int freeCallCount,
    int statusCode,
    List<RazorpayOrderData> data,
  });
}

/// @nodoc
class _$WalletResponseCopyWithImpl<$Res, $Val extends WalletResponse>
    implements $WalletResponseCopyWith<$Res> {
  _$WalletResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? alreadyDeducted = null,
    Object? callSuccessFound = null,
    Object? message = null,
    Object? freeCallCount = null,
    Object? statusCode = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool,
            alreadyDeducted: null == alreadyDeducted
                ? _value.alreadyDeducted
                : alreadyDeducted // ignore: cast_nullable_to_non_nullable
                      as bool,
            callSuccessFound: null == callSuccessFound
                ? _value.callSuccessFound
                : callSuccessFound // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            freeCallCount: null == freeCallCount
                ? _value.freeCallCount
                : freeCallCount // ignore: cast_nullable_to_non_nullable
                      as int,
            statusCode: null == statusCode
                ? _value.statusCode
                : statusCode // ignore: cast_nullable_to_non_nullable
                      as int,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<RazorpayOrderData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WalletResponseImplCopyWith<$Res>
    implements $WalletResponseCopyWith<$Res> {
  factory _$$WalletResponseImplCopyWith(
    _$WalletResponseImpl value,
    $Res Function(_$WalletResponseImpl) then,
  ) = __$$WalletResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool status,
    bool alreadyDeducted,
    bool callSuccessFound,
    String message,
    int freeCallCount,
    int statusCode,
    List<RazorpayOrderData> data,
  });
}

/// @nodoc
class __$$WalletResponseImplCopyWithImpl<$Res>
    extends _$WalletResponseCopyWithImpl<$Res, _$WalletResponseImpl>
    implements _$$WalletResponseImplCopyWith<$Res> {
  __$$WalletResponseImplCopyWithImpl(
    _$WalletResponseImpl _value,
    $Res Function(_$WalletResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalletResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? alreadyDeducted = null,
    Object? callSuccessFound = null,
    Object? message = null,
    Object? freeCallCount = null,
    Object? statusCode = null,
    Object? data = null,
  }) {
    return _then(
      _$WalletResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        alreadyDeducted: null == alreadyDeducted
            ? _value.alreadyDeducted
            : alreadyDeducted // ignore: cast_nullable_to_non_nullable
                  as bool,
        callSuccessFound: null == callSuccessFound
            ? _value.callSuccessFound
            : callSuccessFound // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        freeCallCount: null == freeCallCount
            ? _value.freeCallCount
            : freeCallCount // ignore: cast_nullable_to_non_nullable
                  as int,
        statusCode: null == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<RazorpayOrderData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletResponseImpl implements _WalletResponse {
  const _$WalletResponseImpl({
    required this.status,
    this.alreadyDeducted = false,
    this.callSuccessFound = false,
    required this.message,
    this.freeCallCount = 0,
    required this.statusCode,
    final List<RazorpayOrderData> data = const [],
  }) : _data = data;

  factory _$WalletResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletResponseImplFromJson(json);

  @override
  final bool status;
  @override
  @JsonKey()
  final bool alreadyDeducted;
  @override
  @JsonKey()
  final bool callSuccessFound;
  @override
  final String message;
  @override
  @JsonKey()
  final int freeCallCount;
  @override
  final int statusCode;
  final List<RazorpayOrderData> _data;
  @override
  @JsonKey()
  List<RazorpayOrderData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'WalletResponse(status: $status, alreadyDeducted: $alreadyDeducted, callSuccessFound: $callSuccessFound, message: $message, freeCallCount: $freeCallCount, statusCode: $statusCode, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.alreadyDeducted, alreadyDeducted) ||
                other.alreadyDeducted == alreadyDeducted) &&
            (identical(other.callSuccessFound, callSuccessFound) ||
                other.callSuccessFound == callSuccessFound) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.freeCallCount, freeCallCount) ||
                other.freeCallCount == freeCallCount) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    alreadyDeducted,
    callSuccessFound,
    message,
    freeCallCount,
    statusCode,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of WalletResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletResponseImplCopyWith<_$WalletResponseImpl> get copyWith =>
      __$$WalletResponseImplCopyWithImpl<_$WalletResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletResponseImplToJson(this);
  }
}

abstract class _WalletResponse implements WalletResponse {
  const factory _WalletResponse({
    required final bool status,
    final bool alreadyDeducted,
    final bool callSuccessFound,
    required final String message,
    final int freeCallCount,
    required final int statusCode,
    final List<RazorpayOrderData> data,
  }) = _$WalletResponseImpl;

  factory _WalletResponse.fromJson(Map<String, dynamic> json) =
      _$WalletResponseImpl.fromJson;

  @override
  bool get status;
  @override
  bool get alreadyDeducted;
  @override
  bool get callSuccessFound;
  @override
  String get message;
  @override
  int get freeCallCount;
  @override
  int get statusCode;
  @override
  List<RazorpayOrderData> get data;

  /// Create a copy of WalletResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletResponseImplCopyWith<_$WalletResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RazorpayOrderData _$RazorpayOrderDataFromJson(Map<String, dynamic> json) {
  return _RazorpayOrderData.fromJson(json);
}

/// @nodoc
mixin _$RazorpayOrderData {
  String get balance => throw _privateConstructorUsedError;
  String get orderId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  /// Serializes this RazorpayOrderData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RazorpayOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RazorpayOrderDataCopyWith<RazorpayOrderData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RazorpayOrderDataCopyWith<$Res> {
  factory $RazorpayOrderDataCopyWith(
    RazorpayOrderData value,
    $Res Function(RazorpayOrderData) then,
  ) = _$RazorpayOrderDataCopyWithImpl<$Res, RazorpayOrderData>;
  @useResult
  $Res call({String balance, String orderId, String amount, String currency});
}

/// @nodoc
class _$RazorpayOrderDataCopyWithImpl<$Res, $Val extends RazorpayOrderData>
    implements $RazorpayOrderDataCopyWith<$Res> {
  _$RazorpayOrderDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RazorpayOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? balance = null,
    Object? orderId = null,
    Object? amount = null,
    Object? currency = null,
  }) {
    return _then(
      _value.copyWith(
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as String,
            orderId: null == orderId
                ? _value.orderId
                : orderId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RazorpayOrderDataImplCopyWith<$Res>
    implements $RazorpayOrderDataCopyWith<$Res> {
  factory _$$RazorpayOrderDataImplCopyWith(
    _$RazorpayOrderDataImpl value,
    $Res Function(_$RazorpayOrderDataImpl) then,
  ) = __$$RazorpayOrderDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String balance, String orderId, String amount, String currency});
}

/// @nodoc
class __$$RazorpayOrderDataImplCopyWithImpl<$Res>
    extends _$RazorpayOrderDataCopyWithImpl<$Res, _$RazorpayOrderDataImpl>
    implements _$$RazorpayOrderDataImplCopyWith<$Res> {
  __$$RazorpayOrderDataImplCopyWithImpl(
    _$RazorpayOrderDataImpl _value,
    $Res Function(_$RazorpayOrderDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RazorpayOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? balance = null,
    Object? orderId = null,
    Object? amount = null,
    Object? currency = null,
  }) {
    return _then(
      _$RazorpayOrderDataImpl(
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as String,
        orderId: null == orderId
            ? _value.orderId
            : orderId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RazorpayOrderDataImpl implements _RazorpayOrderData {
  const _$RazorpayOrderDataImpl({
    required this.balance,
    required this.orderId,
    required this.amount,
    required this.currency,
  });

  factory _$RazorpayOrderDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$RazorpayOrderDataImplFromJson(json);

  @override
  final String balance;
  @override
  final String orderId;
  @override
  final String amount;
  @override
  final String currency;

  @override
  String toString() {
    return 'RazorpayOrderData(balance: $balance, orderId: $orderId, amount: $amount, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RazorpayOrderDataImpl &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, balance, orderId, amount, currency);

  /// Create a copy of RazorpayOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RazorpayOrderDataImplCopyWith<_$RazorpayOrderDataImpl> get copyWith =>
      __$$RazorpayOrderDataImplCopyWithImpl<_$RazorpayOrderDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RazorpayOrderDataImplToJson(this);
  }
}

abstract class _RazorpayOrderData implements RazorpayOrderData {
  const factory _RazorpayOrderData({
    required final String balance,
    required final String orderId,
    required final String amount,
    required final String currency,
  }) = _$RazorpayOrderDataImpl;

  factory _RazorpayOrderData.fromJson(Map<String, dynamic> json) =
      _$RazorpayOrderDataImpl.fromJson;

  @override
  String get balance;
  @override
  String get orderId;
  @override
  String get amount;
  @override
  String get currency;

  /// Create a copy of RazorpayOrderData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RazorpayOrderDataImplCopyWith<_$RazorpayOrderDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WalletHistoryResponse _$WalletHistoryResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WalletHistoryResponse.fromJson(json);
}

/// @nodoc
mixin _$WalletHistoryResponse {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<WalletHistoryData> get data => throw _privateConstructorUsedError;

  /// Serializes this WalletHistoryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletHistoryResponseCopyWith<WalletHistoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletHistoryResponseCopyWith<$Res> {
  factory $WalletHistoryResponseCopyWith(
    WalletHistoryResponse value,
    $Res Function(WalletHistoryResponse) then,
  ) = _$WalletHistoryResponseCopyWithImpl<$Res, WalletHistoryResponse>;
  @useResult
  $Res call({bool status, String message, List<WalletHistoryData> data});
}

/// @nodoc
class _$WalletHistoryResponseCopyWithImpl<
  $Res,
  $Val extends WalletHistoryResponse
>
    implements $WalletHistoryResponseCopyWith<$Res> {
  _$WalletHistoryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<WalletHistoryData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WalletHistoryResponseImplCopyWith<$Res>
    implements $WalletHistoryResponseCopyWith<$Res> {
  factory _$$WalletHistoryResponseImplCopyWith(
    _$WalletHistoryResponseImpl value,
    $Res Function(_$WalletHistoryResponseImpl) then,
  ) = __$$WalletHistoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<WalletHistoryData> data});
}

/// @nodoc
class __$$WalletHistoryResponseImplCopyWithImpl<$Res>
    extends
        _$WalletHistoryResponseCopyWithImpl<$Res, _$WalletHistoryResponseImpl>
    implements _$$WalletHistoryResponseImplCopyWith<$Res> {
  __$$WalletHistoryResponseImplCopyWithImpl(
    _$WalletHistoryResponseImpl _value,
    $Res Function(_$WalletHistoryResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalletHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$WalletHistoryResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<WalletHistoryData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletHistoryResponseImpl implements _WalletHistoryResponse {
  const _$WalletHistoryResponseImpl({
    required this.status,
    required this.message,
    final List<WalletHistoryData> data = const [],
  }) : _data = data;

  factory _$WalletHistoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletHistoryResponseImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<WalletHistoryData> _data;
  @override
  @JsonKey()
  List<WalletHistoryData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'WalletHistoryResponse(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletHistoryResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    message,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of WalletHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletHistoryResponseImplCopyWith<_$WalletHistoryResponseImpl>
  get copyWith =>
      __$$WalletHistoryResponseImplCopyWithImpl<_$WalletHistoryResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletHistoryResponseImplToJson(this);
  }
}

abstract class _WalletHistoryResponse implements WalletHistoryResponse {
  const factory _WalletHistoryResponse({
    required final bool status,
    required final String message,
    final List<WalletHistoryData> data,
  }) = _$WalletHistoryResponseImpl;

  factory _WalletHistoryResponse.fromJson(Map<String, dynamic> json) =
      _$WalletHistoryResponseImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<WalletHistoryData> get data;

  /// Create a copy of WalletHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletHistoryResponseImplCopyWith<_$WalletHistoryResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WalletHistoryData _$WalletHistoryDataFromJson(Map<String, dynamic> json) {
  return _WalletHistoryData.fromJson(json);
}

/// @nodoc
mixin _$WalletHistoryData {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  String get paymentId => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this WalletHistoryData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletHistoryDataCopyWith<WalletHistoryData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletHistoryDataCopyWith<$Res> {
  factory $WalletHistoryDataCopyWith(
    WalletHistoryData value,
    $Res Function(WalletHistoryData) then,
  ) = _$WalletHistoryDataCopyWithImpl<$Res, WalletHistoryData>;
  @useResult
  $Res call({
    String id,
    String userId,
    String type,
    String name,
    String amount,
    String paymentId,
    String description,
    String createdAt,
  });
}

/// @nodoc
class _$WalletHistoryDataCopyWithImpl<$Res, $Val extends WalletHistoryData>
    implements $WalletHistoryDataCopyWith<$Res> {
  _$WalletHistoryDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? type = null,
    Object? name = null,
    Object? amount = null,
    Object? paymentId = null,
    Object? description = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentId: null == paymentId
                ? _value.paymentId
                : paymentId // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WalletHistoryDataImplCopyWith<$Res>
    implements $WalletHistoryDataCopyWith<$Res> {
  factory _$$WalletHistoryDataImplCopyWith(
    _$WalletHistoryDataImpl value,
    $Res Function(_$WalletHistoryDataImpl) then,
  ) = __$$WalletHistoryDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String type,
    String name,
    String amount,
    String paymentId,
    String description,
    String createdAt,
  });
}

/// @nodoc
class __$$WalletHistoryDataImplCopyWithImpl<$Res>
    extends _$WalletHistoryDataCopyWithImpl<$Res, _$WalletHistoryDataImpl>
    implements _$$WalletHistoryDataImplCopyWith<$Res> {
  __$$WalletHistoryDataImplCopyWithImpl(
    _$WalletHistoryDataImpl _value,
    $Res Function(_$WalletHistoryDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalletHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? type = null,
    Object? name = null,
    Object? amount = null,
    Object? paymentId = null,
    Object? description = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$WalletHistoryDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentId: null == paymentId
            ? _value.paymentId
            : paymentId // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletHistoryDataImpl implements _WalletHistoryData {
  const _$WalletHistoryDataImpl({
    required this.id,
    required this.userId,
    required this.type,
    required this.name,
    required this.amount,
    required this.paymentId,
    required this.description,
    required this.createdAt,
  });

  factory _$WalletHistoryDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletHistoryDataImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String type;
  @override
  final String name;
  @override
  final String amount;
  @override
  final String paymentId;
  @override
  final String description;
  @override
  final String createdAt;

  @override
  String toString() {
    return 'WalletHistoryData(id: $id, userId: $userId, type: $type, name: $name, amount: $amount, paymentId: $paymentId, description: $description, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletHistoryDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    type,
    name,
    amount,
    paymentId,
    description,
    createdAt,
  );

  /// Create a copy of WalletHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletHistoryDataImplCopyWith<_$WalletHistoryDataImpl> get copyWith =>
      __$$WalletHistoryDataImplCopyWithImpl<_$WalletHistoryDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletHistoryDataImplToJson(this);
  }
}

abstract class _WalletHistoryData implements WalletHistoryData {
  const factory _WalletHistoryData({
    required final String id,
    required final String userId,
    required final String type,
    required final String name,
    required final String amount,
    required final String paymentId,
    required final String description,
    required final String createdAt,
  }) = _$WalletHistoryDataImpl;

  factory _WalletHistoryData.fromJson(Map<String, dynamic> json) =
      _$WalletHistoryDataImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get type;
  @override
  String get name;
  @override
  String get amount;
  @override
  String get paymentId;
  @override
  String get description;
  @override
  String get createdAt;

  /// Create a copy of WalletHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletHistoryDataImplCopyWith<_$WalletHistoryDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FreeCallResponse _$FreeCallResponseFromJson(Map<String, dynamic> json) {
  return _FreeCallResponse.fromJson(json);
}

/// @nodoc
mixin _$FreeCallResponse {
  bool get status => throw _privateConstructorUsedError;
  bool get alreadyDeducted => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  int get statusCode => throw _privateConstructorUsedError;
  int get freeCallCount => throw _privateConstructorUsedError;

  /// Serializes this FreeCallResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FreeCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FreeCallResponseCopyWith<FreeCallResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FreeCallResponseCopyWith<$Res> {
  factory $FreeCallResponseCopyWith(
    FreeCallResponse value,
    $Res Function(FreeCallResponse) then,
  ) = _$FreeCallResponseCopyWithImpl<$Res, FreeCallResponse>;
  @useResult
  $Res call({
    bool status,
    bool alreadyDeducted,
    String message,
    int statusCode,
    int freeCallCount,
  });
}

/// @nodoc
class _$FreeCallResponseCopyWithImpl<$Res, $Val extends FreeCallResponse>
    implements $FreeCallResponseCopyWith<$Res> {
  _$FreeCallResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FreeCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? alreadyDeducted = null,
    Object? message = null,
    Object? statusCode = null,
    Object? freeCallCount = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool,
            alreadyDeducted: null == alreadyDeducted
                ? _value.alreadyDeducted
                : alreadyDeducted // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            statusCode: null == statusCode
                ? _value.statusCode
                : statusCode // ignore: cast_nullable_to_non_nullable
                      as int,
            freeCallCount: null == freeCallCount
                ? _value.freeCallCount
                : freeCallCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FreeCallResponseImplCopyWith<$Res>
    implements $FreeCallResponseCopyWith<$Res> {
  factory _$$FreeCallResponseImplCopyWith(
    _$FreeCallResponseImpl value,
    $Res Function(_$FreeCallResponseImpl) then,
  ) = __$$FreeCallResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool status,
    bool alreadyDeducted,
    String message,
    int statusCode,
    int freeCallCount,
  });
}

/// @nodoc
class __$$FreeCallResponseImplCopyWithImpl<$Res>
    extends _$FreeCallResponseCopyWithImpl<$Res, _$FreeCallResponseImpl>
    implements _$$FreeCallResponseImplCopyWith<$Res> {
  __$$FreeCallResponseImplCopyWithImpl(
    _$FreeCallResponseImpl _value,
    $Res Function(_$FreeCallResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FreeCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? alreadyDeducted = null,
    Object? message = null,
    Object? statusCode = null,
    Object? freeCallCount = null,
  }) {
    return _then(
      _$FreeCallResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        alreadyDeducted: null == alreadyDeducted
            ? _value.alreadyDeducted
            : alreadyDeducted // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        statusCode: null == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int,
        freeCallCount: null == freeCallCount
            ? _value.freeCallCount
            : freeCallCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FreeCallResponseImpl implements _FreeCallResponse {
  const _$FreeCallResponseImpl({
    required this.status,
    required this.alreadyDeducted,
    required this.message,
    required this.statusCode,
    required this.freeCallCount,
  });

  factory _$FreeCallResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$FreeCallResponseImplFromJson(json);

  @override
  final bool status;
  @override
  final bool alreadyDeducted;
  @override
  final String message;
  @override
  final int statusCode;
  @override
  final int freeCallCount;

  @override
  String toString() {
    return 'FreeCallResponse(status: $status, alreadyDeducted: $alreadyDeducted, message: $message, statusCode: $statusCode, freeCallCount: $freeCallCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FreeCallResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.alreadyDeducted, alreadyDeducted) ||
                other.alreadyDeducted == alreadyDeducted) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.freeCallCount, freeCallCount) ||
                other.freeCallCount == freeCallCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    alreadyDeducted,
    message,
    statusCode,
    freeCallCount,
  );

  /// Create a copy of FreeCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FreeCallResponseImplCopyWith<_$FreeCallResponseImpl> get copyWith =>
      __$$FreeCallResponseImplCopyWithImpl<_$FreeCallResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FreeCallResponseImplToJson(this);
  }
}

abstract class _FreeCallResponse implements FreeCallResponse {
  const factory _FreeCallResponse({
    required final bool status,
    required final bool alreadyDeducted,
    required final String message,
    required final int statusCode,
    required final int freeCallCount,
  }) = _$FreeCallResponseImpl;

  factory _FreeCallResponse.fromJson(Map<String, dynamic> json) =
      _$FreeCallResponseImpl.fromJson;

  @override
  bool get status;
  @override
  bool get alreadyDeducted;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  int get freeCallCount;

  /// Create a copy of FreeCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FreeCallResponseImplCopyWith<_$FreeCallResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InsertCallResponse _$InsertCallResponseFromJson(Map<String, dynamic> json) {
  return _InsertCallResponse.fromJson(json);
}

/// @nodoc
mixin _$InsertCallResponse {
  int get code => throw _privateConstructorUsedError;
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<InsertCallData> get data => throw _privateConstructorUsedError;

  /// Serializes this InsertCallResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InsertCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InsertCallResponseCopyWith<InsertCallResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InsertCallResponseCopyWith<$Res> {
  factory $InsertCallResponseCopyWith(
    InsertCallResponse value,
    $Res Function(InsertCallResponse) then,
  ) = _$InsertCallResponseCopyWithImpl<$Res, InsertCallResponse>;
  @useResult
  $Res call({int code, bool status, String message, List<InsertCallData> data});
}

/// @nodoc
class _$InsertCallResponseCopyWithImpl<$Res, $Val extends InsertCallResponse>
    implements $InsertCallResponseCopyWith<$Res> {
  _$InsertCallResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InsertCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<InsertCallData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InsertCallResponseImplCopyWith<$Res>
    implements $InsertCallResponseCopyWith<$Res> {
  factory _$$InsertCallResponseImplCopyWith(
    _$InsertCallResponseImpl value,
    $Res Function(_$InsertCallResponseImpl) then,
  ) = __$$InsertCallResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, bool status, String message, List<InsertCallData> data});
}

/// @nodoc
class __$$InsertCallResponseImplCopyWithImpl<$Res>
    extends _$InsertCallResponseCopyWithImpl<$Res, _$InsertCallResponseImpl>
    implements _$$InsertCallResponseImplCopyWith<$Res> {
  __$$InsertCallResponseImplCopyWithImpl(
    _$InsertCallResponseImpl _value,
    $Res Function(_$InsertCallResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InsertCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$InsertCallResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<InsertCallData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InsertCallResponseImpl implements _InsertCallResponse {
  const _$InsertCallResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    final List<InsertCallData> data = const [],
  }) : _data = data;

  factory _$InsertCallResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InsertCallResponseImplFromJson(json);

  @override
  final int code;
  @override
  final bool status;
  @override
  final String message;
  final List<InsertCallData> _data;
  @override
  @JsonKey()
  List<InsertCallData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'InsertCallResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InsertCallResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of InsertCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InsertCallResponseImplCopyWith<_$InsertCallResponseImpl> get copyWith =>
      __$$InsertCallResponseImplCopyWithImpl<_$InsertCallResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InsertCallResponseImplToJson(this);
  }
}

abstract class _InsertCallResponse implements InsertCallResponse {
  const factory _InsertCallResponse({
    required final int code,
    required final bool status,
    required final String message,
    final List<InsertCallData> data,
  }) = _$InsertCallResponseImpl;

  factory _InsertCallResponse.fromJson(Map<String, dynamic> json) =
      _$InsertCallResponseImpl.fromJson;

  @override
  int get code;
  @override
  bool get status;
  @override
  String get message;
  @override
  List<InsertCallData> get data;

  /// Create a copy of InsertCallResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InsertCallResponseImplCopyWith<_$InsertCallResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InsertCallData _$InsertCallDataFromJson(Map<String, dynamic> json) {
  return _InsertCallData.fromJson(json);
}

/// @nodoc
mixin _$InsertCallData {
  String get employeeId => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this InsertCallData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InsertCallData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InsertCallDataCopyWith<InsertCallData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InsertCallDataCopyWith<$Res> {
  factory $InsertCallDataCopyWith(
    InsertCallData value,
    $Res Function(InsertCallData) then,
  ) = _$InsertCallDataCopyWithImpl<$Res, InsertCallData>;
  @useResult
  $Res call({String employeeId, String message});
}

/// @nodoc
class _$InsertCallDataCopyWithImpl<$Res, $Val extends InsertCallData>
    implements $InsertCallDataCopyWith<$Res> {
  _$InsertCallDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InsertCallData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? employeeId = null, Object? message = null}) {
    return _then(
      _value.copyWith(
            employeeId: null == employeeId
                ? _value.employeeId
                : employeeId // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InsertCallDataImplCopyWith<$Res>
    implements $InsertCallDataCopyWith<$Res> {
  factory _$$InsertCallDataImplCopyWith(
    _$InsertCallDataImpl value,
    $Res Function(_$InsertCallDataImpl) then,
  ) = __$$InsertCallDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String employeeId, String message});
}

/// @nodoc
class __$$InsertCallDataImplCopyWithImpl<$Res>
    extends _$InsertCallDataCopyWithImpl<$Res, _$InsertCallDataImpl>
    implements _$$InsertCallDataImplCopyWith<$Res> {
  __$$InsertCallDataImplCopyWithImpl(
    _$InsertCallDataImpl _value,
    $Res Function(_$InsertCallDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InsertCallData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? employeeId = null, Object? message = null}) {
    return _then(
      _$InsertCallDataImpl(
        employeeId: null == employeeId
            ? _value.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InsertCallDataImpl implements _InsertCallData {
  const _$InsertCallDataImpl({required this.employeeId, required this.message});

  factory _$InsertCallDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$InsertCallDataImplFromJson(json);

  @override
  final String employeeId;
  @override
  final String message;

  @override
  String toString() {
    return 'InsertCallData(employeeId: $employeeId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InsertCallDataImpl &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, employeeId, message);

  /// Create a copy of InsertCallData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InsertCallDataImplCopyWith<_$InsertCallDataImpl> get copyWith =>
      __$$InsertCallDataImplCopyWithImpl<_$InsertCallDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InsertCallDataImplToJson(this);
  }
}

abstract class _InsertCallData implements InsertCallData {
  const factory _InsertCallData({
    required final String employeeId,
    required final String message,
  }) = _$InsertCallDataImpl;

  factory _InsertCallData.fromJson(Map<String, dynamic> json) =
      _$InsertCallDataImpl.fromJson;

  @override
  String get employeeId;
  @override
  String get message;

  /// Create a copy of InsertCallData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InsertCallDataImplCopyWith<_$InsertCallDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LanguageStatusResponse _$LanguageStatusResponseFromJson(
  Map<String, dynamic> json,
) {
  return _LanguageStatusResponse.fromJson(json);
}

/// @nodoc
mixin _$LanguageStatusResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<LanguageData> get data => throw _privateConstructorUsedError;

  /// Serializes this LanguageStatusResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LanguageStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LanguageStatusResponseCopyWith<LanguageStatusResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LanguageStatusResponseCopyWith<$Res> {
  factory $LanguageStatusResponseCopyWith(
    LanguageStatusResponse value,
    $Res Function(LanguageStatusResponse) then,
  ) = _$LanguageStatusResponseCopyWithImpl<$Res, LanguageStatusResponse>;
  @useResult
  $Res call({int code, String status, String message, List<LanguageData> data});
}

/// @nodoc
class _$LanguageStatusResponseCopyWithImpl<
  $Res,
  $Val extends LanguageStatusResponse
>
    implements $LanguageStatusResponseCopyWith<$Res> {
  _$LanguageStatusResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LanguageStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<LanguageData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LanguageStatusResponseImplCopyWith<$Res>
    implements $LanguageStatusResponseCopyWith<$Res> {
  factory _$$LanguageStatusResponseImplCopyWith(
    _$LanguageStatusResponseImpl value,
    $Res Function(_$LanguageStatusResponseImpl) then,
  ) = __$$LanguageStatusResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, String message, List<LanguageData> data});
}

/// @nodoc
class __$$LanguageStatusResponseImplCopyWithImpl<$Res>
    extends
        _$LanguageStatusResponseCopyWithImpl<$Res, _$LanguageStatusResponseImpl>
    implements _$$LanguageStatusResponseImplCopyWith<$Res> {
  __$$LanguageStatusResponseImplCopyWithImpl(
    _$LanguageStatusResponseImpl _value,
    $Res Function(_$LanguageStatusResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LanguageStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$LanguageStatusResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<LanguageData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LanguageStatusResponseImpl implements _LanguageStatusResponse {
  const _$LanguageStatusResponseImpl({
    required this.code,
    required this.status,
    required this.message,
    final List<LanguageData> data = const [],
  }) : _data = data;

  factory _$LanguageStatusResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LanguageStatusResponseImplFromJson(json);

  @override
  final int code;
  @override
  final String status;
  @override
  final String message;
  final List<LanguageData> _data;
  @override
  @JsonKey()
  List<LanguageData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'LanguageStatusResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LanguageStatusResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of LanguageStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LanguageStatusResponseImplCopyWith<_$LanguageStatusResponseImpl>
  get copyWith =>
      __$$LanguageStatusResponseImplCopyWithImpl<_$LanguageStatusResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LanguageStatusResponseImplToJson(this);
  }
}

abstract class _LanguageStatusResponse implements LanguageStatusResponse {
  const factory _LanguageStatusResponse({
    required final int code,
    required final String status,
    required final String message,
    final List<LanguageData> data,
  }) = _$LanguageStatusResponseImpl;

  factory _LanguageStatusResponse.fromJson(Map<String, dynamic> json) =
      _$LanguageStatusResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  String get message;
  @override
  List<LanguageData> get data;

  /// Create a copy of LanguageStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LanguageStatusResponseImplCopyWith<_$LanguageStatusResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

LanguageData _$LanguageDataFromJson(Map<String, dynamic> json) {
  return _LanguageData.fromJson(json);
}

/// @nodoc
mixin _$LanguageData {
  int get id => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;

  /// Serializes this LanguageData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LanguageData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LanguageDataCopyWith<LanguageData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LanguageDataCopyWith<$Res> {
  factory $LanguageDataCopyWith(
    LanguageData value,
    $Res Function(LanguageData) then,
  ) = _$LanguageDataCopyWithImpl<$Res, LanguageData>;
  @useResult
  $Res call({int id, String status, String type, String name, String language});
}

/// @nodoc
class _$LanguageDataCopyWithImpl<$Res, $Val extends LanguageData>
    implements $LanguageDataCopyWith<$Res> {
  _$LanguageDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LanguageData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? type = null,
    Object? name = null,
    Object? language = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LanguageDataImplCopyWith<$Res>
    implements $LanguageDataCopyWith<$Res> {
  factory _$$LanguageDataImplCopyWith(
    _$LanguageDataImpl value,
    $Res Function(_$LanguageDataImpl) then,
  ) = __$$LanguageDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String status, String type, String name, String language});
}

/// @nodoc
class __$$LanguageDataImplCopyWithImpl<$Res>
    extends _$LanguageDataCopyWithImpl<$Res, _$LanguageDataImpl>
    implements _$$LanguageDataImplCopyWith<$Res> {
  __$$LanguageDataImplCopyWithImpl(
    _$LanguageDataImpl _value,
    $Res Function(_$LanguageDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LanguageData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? type = null,
    Object? name = null,
    Object? language = null,
  }) {
    return _then(
      _$LanguageDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LanguageDataImpl implements _LanguageData {
  const _$LanguageDataImpl({
    required this.id,
    required this.status,
    required this.type,
    required this.name,
    required this.language,
  });

  factory _$LanguageDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LanguageDataImplFromJson(json);

  @override
  final int id;
  @override
  final String status;
  @override
  final String type;
  @override
  final String name;
  @override
  final String language;

  @override
  String toString() {
    return 'LanguageData(id: $id, status: $status, type: $type, name: $name, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LanguageDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, status, type, name, language);

  /// Create a copy of LanguageData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LanguageDataImplCopyWith<_$LanguageDataImpl> get copyWith =>
      __$$LanguageDataImplCopyWithImpl<_$LanguageDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LanguageDataImplToJson(this);
  }
}

abstract class _LanguageData implements LanguageData {
  const factory _LanguageData({
    required final int id,
    required final String status,
    required final String type,
    required final String name,
    required final String language,
  }) = _$LanguageDataImpl;

  factory _LanguageData.fromJson(Map<String, dynamic> json) =
      _$LanguageDataImpl.fromJson;

  @override
  int get id;
  @override
  String get status;
  @override
  String get type;
  @override
  String get name;
  @override
  String get language;

  /// Create a copy of LanguageData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LanguageDataImplCopyWith<_$LanguageDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

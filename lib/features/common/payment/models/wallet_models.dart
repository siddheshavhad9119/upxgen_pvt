import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_models.freezed.dart';
part 'wallet_models.g.dart';

// ---------------------------------------------------------------------------
// WalletResponse
// ---------------------------------------------------------------------------

@freezed
class WalletResponse with _$WalletResponse {
  const factory WalletResponse({
    required bool status,
    @Default(false) bool alreadyDeducted,
    @Default(false) bool callSuccessFound,
    required String message,
    @Default(0) int freeCallCount,
    required int statusCode,
    @Default([]) List<RazorpayOrderData> data,
  }) = _WalletResponse;

  factory WalletResponse.fromJson(Map<String, dynamic> json) =>
      _$WalletResponseFromJson(json);
}

@freezed
class RazorpayOrderData with _$RazorpayOrderData {
  const factory RazorpayOrderData({
    required String balance,
    required String orderId,
    required String amount,
    required String currency,
  }) = _RazorpayOrderData;

  factory RazorpayOrderData.fromJson(Map<String, dynamic> json) =>
      _$RazorpayOrderDataFromJson(json);
}

// ---------------------------------------------------------------------------
// WalletHistoryResponse
// ---------------------------------------------------------------------------

@freezed
class WalletHistoryResponse with _$WalletHistoryResponse {
  const factory WalletHistoryResponse({
    required bool status,
    required String message,
    @Default([]) List<WalletHistoryData> data,
  }) = _WalletHistoryResponse;

  factory WalletHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$WalletHistoryResponseFromJson(json);
}

@freezed
class WalletHistoryData with _$WalletHistoryData {
  const factory WalletHistoryData({
    required String id,
    required String userId,
    required String type,
    required String name,
    required String amount,
    required String paymentId,
    required String description,
    required String createdAt,
  }) = _WalletHistoryData;

  factory WalletHistoryData.fromJson(Map<String, dynamic> json) =>
      _$WalletHistoryDataFromJson(json);
}

// ---------------------------------------------------------------------------
// FreeCallResponse
// ---------------------------------------------------------------------------

@freezed
class FreeCallResponse with _$FreeCallResponse {
  const factory FreeCallResponse({
    required bool status,
    required bool alreadyDeducted,
    required String message,
    required int statusCode,
    required int freeCallCount,
  }) = _FreeCallResponse;

  factory FreeCallResponse.fromJson(Map<String, dynamic> json) =>
      _$FreeCallResponseFromJson(json);
}

// ---------------------------------------------------------------------------
// InsertCallResponse
// ---------------------------------------------------------------------------

@freezed
class InsertCallResponse with _$InsertCallResponse {
  const factory InsertCallResponse({
    required int code,
    required bool status,
    required String message,
    @Default([]) List<InsertCallData> data,
  }) = _InsertCallResponse;

  factory InsertCallResponse.fromJson(Map<String, dynamic> json) =>
      _$InsertCallResponseFromJson(json);
}

@freezed
class InsertCallData with _$InsertCallData {
  const factory InsertCallData({
    required String employeeId,
    required String message,
  }) = _InsertCallData;

  factory InsertCallData.fromJson(Map<String, dynamic> json) =>
      _$InsertCallDataFromJson(json);
}

// ---------------------------------------------------------------------------
// LanguageStatusResponse  (reused from splash – placed here for payment feature)
// ---------------------------------------------------------------------------

@freezed
class LanguageStatusResponse with _$LanguageStatusResponse {
  const factory LanguageStatusResponse({
    required int code,
    required String status,
    required String message,
    @Default([]) List<LanguageData> data,
  }) = _LanguageStatusResponse;

  factory LanguageStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$LanguageStatusResponseFromJson(json);
}

@freezed
class LanguageData with _$LanguageData {
  const factory LanguageData({
    required int id,
    required String status,
    required String type,
    required String name,
    required String language,
  }) = _LanguageData;

  factory LanguageData.fromJson(Map<String, dynamic> json) =>
      _$LanguageDataFromJson(json);
}
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../models/wallet_models.dart';

part 'payment_remote_datasource.g.dart';

/// Remote data-source for all PaymentController + call-related AppController
/// endpoints.  Mirrors the Kotlin Retrofit interface 1-to-1.
class PaymentRemoteDatasource {
  final Dio _dio;

  const PaymentRemoteDatasource(this._dio);

  // -------------------------------------------------------------------------
  // Wallet status
  // -------------------------------------------------------------------------

  /// GET PaymentController/wallet_status
  Future<LanguageStatusResponse> getWalletStatus() async {
    final response = await _dio.get<Map<String, dynamic>>(
      'PaymentController/wallet_status',
    );
    return LanguageStatusResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Create Razorpay order
  // -------------------------------------------------------------------------

  /// POST PaymentController/new_create_razorpay_order
  ///
  /// [key] and [iv] are the Base64-encoded AES key/IV produced by [AESUtil].
  Future<WalletResponse> createOrder({
    required String key,
    required String iv,
    required String userId,
    required String amount,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'PaymentController/new_create_razorpay_order',
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'user_id': userId,
        'amount': amount,
      }),
    );
    return WalletResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Payment success
  // -------------------------------------------------------------------------

  /// POST PaymentController/razorpay_payment_success
  Future<WalletResponse> paymentSuccess({
    required String userId,
    required String razorpayPaymentId,
    required String razorpayOrderId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'PaymentController/razorpay_payment_success',
      data: FormData.fromMap({
        'user_id': userId,
        'razorpay_payment_id': razorpayPaymentId,
        'razorpay_order_id': razorpayOrderId,
      }),
    );
    return WalletResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Call employee  (free call)
  // -------------------------------------------------------------------------

  /// POST PaymentController/new_free_call_employee
  ///
  /// [key] and [iv] are the Base64-encoded AES key/IV.
  Future<WalletResponse> callEmployee({
    required String key,
    required String iv,
    required String employerId,
    required String employeeId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'PaymentController/new_free_call_employee',
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'employer_id': employerId,
        'employee_id': employeeId,
      }),
    );
    return WalletResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // View wallet balance
  // -------------------------------------------------------------------------

  /// GET PaymentController/view_wallet_balance?user_id=...
  Future<WalletResponse> getViewBalance({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'PaymentController/view_wallet_balance',
      queryParameters: {'user_id': userId},
    );
    return WalletResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Check free call availability
  // -------------------------------------------------------------------------

  /// GET PaymentController/check_free_call
  Future<FreeCallResponse> checkFreeCall({
    required String employerId,
    required String employeeId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'PaymentController/check_free_call',
      queryParameters: {
        'employer_id': employerId,
        'employee_id': employeeId,
      },
    );
    return FreeCallResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Wallet transaction history
  // -------------------------------------------------------------------------

  /// GET PaymentController/view_wallet_history?user_id=...
  Future<WalletHistoryResponse> getWalletHistory({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'PaymentController/view_wallet_history',
      queryParameters: {'user_id': userId},
    );
    return WalletHistoryResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Call deduction status  (GET with encrypted params)
  // -------------------------------------------------------------------------

  /// GET PaymentController/new_check_call_deduction
  ///
  /// [key], [iv] – Base64-encoded AES key/IV.
  /// [action]    – e.g. "check" or "deduct".
  Future<WalletResponse> getCallDeductionStatus({
    required String key,
    required String iv,
    required String employerId,
    required String employeeId,
    required String action,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'PaymentController/new_check_call_deduction',
      queryParameters: {
        'key': key,
        'iv': iv,
        'employer_id': employerId,
        'employee_id': employeeId,
        'action': action,
      },
    );
    return WalletResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Insert got-call record
  // -------------------------------------------------------------------------

  /// POST AppController/insert_got_call
  ///
  /// [token] – Bearer token from [StorageService].
  Future<InsertCallResponse> insertGotCall({
    required String token,
    required String employerId,
    required String employeeId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'AppController/insert_got_call',
      data: FormData.fromMap({
        'employer_id': employerId,
        'employee_id': employeeId,
      }),
      options: Options(headers: {'Authorization': token}),
    );
    return InsertCallResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Got-call status update
  // -------------------------------------------------------------------------

  /// POST AppController/got_call_status_data
  ///
  /// [action] – e.g. "accept" | "reject".
  Future<InsertCallResponse> gotCallStatus({
    required String token,
    required String userId,
    required String otherUserId,
    required String action,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'AppController/got_call_status_data',
      data: FormData.fromMap({
        'user_id': userId,
        'other_user_id': otherUserId,
        'action': action,
      }),
      options: Options(headers: {'Authorization': token}),
    );
    return InsertCallResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Get got-call data
  // -------------------------------------------------------------------------

  /// GET AppController/get_got_call_data?user_id=...
  Future<InsertCallResponse> getGotCallData({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'AppController/get_got_call_data',
      queryParameters: {'user_id': userId},
    );
    return InsertCallResponse.fromJson(response.data!);
  }
}

// ---------------------------------------------------------------------------
// Riverpod provider
// ---------------------------------------------------------------------------

@riverpod
PaymentRemoteDatasource paymentRemoteDatasource(
    PaymentRemoteDatasourceRef ref,
    ) {
  final dio = ref.watch(dioClientProvider);
  return PaymentRemoteDatasource(dio);
}
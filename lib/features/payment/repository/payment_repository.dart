import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/aes_util.dart';
import 'package:upxgen/features/payment/data/payment_remote_datasource.dart';
import '../models/wallet_models.dart';

part 'payment_repository.g.dart';

/// Repository that wraps [PaymentRemoteDatasource].
///
/// Responsibilities:
///  - AES-encrypt sensitive fields before forwarding to the datasource.
///  - Translate [DioException] into domain-level [Exception]s.
///  - Expose a clean API to the controller layer.
class PaymentRepository {
  final PaymentRemoteDatasource _remote;

  /// AES credentials – injected so they can be swapped in tests.
  final String _aesKey;
  final String _aesIv;

  const PaymentRepository({
    required PaymentRemoteDatasource remote,
    required String aesKey,
    required String aesIv,
  })  : _remote = remote,
        _aesKey = aesKey,
        _aesIv = aesIv;

  // -------------------------------------------------------------------------
  // Helpers
  // -------------------------------------------------------------------------

  String _encrypt(String value) =>
      AESUtil.encrypt(data: value, base64Key: _aesKey, base64Iv: _aesIv);

  T _guard<T>(T Function() fn) {
    try {
      return fn();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    }
  }

  Future<T> _guardAsync<T>(Future<T> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    }
  }

  // -------------------------------------------------------------------------
  // Public API
  // -------------------------------------------------------------------------

  Future<LanguageStatusResponse> getWalletStatus() =>
      _guardAsync(_remote.getWalletStatus);

  /// Encrypts [userId] and [amount] before sending to the server.
  Future<WalletResponse> createOrder({
    required String userId,
    required String amount,
  }) =>
      _guardAsync(
            () => _remote.createOrder(
          key: _aesKey,
          iv: _aesIv,
          userId: _encrypt(userId),
          amount: _encrypt(amount),
        ),
      );

  Future<WalletResponse> paymentSuccess({
    required String userId,
    required String razorpayPaymentId,
    required String razorpayOrderId,
  }) =>
      _guardAsync(
            () => _remote.paymentSuccess(
          userId: userId,
          razorpayPaymentId: razorpayPaymentId,
          razorpayOrderId: razorpayOrderId,
        ),
      );

  /// Encrypts [employerId] and [employeeId] before calling the free-call API.
  Future<WalletResponse> callEmployee({
    required String employerId,
    required String employeeId,
  }) =>
      _guardAsync(
            () => _remote.callEmployee(
          key: _aesKey,
          iv: _aesIv,
          employerId: _encrypt(employerId),
          employeeId: _encrypt(employeeId),
        ),
      );

  Future<WalletResponse> getViewBalance({required String userId}) =>
      _guardAsync(() => _remote.getViewBalance(userId: userId));

  Future<FreeCallResponse> checkFreeCall({
    required String employerId,
    required String employeeId,
  }) =>
      _guardAsync(
            () => _remote.checkFreeCall(
          employerId: employerId,
          employeeId: employeeId,
        ),
      );

  Future<WalletHistoryResponse> getWalletHistory({required String userId}) =>
      _guardAsync(() => _remote.getWalletHistory(userId: userId));

  /// [action] – "check" or "deduct".
  Future<WalletResponse> getCallDeductionStatus({
    required String employerId,
    required String employeeId,
    required String action,
  }) =>
      _guardAsync(
            () => _remote.getCallDeductionStatus(
          key: _aesKey,
          iv: _aesIv,
          employerId: _encrypt(employerId),
          employeeId: _encrypt(employeeId),
          action: action,
        ),
      );

  Future<InsertCallResponse> insertGotCall({
    required String token,
    required String employerId,
    required String employeeId,
  }) =>
      _guardAsync(
            () => _remote.insertGotCall(
          token: token,
          employerId: employerId,
          employeeId: employeeId,
        ),
      );

  Future<InsertCallResponse> gotCallStatus({
    required String token,
    required String userId,
    required String otherUserId,
    required String action,
  }) =>
      _guardAsync(
            () => _remote.gotCallStatus(
          token: token,
          userId: userId,
          otherUserId: otherUserId,
          action: action,
        ),
      );

  Future<InsertCallResponse> getGotCallData({required String userId}) =>
      _guardAsync(() => _remote.getGotCallData(userId: userId));
}

// ---------------------------------------------------------------------------
// Riverpod provider
//
// AES key & IV are injected from a secure source (e.g. StorageService or
// a compile-time constant from --dart-define). Replace the placeholders.
// ---------------------------------------------------------------------------

@riverpod
PaymentRepository paymentRepository(PaymentRepositoryRef ref) {
  const aesKey = String.fromEnvironment('AES_KEY'); // --dart-define=AES_KEY=…
  const aesIv  = String.fromEnvironment('AES_IV');  // --dart-define=AES_IV=…

  return PaymentRepository(
    remote: ref.watch(paymentRemoteDatasourceProvider),
    aesKey: aesKey,
    aesIv: aesIv,
  );
}
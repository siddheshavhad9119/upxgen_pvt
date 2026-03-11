import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/common/payment/models/wallet_models.dart';
import 'package:upxgen/features/common/payment/repository/payment_repository.dart';
import 'package:upxgen/features/payment/repository/payment_repository.dart';
import 'package:upxgen/features/payment/models/wallet_models.dart';

part 'payment_controller.g.dart';

// ---------------------------------------------------------------------------
// Wallet balance controller
// ---------------------------------------------------------------------------

@riverpod
class WalletBalanceController extends _$WalletBalanceController {
  @override
  FutureOr<WalletResponse?> build() => null; // lazy – call load() explicitly

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(paymentRepositoryProvider).getViewBalance(userId: userId),
    );
  }
}

// ---------------------------------------------------------------------------
// Wallet history controller
// ---------------------------------------------------------------------------

@riverpod
class WalletHistoryController extends _$WalletHistoryController {
  @override
  FutureOr<WalletHistoryResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () =>
          ref.read(paymentRepositoryProvider).getWalletHistory(userId: userId),
    );
  }
}

// ---------------------------------------------------------------------------
// Create Razorpay order controller
// ---------------------------------------------------------------------------

@riverpod
class CreateOrderController extends _$CreateOrderController {
  @override
  FutureOr<WalletResponse?> build() => null;

  Future<void> createOrder({
    required String userId,
    required String amount,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(paymentRepositoryProvider)
          .createOrder(userId: userId, amount: amount),
    );
  }
}

// ---------------------------------------------------------------------------
// Payment success controller
// ---------------------------------------------------------------------------

@riverpod
class PaymentSuccessController extends _$PaymentSuccessController {
  @override
  FutureOr<WalletResponse?> build() => null;

  Future<void> confirmPayment({
    required String userId,
    required String razorpayPaymentId,
    required String razorpayOrderId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(paymentRepositoryProvider)
          .paymentSuccess(
            userId: userId,
            razorpayPaymentId: razorpayPaymentId,
            razorpayOrderId: razorpayOrderId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Free call / call employee controller
// ---------------------------------------------------------------------------

@riverpod
class CallEmployeeController extends _$CallEmployeeController {
  @override
  FutureOr<WalletResponse?> build() => null;

  Future<void> callEmployee({
    required String employerId,
    required String employeeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(paymentRepositoryProvider)
          .callEmployee(employerId: employerId, employeeId: employeeId),
    );
  }
}

// ---------------------------------------------------------------------------
// Check free call availability controller
// ---------------------------------------------------------------------------

@riverpod
class CheckFreeCallController extends _$CheckFreeCallController {
  @override
  FutureOr<FreeCallResponse?> build() => null;

  Future<void> check({
    required String employerId,
    required String employeeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(paymentRepositoryProvider)
          .checkFreeCall(employerId: employerId, employeeId: employeeId),
    );
  }
}

// ---------------------------------------------------------------------------
// Call deduction status controller
// ---------------------------------------------------------------------------

@riverpod
class CallDeductionController extends _$CallDeductionController {
  @override
  FutureOr<WalletResponse?> build() => null;

  Future<void> checkDeduction({
    required String employerId,
    required String employeeId,
    required String action,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(paymentRepositoryProvider)
          .getCallDeductionStatus(
            employerId: employerId,
            employeeId: employeeId,
            action: action,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Insert got-call / got-call status / get got-call data controllers
// ---------------------------------------------------------------------------

@riverpod
class InsertGotCallController extends _$InsertGotCallController {
  @override
  FutureOr<InsertCallResponse?> build() => null;

  Future<void> insert({
    required String token,
    required String employerId,
    required String employeeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(paymentRepositoryProvider)
          .insertGotCall(
            token: token,
            employerId: employerId,
            employeeId: employeeId,
          ),
    );
  }
}

@riverpod
class GotCallStatusController extends _$GotCallStatusController {
  @override
  FutureOr<InsertCallResponse?> build() => null;

  Future<void> updateStatus({
    required String token,
    required String userId,
    required String otherUserId,
    required String action,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(paymentRepositoryProvider)
          .gotCallStatus(
            token: token,
            userId: userId,
            otherUserId: otherUserId,
            action: action,
          ),
    );
  }
}

@riverpod
class GotCallDataController extends _$GotCallDataController {
  @override
  FutureOr<InsertCallResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(paymentRepositoryProvider).getGotCallData(userId: userId),
    );
  }
}

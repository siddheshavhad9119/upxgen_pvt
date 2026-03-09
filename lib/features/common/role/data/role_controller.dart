import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:upxgen/features/common/role/data/role_repository.dart';
import 'package:upxgen/features/common/role/data/role_selection_response.dart';

part 'role_controller.g.dart';

/// State controller for role-check and role-selection dialog submit.
///
/// Flow:
///   1. After OTP verify → call [checkRole] → if isRoleSelected == 0,
///      show role-selection dialog.
///   2. On dialog submit → call [submitRole] with selected roleId.
///
/// ```dart
/// // Step 1 — after OTP success:
/// await ref.read(roleControllerProvider.notifier).checkRole(userId: userId);
///
/// // Step 2 — on dialog submit button:
/// await ref.read(roleControllerProvider.notifier).submitRole(
///   userId: userId,
///   roleId: selectedRoleId,
/// );
///
/// ref.watch(roleControllerProvider).when(
///   data: (response) {
///     if (response == null) return;
///     if (response.isRoleSelected == 0) {
///       // show role-selection dialog
///     } else {
///       // navigate to home
///     }
///   },
///   loading: () { /* show loader */ },
///   error: (e, _) { /* show error */ },
/// );
/// ```
@riverpod
class RoleController extends _$RoleController {
  @override
  AsyncValue<RoleSelectionResponse?> build() => const AsyncValue.data(null);

  /// Checks whether [userId] has a role assigned on the backend.
  Future<void> checkRole({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(roleRepositoryProvider).checkRoleSelection(
        userId: userId,
      ),
    );
  }

  /// Submits the role selected in the role-selection dialog.
  ///
  /// [userId] – Currently logged-in user's ID.
  /// [roleId] – Role ID chosen by the user (Int, matches Kotlin).
  Future<void> submitRole({
    required String userId,
    required int roleId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(roleRepositoryProvider).updateRole(
        userId: userId,
        roleId: roleId,
      ),
    );
  }
}
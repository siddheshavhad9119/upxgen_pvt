// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$roleControllerHash() => r'ba7201fa9d6db6d7103284fbb779f81e3fdf31f1';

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
///
/// Copied from [RoleController].
@ProviderFor(RoleController)
final roleControllerProvider =
    AutoDisposeNotifierProvider<
      RoleController,
      AsyncValue<RoleSelectionResponse?>
    >.internal(
      RoleController.new,
      name: r'roleControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$roleControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$RoleController =
    AutoDisposeNotifier<AsyncValue<RoleSelectionResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

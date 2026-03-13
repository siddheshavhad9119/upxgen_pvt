// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$loginControllerHash() => r'7597b3ba4dd9bd180a86d04ab58ed4d8fae12776';

/// State controller for the Login screen.
///
/// Full "Get OTP" flow (mirrors Kotlin exactly):
///   1. GET  AppController/generate_key       → server returns Base64 key + iv
///   2. AES-encrypt mobile_no and user_name   → using AESUtil with that key + iv
///   3. POST AuthController/new_direct_login  → sends raw key, raw iv,
///                                              encrypted mobile_no, encrypted user_name
///
/// Additional flow — Send Location:
///   POST LocationController/send_location_data → sends Authorization header,
///                                                 user_id, longitude, latitude
///
/// Copied from [LoginController].
@ProviderFor(LoginController)
final loginControllerProvider =
    AutoDisposeNotifierProvider<
      LoginController,
      AsyncValue<OtpResponse?>
    >.internal(
      LoginController.new,
      name: r'loginControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$loginControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$LoginController = AutoDisposeNotifier<AsyncValue<OtpResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$privacyControllerHash() => r'491a99f4a4a9067d3babf9b88e7c6425059c37e7';

/// Fetches Privacy Policy, Terms & Conditions, and How It Works URLs.
///
/// Usage:
/// ```dart
/// ref.read(privacyControllerProvider.notifier).fetch();
///
/// ref.watch(privacyControllerProvider).when(
///   data: (res) {
///     if (res == null) return;
///     // res.privacyPolicyUrl
///     // res.termsAndConditionsUrl
///     // res.howItWorksUrl
///   },
///   loading: () {},
///   error: (e, _) {},
/// );
/// ```
///
/// Copied from [PrivacyController].
@ProviderFor(PrivacyController)
final privacyControllerProvider =
    AutoDisposeNotifierProvider<
      PrivacyController,
      AsyncValue<OtpResponse?>
    >.internal(
      PrivacyController.new,
      name: r'privacyControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$privacyControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$PrivacyController = AutoDisposeNotifier<AsyncValue<OtpResponse?>>;
String _$logoutControllerHash() => r'64d3ab8677fffd6f25e04f93dde7e4e4404b4871';

/// Logs out the current user.
///
/// Usage:
/// ```dart
/// await ref.read(logoutControllerProvider.notifier).logOut(
///   token: loginData.token,
///   userId: loginData.id,
///   deviceToken: fcmToken,
/// );
///
/// ref.watch(logoutControllerProvider).when(
///   data: (res) {
///     if (res == null) return;
///     if (res.status == '1') {
///       // clear local storage and navigate to login
///     }
///   },
///   loading: () {},
///   error: (e, _) {},
/// );
/// ```
///
/// Copied from [LogoutController].
@ProviderFor(LogoutController)
final logoutControllerProvider =
    AutoDisposeNotifierProvider<
      LogoutController,
      AsyncValue<OtpResponse?>
    >.internal(
      LogoutController.new,
      name: r'logoutControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$logoutControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$LogoutController = AutoDisposeNotifier<AsyncValue<OtpResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

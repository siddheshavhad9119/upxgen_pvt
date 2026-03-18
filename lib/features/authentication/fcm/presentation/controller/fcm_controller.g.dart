// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fcm_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fcmControllerHash() => r'2ec39c422847f627d6a64bb42ae78dd6538ec4a8';

/// State controller for the FCM Token API.
///
/// Covers:
///   - [saveToken] → POST AuthController/update_token
///
/// Copied from [FcmController].
@ProviderFor(FcmController)
final fcmControllerProvider =
    AutoDisposeNotifierProvider<
      FcmController,
      AsyncValue<FcmResponse?>
    >.internal(
      FcmController.new,
      name: r'fcmControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$fcmControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FcmController = AutoDisposeNotifier<AsyncValue<FcmResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

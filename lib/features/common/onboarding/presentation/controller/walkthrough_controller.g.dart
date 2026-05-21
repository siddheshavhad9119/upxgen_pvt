// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'walkthrough_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$walkthroughControllerHash() =>
    r'16c5a29480b05b9b2701a7db76ecdf572b3dfe56';

/// State controller for the Walkthrough / Onboarding API.
///
/// Covers:
///   - [fetchWalkthrough] → GET JobsController/walkthrough_list
///
/// Intended for use in [OnboardingScreen] at
/// lib/features/common/onboarding/presentation/onboarding_screen.dart
///
/// Copied from [WalkthroughController].
@ProviderFor(WalkthroughController)
final walkthroughControllerProvider =
    AutoDisposeNotifierProvider<
      WalkthroughController,
      AsyncValue<WalkthroughResponse?>
    >.internal(
      WalkthroughController.new,
      name: r'walkthroughControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$walkthroughControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$WalkthroughController =
    AutoDisposeNotifier<AsyncValue<WalkthroughResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

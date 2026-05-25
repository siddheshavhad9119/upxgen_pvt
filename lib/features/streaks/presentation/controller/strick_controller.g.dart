// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'strick_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$strickControllerHash() => r'013ac26f8d5da5750b96a264595fc52e8032bdd2';

/// State controller for the Streak Summary API.
///
/// Covers:
///   - [fetchStrickSummary] → POST CatalogController/new_get_streak_summary
///
/// Copied from [StrickController].
@ProviderFor(StrickController)
final strickControllerProvider =
    AutoDisposeNotifierProvider<
      StrickController,
      AsyncValue<TotalStrickResponse?>
    >.internal(
      StrickController.new,
      name: r'strickControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$strickControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StrickController =
    AutoDisposeNotifier<AsyncValue<TotalStrickResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

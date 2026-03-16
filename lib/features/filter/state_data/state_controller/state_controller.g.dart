// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$stateControllerHash() => r'8d8be9902e0abef35a797c666fbdab2eb20b5d55';

/// State controller for the States API.
///
/// Covers:
///   - [fetchStates] → GET CatalogController/new_states
///
/// Copied from [StateController].
@ProviderFor(StateController)
final stateControllerProvider =
    AutoDisposeNotifierProvider<
      StateController,
      AsyncValue<StateApiResponse?>
    >.internal(
      StateController.new,
      name: r'stateControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$stateControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StateController = AutoDisposeNotifier<AsyncValue<StateApiResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

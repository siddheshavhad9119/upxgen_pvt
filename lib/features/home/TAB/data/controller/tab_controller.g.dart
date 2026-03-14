// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tab_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tabControllerHash() => r'3811e392ef170da59f3da85dc0064a6e43b31093';

/// State controller for the Tab List API.
///
/// Covers:
///   - [fetchTabName] → GET CatalogController/tab_list
///
/// Copied from [TabController].
@ProviderFor(TabController)
final tabControllerProvider =
    AutoDisposeNotifierProvider<
      TabController,
      AsyncValue<TabResponse?>
    >.internal(
      TabController.new,
      name: r'tabControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$tabControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$TabController = AutoDisposeNotifier<AsyncValue<TabResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

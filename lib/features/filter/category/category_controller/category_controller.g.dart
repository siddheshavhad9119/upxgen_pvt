// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$categoryControllerHash() =>
    r'7dda79e77af9e2f42337d3b81d0032b1ea0bbb22';

/// State controller for the Category API.
///
/// Covers:
///   - [fetchCategories] → POST CatalogController/new_category
///
/// Copied from [CategoryController].
@ProviderFor(CategoryController)
final categoryControllerProvider =
    AutoDisposeNotifierProvider<
      CategoryController,
      AsyncValue<CategoryResponse?>
    >.internal(
      CategoryController.new,
      name: r'categoryControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$categoryControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CategoryController =
    AutoDisposeNotifier<AsyncValue<CategoryResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

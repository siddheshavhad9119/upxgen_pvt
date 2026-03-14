// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_category_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mainCategoryControllerHash() =>
    r'cde0a570250634b75dcba39936b9c00251ad799d';

/// State controller for the Main Category API.
///
/// Covers:
///   - [fetchMainCategories] → GET CatalogController/new_main_category
///
/// Copied from [MainCategoryController].
@ProviderFor(MainCategoryController)
final mainCategoryControllerProvider =
    AutoDisposeNotifierProvider<
      MainCategoryController,
      AsyncValue<MainCategoryResponse?>
    >.internal(
      MainCategoryController.new,
      name: r'mainCategoryControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$mainCategoryControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MainCategoryController =
    AutoDisposeNotifier<AsyncValue<MainCategoryResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

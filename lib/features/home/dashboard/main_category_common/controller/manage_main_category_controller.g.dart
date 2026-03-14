// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manage_main_category_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$manageMainCategoryControllerHash() =>
    r'4bf819307a47b34f5d811efd764880599e5a2e9a';

/// State controller for the Manage Main Category API (home dashboard).
///
/// Covers:
///   - [fetchManageMainCategories] → GET CatalogController/manage_main_category
///
/// Copied from [ManageMainCategoryController].
@ProviderFor(ManageMainCategoryController)
final manageMainCategoryControllerProvider =
    AutoDisposeNotifierProvider<
      ManageMainCategoryController,
      AsyncValue<MainCategoryResponse?>
    >.internal(
      ManageMainCategoryController.new,
      name: r'manageMainCategoryControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$manageMainCategoryControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ManageMainCategoryController =
    AutoDisposeNotifier<AsyncValue<MainCategoryResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'district_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$districtControllerHash() =>
    r'dafa1b35321e1ea5b2310c18db4e0507c52e822d';

/// State controller for the Districts API.
///
/// Covers:
///   - [fetchDistricts] → GET CatalogController/new_districts
///
/// Copied from [DistrictController].
@ProviderFor(DistrictController)
final districtControllerProvider =
    AutoDisposeNotifierProvider<
      DistrictController,
      AsyncValue<DistrictApiResponse?>
    >.internal(
      DistrictController.new,
      name: r'districtControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$districtControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$DistrictController =
    AutoDisposeNotifier<AsyncValue<DistrictApiResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

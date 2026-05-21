// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employer_dashboard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$employerDashboardControllerHash() =>
    r'f1e0f20661ca7586f19bf30164f3676c0fefc6ea';

/// State controller for the Employer Dashboard API.
///
/// Covers:
///   - [fetchDashboard] → GET CatalogController/manage_employer_dashboard_data
///
/// Copied from [EmployerDashboardController].
@ProviderFor(EmployerDashboardController)
final employerDashboardControllerProvider =
    AutoDisposeNotifierProvider<
      EmployerDashboardController,
      AsyncValue<HomeResponse?>
    >.internal(
      EmployerDashboardController.new,
      name: r'employerDashboardControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$employerDashboardControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EmployerDashboardController =
    AutoDisposeNotifier<AsyncValue<HomeResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

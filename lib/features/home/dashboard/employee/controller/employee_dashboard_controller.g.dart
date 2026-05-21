// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_dashboard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$employeeDashboardControllerHash() =>
    r'f75fcb793e6038a52620c77ca5e573ccb1f6879c';

/// State controller for the Employee/Intern Dashboard API.
///
/// Covers:
///   - [fetchDashboard] → GET CatalogController/manage_employee_dashboard_data
///
/// Copied from [EmployeeDashboardController].
@ProviderFor(EmployeeDashboardController)
final employeeDashboardControllerProvider =
    AutoDisposeNotifierProvider<
      EmployeeDashboardController,
      AsyncValue<EmpHomeResponse?>
    >.internal(
      EmployeeDashboardController.new,
      name: r'employeeDashboardControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$employeeDashboardControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EmployeeDashboardController =
    AutoDisposeNotifier<AsyncValue<EmpHomeResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

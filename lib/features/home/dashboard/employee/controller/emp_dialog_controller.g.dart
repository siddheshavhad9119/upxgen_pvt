// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emp_dialog_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$empDialogControllerHash() =>
    r'cc829c96a179d734f788b98aa0dd26c0d4f20279';

/// State controller for Employer Dialog APIs that return [JobResponse].
///
/// Covers:
///   - [fetchJobRequestDialog] → GET  AppController/get_job_request_data
///   - [offerCall]             → POST AppController/add_employer_offer_call (@FormUrlEncoded)
///
/// Copied from [EmpDialogController].
@ProviderFor(EmpDialogController)
final empDialogControllerProvider =
    AutoDisposeNotifierProvider<
      EmpDialogController,
      AsyncValue<JobResponse?>
    >.internal(
      EmpDialogController.new,
      name: r'empDialogControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$empDialogControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EmpDialogController = AutoDisposeNotifier<AsyncValue<JobResponse?>>;
String _$updateFinalStatusControllerHash() =>
    r'57f6da15363feaeb8577fcada7d8d0ac925cce0c';

/// State controller for the Update Final Employee Status API.
///
/// Covers:
///   - [updateFinalEmployeeStatus] → POST AppController/update_final_employee_status (@Body)
///
/// Copied from [UpdateFinalStatusController].
@ProviderFor(UpdateFinalStatusController)
final updateFinalStatusControllerProvider =
    AutoDisposeNotifierProvider<
      UpdateFinalStatusController,
      AsyncValue<UpdateStatusResponse?>
    >.internal(
      UpdateFinalStatusController.new,
      name: r'updateFinalStatusControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$updateFinalStatusControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$UpdateFinalStatusController =
    AutoDisposeNotifier<AsyncValue<UpdateStatusResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employer_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$employerListControllerHash() =>
    r'59b05eb7962a6eeeedc1dd3d1956653967f3f752';

/// State controller for Employer read/fetch APIs.
///
/// Covers:
///   - [fetchAvailableEmp]         → GET JobsController/available_employee_list
///   - [fetchAvailEmp]             → GET JobsController/available_employee_list (duplicate)
///   - [fetchPostJobList]          → GET JobsController/get_employer_job_post_list
///   - [fetchJobAcceptList]        → GET ApplicationsController/new_employer_accepted_job_request_list
///   - [fetchJobDataSpinner]       → GET JobsController/get_job_data
///   - [fetchVoiceJobDataSpinner]  → GET JobsController/voice_get_job_data
///   - [fetchEmpDetails]           → GET UserProfileController/available_employee_details
///   - [fetchCategoryWiseEmp]      → GET JobsController/category_wise_employee_list
///   - [fetchJobPostStatus]        → GET JobsController/user_posted_job_status
///   - [fetchVoiceCategoryWiseEmp] → GET JobsController/voice_category_wise_employee_list
///
/// Copied from [EmployerListController].
@ProviderFor(EmployerListController)
final employerListControllerProvider =
    AutoDisposeNotifierProvider<
      EmployerListController,
      AsyncValue<EmployeerResponse?>
    >.internal(
      EmployerListController.new,
      name: r'employerListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$employerListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EmployerListController =
    AutoDisposeNotifier<AsyncValue<EmployeerResponse?>>;
String _$employerActionControllerHash() =>
    r'5d865224116b41d7d85c6a0e6199478186a67610';

/// State controller for Employer action POST APIs.
///
/// Covers:
///   - [deleteJob]                  → POST JobsController/delete_job                           (@FormUrlEncoded)
///   - [addSelectedEmployees]       → POST ApplicationsController/add_select_employees_data    (@Body)
///   - [addVoiceSelectedEmployees]  → POST ApplicationsController/voice_add_select_employees_data (@Body)
///
/// Copied from [EmployerActionController].
@ProviderFor(EmployerActionController)
final employerActionControllerProvider =
    AutoDisposeNotifierProvider<
      EmployerActionController,
      AsyncValue<EmployeerResponse?>
    >.internal(
      EmployerActionController.new,
      name: r'employerActionControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$employerActionControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EmployerActionController =
    AutoDisposeNotifier<AsyncValue<EmployeerResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

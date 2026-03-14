// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mentor_dashboard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mentorDashboardControllerHash() =>
    r'c66550c4da8a9f05e412e2331163b4734508be4b';

/// State controller for the Mentor Dashboard API.
///
/// Covers:
///   - [fetchDashboard] → GET MentorController/manage_mentor_dashboard_data
///
/// Copied from [MentorDashboardController].
@ProviderFor(MentorDashboardController)
final mentorDashboardControllerProvider =
    AutoDisposeNotifierProvider<
      MentorDashboardController,
      AsyncValue<MentorHomeResponse?>
    >.internal(
      MentorDashboardController.new,
      name: r'mentorDashboardControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$mentorDashboardControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MentorDashboardController =
    AutoDisposeNotifier<AsyncValue<MentorHomeResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/common/onboarding/data/models/walkthrough_response.dart';
import 'package:upxgen/features/common/onboarding/data/repository/walkthrough_repository.dart';

part 'walkthrough_controller.g.dart';

/// State controller for the Walkthrough / Onboarding API.
///
/// Covers:
///   - [fetchWalkthrough] → GET JobsController/walkthrough_list
///
/// Intended for use in [OnboardingScreen] at
/// lib/features/common/onboarding/presentation/onboarding_screen.dart
@riverpod
class WalkthroughController extends _$WalkthroughController {
  @override
  AsyncValue<WalkthroughResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch walkthrough
  // ---------------------------------------------------------------------------

  /// Fetches the onboarding walkthrough items for the given language.
  ///
  /// Usage in [OnboardingScreen]:
  /// ```dart
  /// @override
  /// void initState() {
  ///   super.initState();
  ///   WidgetsBinding.instance.addPostFrameCallback((_) {
  ///     ref.read(walkthroughControllerProvider.notifier)
  ///         .fetchWalkthrough(language: 'en');
  ///   });
  /// }
  ///
  /// // In build():
  /// final state = ref.watch(walkthroughControllerProvider);
  /// state.when(
  ///   data: (response) {
  ///     final items = response?.data ?? [];
  ///     // Build PageView from items
  ///   },
  ///   loading: () => const CircularProgressIndicator(),
  ///   error: (e, _) => Text('Error: $e'),
  /// );
  /// ```
  Future<void> fetchWalkthrough({required String language}) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref
          .read(walkthroughRepositoryProvider)
          .getWalkthrough(language: language),
    );
  }
}
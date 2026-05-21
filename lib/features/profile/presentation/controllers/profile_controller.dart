import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/profile/data/models/user_model.dart';
import 'package:upxgen/features/profile/data/repositories/profile_repository.dart';

part 'profile_controller.g.dart';

@riverpod
class ProfileController extends _$ProfileController {
  @override
  FutureOr<UserModel?> build() async {
    // Initial fetch of profile data
    return await _fetchProfile();
  }

  Future<UserModel?> _fetchProfile() async {
    try {
      final repository = ref.read(profileRepositoryProvider);
      return await repository.fetchUserProfile();
    } catch (e) {
      // In a real app, you might want to return null or throw depending on how you handle errors in the UI
      return null;
    }
  }

  Future<void> refreshProfile() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchProfile());
  }

  Future<void> updateName(String newName) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final updatedUser = currentUser.copyWith(name: newName);
      await ref.read(profileRepositoryProvider).updateProfile(updatedUser);
      return updatedUser;
    });
  }
}

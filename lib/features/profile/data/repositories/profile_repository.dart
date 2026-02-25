import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../models/user_model.dart';

part 'profile_repository.g.dart';

class ProfileRepository {
  final Dio _dio;

  ProfileRepository(this._dio);

  Future<UserModel> fetchUserProfile() async {
    try {
      final response = await _dio.get('/profile');
      return UserModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateProfile(UserModel user) async {
    try {
      await _dio.put('/profile', data: user.toJson());
    } catch (e) {
      rethrow;
    }
  }
}

@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ProfileRepository(dio);
}

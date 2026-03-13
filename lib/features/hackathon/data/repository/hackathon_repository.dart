import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/hackathon/data/models/hackathon_models.dart';
import 'package:upxgen/features/hackathon/data/models/hackathon_remote_datasource.dart';

part 'hackathon_repository.g.dart';

class HackathonRepository {
  final HackathonRemoteDatasource _remote;

  const HackathonRepository(this._remote);

  Future<HackathonResponse> getHackathonCategoryList() async {
    try {
      return await _remote.getHackathonCategoryList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    }
  }
}

@riverpod
HackathonRepository hackathonRepository(HackathonRepositoryRef ref) {
  return HackathonRepository(ref.watch(hackathonRemoteDatasourceProvider));
}

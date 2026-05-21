import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/hackathon/data/models/hackathon_models.dart';

part 'hackathon_remote_datasource.g.dart';

class HackathonRemoteDatasource {
  final Dio _dio;

  const HackathonRemoteDatasource(this._dio);

  /// GET CatalogController/hackathon_category_list
  Future<HackathonResponse> getHackathonCategoryList() async {
    final response = await _dio.get<Map<String, dynamic>>(
      'CatalogController/hackathon_category_list',
    );
    return HackathonResponse.fromJson(response.data!);
  }
}

@riverpod
HackathonRemoteDatasource hackathonRemoteDatasource(
  HackathonRemoteDatasourceRef ref,
) {
  return HackathonRemoteDatasource(ref.watch(dioClientProvider));
}

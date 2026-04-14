import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/hackathon/data/models/hackathon_models.dart';
import 'package:upxgen/features/hackathon/data/repository/hackathon_repository.dart';

part 'hackathon_controller.g.dart';

@riverpod
class HackathonController extends _$HackathonController {
  @override
  FutureOr<HackathonResponse?> build() => null;

  Future<void> load() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(hackathonRepositoryProvider).getHackathonCategoryList(),
    );
  }
}

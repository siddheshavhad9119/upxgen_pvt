import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/Hackathon/data/hackathon_models.dart';
import 'package:upxgen/features/Hackathon/repository/hackathon_repository.dart';

part 'controller.g.dart';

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
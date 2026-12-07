import 'package:roshita/core/utils/storage/key_value_store.dart';

class OnboardingLocal {
  const OnboardingLocal({required this.keyValueStore});

  static const _completedKey = 'onboarding.completed';

  final KeyValueStore keyValueStore;

  bool readCompleted() => keyValueStore.read(_completedKey) == true;

  Future<void> saveCompleted() => keyValueStore.write(_completedKey, true);
}

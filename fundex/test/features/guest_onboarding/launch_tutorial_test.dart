import 'package:core_storage/core_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/guest_onboarding/presentation/providers/launch_tutorial_provider.dart';

class _UnavailableStorage extends InMemoryKeyValueStorage {
  @override
  Future<String?> read(String key) async => throw StateError('unavailable');

  @override
  Future<void> write(String key, String value) async =>
      throw StateError('unavailable');
}

void main() {
  test(
    'checking before the splash finishes does not consume the tutorial',
    () async {
      final storage = InMemoryKeyValueStorage();
      expect(await LaunchTutorial(storage).shouldShow(), isTrue);
      expect(await LaunchTutorial(storage).shouldShow(), isTrue);
    },
  );

  test('first display persists even without finishing the tutorial', () async {
    final storage = InMemoryKeyValueStorage();
    final launch = LaunchTutorial(storage);
    expect(await launch.shouldShow(), isTrue);
    await launch.markShown();
    expect(await launch.shouldShow(), isFalse);
    expect(await LaunchTutorial(storage).shouldShow(), isFalse);
    expect(
      await LaunchTutorial(InMemoryKeyValueStorage()).shouldShow(),
      isTrue,
    );
  });

  test('preferences errors do not interrupt launch', () async {
    final launch = LaunchTutorial(_UnavailableStorage());
    expect(await launch.shouldShow(), isFalse);
    await launch.markShown();
    expect(await launch.shouldShow(), isFalse);
  });
}

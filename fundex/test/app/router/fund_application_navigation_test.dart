import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/app/router/app_router.dart';
import 'package:fundex/features/auth/presentation/providers/auth_providers.dart';
import 'package:fundex/features/member_profile/presentation/support/mypage_section_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('removing the completed application destination leaves My Page', () {
    final container = ProviderContainer(
      overrides: [
        isAuthenticatedProvider.overrideWithValue(const AsyncData(true)),
      ],
    );
    addTearDown(container.dispose);
    final router = container.read(appRouterProvider);
    addTearDown(router.dispose);
    final stack = router.configuration.findMatch(
      Uri.parse(hostFundManagementLocation),
    );
    expect(stack.isError, isFalse);
    expect(stack.last.matchedLocation, '/profile/host-funds');
    final previous = stack.remove(stack.last);
    expect(previous.isNotEmpty, isTrue);
    expect(previous.last.matchedLocation, '/profile');
  });
}

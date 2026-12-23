import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/app/router/app_router.dart';

void main() {
  group('resolveAuthRedirect', () {
    test('session restoration keeps the first-launch tutorial in place', () {
      for (final state in const <AsyncValue<bool>>[
        AsyncLoading(),
        AsyncData(false),
        AsyncData(true),
      ]) {
        for (final path in ['/tutorial/splash', '/tutorial']) {
          expect(
            resolveAuthRedirect(authState: state, location: path),
            isNull,
          );
        }
      }
    });

    test('new bookings tab and details require authentication', () {
      for (final path in [
        '/bookings',
        '/bookings/history',
        '/bookings/42',
        '/hotel-booking/orders',
        '/hotel-booking/orders/42',
      ]) {
        expect(
          resolveAuthRedirect(
            authState: const AsyncData(false),
            location: path,
          ),
          '/login',
        );
        expect(
          resolveAuthRedirect(authState: const AsyncData(true), location: path),
          isNull,
        );
      }
    });
    test(
      'home information pages are public without exposing other home children',
      () {
        for (final auth in [
          const AsyncLoading<bool>(),
          const AsyncData<bool>(false),
          const AsyncData<bool>(true),
        ]) {
          for (final path in [
            '/home/service',
            '/home/features',
            '/home/miles',
            '/home/ranks',
            '/home/simulation',
          ]) {
            expect(
              resolveAuthRedirect(authState: auth, location: path),
              isNull,
            );
          }
        }
        expect(
          resolveAuthRedirect(
            authState: const AsyncData<bool>(false),
            location: '/home/benefit-lottery/status',
          ),
          '/login',
        );
      },
    );
    test('guests can open settings directly from home', () {
      expect(
        resolveAuthRedirect(
          authState: const AsyncData(false),
          location: '/profile/settings',
        ),
        isNull,
      );
    });

    test('keeps loading state on public home route', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncLoading<bool>(),
        location: '/home',
      );

      expect(redirect, isNull);
    });

    test('redirects loading state to splash for protected route', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncLoading<bool>(),
        location: '/profile',
      );

      expect(redirect, '/splash');
    });

    test('keeps splash while loading', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncLoading<bool>(),
        location: '/splash',
      );

      expect(redirect, isNull);
    });

    test('keeps splash while unauthenticated', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/splash',
      );

      expect(redirect, isNull);
    });

    test('keeps splash while authenticated', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(true),
        location: '/splash',
      );

      expect(redirect, isNull);
    });

    test(
      'routes unauthenticated home entries through the video welcome stack',
      () {
        final redirect = resolveAuthRedirect(
          authState: const AsyncData<bool>(false),
          location: '/home',
        );

        expect(redirect, '/guest-guide/discover');
      },
    );

    test('keeps unauthenticated user on guest-accessible funds route', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/funds',
      );

      expect(redirect, isNull);
    });

    test(
      'keeps unauthenticated user on guest-accessible fund detail route',
      () {
        final redirect = resolveAuthRedirect(
          authState: const AsyncData<bool>(false),
          location: '/funds/123',
        );

        expect(redirect, isNull);
      },
    );

    test(
      'keeps unauthenticated user on guest-accessible discussion board route',
      () {
        final redirect = resolveAuthRedirect(
          authState: const AsyncData<bool>(false),
          location: '/discussion-board',
        );

        expect(redirect, isNull);
      },
    );

    test('keeps unauthenticated user on public hotel detail route', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/hotel-booking/1',
      );

      expect(redirect, isNull);
    });

    test('redirects unauthenticated user from hotel confirmation route', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/hotel-booking/1/confirm',
      );

      expect(redirect, '/login');
    });

    test('redirects unauthenticated user to login from profile route', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/profile',
      );

      expect(redirect, '/login');
    });

    test('keeps unauthenticated user on login', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/login',
      );

      expect(redirect, isNull);
    });

    test('keeps unauthenticated user on register', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/register',
      );

      expect(redirect, isNull);
    });

    test('keeps unauthenticated user on forgot password', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/forgot-password',
      );

      expect(redirect, isNull);
    });

    test('keeps unauthenticated user on design showcase', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/design-showcase/hotel',
      );

      expect(redirect, isNull);
    });

    test('keeps unauthenticated user on member profile onboarding', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(false),
        location: '/member-profile/onboarding',
      );

      expect(redirect, isNull);
    });

    test('redirects authenticated user from login to home', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(true),
        location: '/login',
      );

      expect(redirect, '/home');
    });

    test('keeps authenticated user on protected routes', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(true),
        location: '/home',
      );

      expect(redirect, isNull);
    });

    test('keeps authenticated user on protected tab branch route', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(true),
        location: '/profile',
      );

      expect(redirect, isNull);
    });

    test('redirects authenticated user from register to home', () {
      final redirect = resolveAuthRedirect(
        authState: const AsyncData<bool>(true),
        location: '/register',
      );

      expect(redirect, '/home');
    });
  });
}

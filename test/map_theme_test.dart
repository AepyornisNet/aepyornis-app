import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/domain/models/profile/profile.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/ui/core/themes/map_theme.dart';
import 'package:result_dart/result_dart.dart';

class FakeAuthRepository extends ChangeNotifier implements AuthRepository {
  FakeAuthRepository({this.user});

  User? user;

  @override
  User? get currentUser => user;

  @override
  Future<bool> get isAuthenticated async => user != null;

  @override
  String? get currentServerUrl => 'https://example.com';

  @override
  Future<List<String>> getKnownServerUrls() async => ['https://example.com'];

  @override
  Future<Result<void>> loginWithOAuth({required String serverUrl}) async =>
      const Success(0);

  @override
  Future<Result<void>> logout() async => const Success(0);

  @override
  Future<Result<User>> getProfile() async => Failure(Exception('not_impl'));

  @override
  Future<Result<User>> updateProfile(Map<String, dynamic> payload) async =>
      Failure(Exception('not_impl'));

  @override
  Future<Result<int>> applyMetricPreferences({
    required bool purgeDisabledData,
  }) async =>
      const Success(0);

  @override
  Future<Result<bool>> enableActivityPub() async => const Success(true);

  @override
  Future<Result<String>> refreshWorkouts() async => const Success('ok');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('AppMapTheme Tests', () {
    test('resolves light style when theme is light or liberty', () {
      expect(
        AppMapTheme.getStyleUrlForTheme(
          theme: 'light',
          systemBrightness: Brightness.light,
        ),
        AppMapTheme.libertyStyle,
      );
      expect(
        AppMapTheme.getStyleUrlForTheme(
          theme: 'liberty',
          systemBrightness: Brightness.dark,
        ),
        AppMapTheme.libertyStyle,
      );
    });

    test('resolves dark style when theme is dark', () {
      expect(
        AppMapTheme.getStyleUrlForTheme(
          theme: 'dark',
          systemBrightness: Brightness.light,
        ),
        AppMapTheme.darkStyle,
      );
    });

    test('resolves variant styles (positron, bright)', () {
      expect(
        AppMapTheme.getStyleUrlForTheme(theme: 'positron'),
        AppMapTheme.positronStyle,
      );
      expect(
        AppMapTheme.getStyleUrlForTheme(theme: 'bright'),
        AppMapTheme.brightStyle,
      );
    });

    test('respects system brightness when theme is system or null', () {
      expect(
        AppMapTheme.getStyleUrlForTheme(
          theme: 'system',
          systemBrightness: Brightness.dark,
        ),
        AppMapTheme.darkStyle,
      );
      expect(
        AppMapTheme.getStyleUrlForTheme(
          theme: 'system',
          systemBrightness: Brightness.light,
        ),
        AppMapTheme.libertyStyle,
      );
      expect(
        AppMapTheme.getStyleUrlForTheme(
          theme: null,
          systemBrightness: Brightness.dark,
        ),
        AppMapTheme.darkStyle,
      );
    });

    test('passes through custom URLs or JSON paths directly', () {
      const customUrl = 'https://example.com/custom-style.json';
      expect(
        AppMapTheme.getStyleUrlForTheme(theme: customUrl),
        customUrl,
      );
      const assetUrl = 'asset://assets/map_style.json';
      expect(
        AppMapTheme.getStyleUrlForTheme(theme: assetUrl),
        assetUrl,
      );
    });

    testWidgets('resolveStyleUrl extracts map_theme from backend user profile',
        (tester) async {
      final fakeAuth = FakeAuthRepository(
        user: const User(
          id: 1,
          profile: Profile(
            mapTheme: 'dark',
            theme: 'light',
          ),
        ),
      );

      late String resolvedUrl;

      await tester.pumpWidget(
        ChangeNotifierProvider<AuthRepository>.value(
          value: fakeAuth,
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                resolvedUrl = AppMapTheme.resolveStyleUrl(context: context);
                return const Placeholder();
              },
            ),
          ),
        ),
      );

      expect(resolvedUrl, AppMapTheme.darkStyle);
    });

    testWidgets(
        'resolveStyleUrl falls back to user theme if map_theme is not set',
        (tester) async {
      final fakeAuth = FakeAuthRepository(
        user: const User(
          id: 1,
          profile: Profile(
            theme: 'dark',
          ),
        ),
      );

      late String resolvedUrl;

      await tester.pumpWidget(
        ChangeNotifierProvider<AuthRepository>.value(
          value: fakeAuth,
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                resolvedUrl = AppMapTheme.resolveStyleUrl(context: context);
                return const Placeholder();
              },
            ),
          ),
        ),
      );

      expect(resolvedUrl, AppMapTheme.darkStyle);
    });
  });

  group('Profile Model Map Theme Tests', () {
    test('deserializes map_theme properly', () {
      final json = {
        'id': 1,
        'map_theme': 'dark',
        'theme': 'light',
      };
      final profile = Profile.fromJson(json);
      expect(profile.mapTheme, 'dark');
      expect(profile.theme, 'light');
    });

    test('normalizes alternative keys for map theme', () {
      final json1 = {
        'id': 1,
        'map_style': 'positron',
      };
      final profile1 = Profile.fromJson(json1);
      expect(profile1.mapTheme, 'positron');

      final json2 = {
        'id': 1,
        'mapStyle': 'bright',
      };
      final profile2 = Profile.fromJson(json2);
      expect(profile2.mapTheme, 'bright');
    });
  });
}

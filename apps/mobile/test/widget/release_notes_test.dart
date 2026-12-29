import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:proyekkas/core/config/app_env.dart';
import 'package:proyekkas/core/platform/browser.dart';
import 'package:proyekkas/features/app_config/application/app_config_providers.dart';
import 'package:proyekkas/features/app_config/domain/app_config.dart';
import 'package:proyekkas/features/app_config/presentation/update_required_screen.dart';
import 'package:proyekkas/features/home/presentation/home_screen.dart';

import '../support/harness.dart';
import '../support/widget_harness.dart';

/// "Yang baru di versi X" (release notes from GET /app/config) on the home update banner sheet and on the
/// blocking update screen. The installed test APK is 0.1.0 (testDevice()).
const _url = 'https://drms-kas.example.test/unduh/proyekkas.apk';
const _notes = ['Bisa masuk dengan kode Authenticator.', 'Pesan salah login lebih jelas.'];

/// Google Play build (PK_DISTRIBUTION=play): same test env, only the distribution differs.
AppEnv _playEnv() {
  final b = testEnv('https://example.test');
  return AppEnv(
    flavor: b.flavor,
    apiBaseUrl: b.apiBaseUrl,
    oidcIssuer: b.oidcIssuer,
    oidcClientId: b.oidcClientId,
    oidcRedirectUri: b.oidcRedirectUri,
    pushEnabled: b.pushEnabled,
    distribution: Distribution.play,
  );
}

class _FakeBrowser implements Browser {
  _FakeBrowser({this.ok = true});
  final bool ok;
  final opened = <String>[];

  @override
  Future<bool> open(String url) async {
    opened.add(url);
    return ok;
  }
}

void main() {
  testWidgets('home: banner when a newer version exists → sheet with notes, link and copy button', (tester) async {
    await pumpScreen(
      tester,
      const HomeScreen(),
      overrides: [
        appConfigProvider.overrideWith(
          (ref) async => AppConfig.fromJson({'latestVersion': '0.2.1', 'downloadUrl': _url, 'releaseNotes': _notes}),
        ),
      ],
    );
    expect(find.byKey(const Key('update-available-banner')), findsOneWidget);
    expect(find.text('Versi baru tersedia (0.2.1).'), findsOneWidget);
    expect(find.text('Ketuk untuk melihat yang baru dan cara memperbarui.'), findsOneWidget);

    await tester.tap(find.byKey(const Key('update-available-banner')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('update-sheet')), findsOneWidget);
    expect(find.text('Yang baru di versi 0.2.1'), findsOneWidget);
    for (final n in _notes) {
      expect(find.text(n), findsOneWidget);
    }
    expect(find.text(_url), findsOneWidget);
    expect(find.byKey(const Key('update-copy-link')), findsOneWidget);
  });

  testWidgets('home: sheet without notes (older server) still shows the link', (tester) async {
    await pumpScreen(
      tester,
      const HomeScreen(),
      overrides: [
        appConfigProvider.overrideWith((ref) async => const AppConfig(latestAppVersion: '0.2.1', appDownloadUrl: _url)),
      ],
    );
    await tester.tap(find.byKey(const Key('update-available-banner')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('update-sheet')), findsOneWidget);
    expect(find.byKey(const Key('release-notes')), findsNothing);
    expect(find.text(_url), findsOneWidget);
  });

  testWidgets('home: no banner when the installed version is the latest', (tester) async {
    await pumpScreen(
      tester,
      const HomeScreen(),
      overrides: [
        appConfigProvider.overrideWith(
          (ref) async => const AppConfig(latestAppVersion: '0.1.0', appDownloadUrl: _url, releaseNotes: _notes),
        ),
      ],
    );
    expect(find.byKey(const Key('update-available-banner')), findsNothing);
  });

  testWidgets('update required screen: notes of the latest version + download link', (tester) async {
    await pumpScreen(
      tester,
      const UpdateRequiredScreen(),
      overrides: [
        appConfigProvider.overrideWith(
          (ref) async => const AppConfig(
            minAppVersion: '0.2.0',
            latestAppVersion: '0.2.1',
            appDownloadUrl: _url,
            releaseNotes: _notes,
          ),
        ),
      ],
    );
    expect(find.text('Perbarui aplikasi'), findsOneWidget);
    expect(find.text('Yang baru di versi 0.2.1'), findsOneWidget);
    expect(find.text(_notes.first), findsOneWidget);
    expect(find.text(_url), findsOneWidget);
    expect(find.text('Hubungi admin untuk mendapatkan APK terbaru.'), findsNothing);
  });

  testWidgets('update required screen: 15 long notes scroll instead of overflowing on a phone', (tester) async {
    await pumpScreen(
      tester,
      const UpdateRequiredScreen(),
      overrides: [
        appConfigProvider.overrideWith(
          (ref) async => AppConfig(
            minAppVersion: '0.2.0',
            latestAppVersion: '0.2.1',
            releaseNotes: List.generate(15, (i) => 'Catatan $i ${'panjang ' * 30}'.trim()),
          ),
        ),
      ],
    );
    // pumpScreen uses a tall test view; shrink it to a 390 × 780 phone.
    tester.view.physicalSize = const Size(390, 780);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('release-notes')), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Hubungi admin untuk mendapatkan APK terbaru.'), 300);
    expect(find.text('Hubungi admin untuk mendapatkan APK terbaru.'), findsOneWidget);
  });

  group('Google Play build: no APK link, "Buka Google Play" instead', () {
    test('PK_DISTRIBUTION parsing: only "play" selects the Play build', () {
      expect(Distribution.parse('play'), Distribution.play);
      expect(Distribution.parse(' PLAY '), Distribution.play);
      expect(Distribution.parse(''), Distribution.sideload);
      expect(Distribution.parse('sideload'), Distribution.sideload);
      expect(testEnv('https://example.test').isPlayBuild, isFalse);
    });

    testWidgets('home sheet: Play button opens the store listing, the APK URL is never shown', (tester) async {
      final browser = _FakeBrowser();
      await pumpScreen(
        tester,
        const HomeScreen(),
        env: _playEnv(),
        overrides: [
          browserProvider.overrideWithValue(browser),
          appConfigProvider.overrideWith(
            (ref) async => AppConfig.fromJson({'latestVersion': '0.2.1', 'downloadUrl': _url, 'releaseNotes': _notes}),
          ),
        ],
      );
      await tester.tap(find.byKey(const Key('update-available-banner')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('update-sheet')), findsOneWidget);
      expect(find.text('Yang baru di versi 0.2.1'), findsOneWidget);
      expect(find.text(_url), findsNothing);
      expect(find.byKey(const Key('update-copy-link')), findsNothing);
      expect(find.textContaining('Pasang APK'), findsNothing);
      expect(find.text('Pembaruan dipasang dari Google Play. Data dan login tetap tersimpan.'), findsOneWidget);

      await tester.tap(find.byKey(const Key('update-open-play')));
      await tester.pumpAndSettle();
      expect(browser.opened, [AppEnv.playStoreUrl]);
      expect(find.byKey(const Key('update-play-failed')), findsNothing);
    });

    testWidgets('update required screen: Play button, failure hint when Play cannot be opened', (tester) async {
      final browser = _FakeBrowser(ok: false);
      await pumpScreen(
        tester,
        const UpdateRequiredScreen(),
        env: _playEnv(),
        overrides: [
          browserProvider.overrideWithValue(browser),
          appConfigProvider.overrideWith(
            (ref) async => const AppConfig(minAppVersion: '0.2.0', latestAppVersion: '0.2.1', appDownloadUrl: _url),
          ),
        ],
      );
      expect(find.text('Perbarui aplikasi'), findsOneWidget);
      expect(find.text(_url), findsNothing);
      expect(find.text('Hubungi admin untuk mendapatkan APK terbaru.'), findsNothing);
      await tester.tap(find.byKey(const Key('update-open-play')));
      await tester.pumpAndSettle();
      expect(browser.opened, [AppEnv.playStoreUrl]);
      expect(find.byKey(const Key('update-play-failed')), findsOneWidget);
    });
  });
}

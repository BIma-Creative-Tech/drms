import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:proyekkas/app/providers.dart';
import 'package:proyekkas/app/theme.dart';
import 'package:proyekkas/core/config/app_env.dart';
import 'package:proyekkas/core/connectivity/connectivity_controller.dart';
import 'package:proyekkas/core/storage/secure_store.dart';
import 'package:proyekkas/features/auth/application/auth_controller.dart';
import 'package:proyekkas/features/auth/domain/user_profile.dart';
import 'package:proyekkas/core/network/api_exception.dart';
import 'package:proyekkas/features/addendum/domain/addendum.dart';
import 'package:proyekkas/features/addendum/presentation/addendum_providers.dart';
import 'package:proyekkas/features/approvals/application/inbox_providers.dart';
import 'package:proyekkas/features/expense/domain/expense_request.dart';
import 'package:proyekkas/features/home/application/menu_providers.dart';
import 'package:proyekkas/features/progress/application/progress_providers.dart';
import 'package:proyekkas/features/projects/application/projects_providers.dart';
import 'package:proyekkas/features/progress/domain/progress.dart';
import 'package:proyekkas/l10n/gen/app_localizations.dart';

import 'harness.dart';

class FakeConnectivity extends ConnectivityController {
  FakeConnectivity(this.initial);
  final bool initial;
  @override
  bool build() => initial;

  /// No platform channel and no health-probe timers in widget tests.
  @override
  void reportServerReachable(bool ok) => state = ok;

  @override
  Future<bool> recheck() async => state;
}

class FakeAuth extends AuthController {
  FakeAuth(this.initial);
  final AuthState initial;
  @override
  AuthState build() => initial;
}

UserProfile profile(Set<Role> roles) => UserProfile(
  id: 5,
  email: 'doni@example.test',
  name: 'Doni Pratama',
  roles: roles,
  capabilities: Capabilities.fromRoles(roles),
  employee: const Employee(id: 12, code: 'E12', name: 'Doni Pratama'),
);

Future<void> pumpScreen(
  WidgetTester tester,
  Widget child, {
  bool online = true,
  AuthState? auth,
  List<Override> overrides = const [],
  AppEnv? env,
  AuthController Function()? authController,
  bool stubProgress = true,
  bool stubRap = true,
  bool stubMenu = true,
  bool stubReceiptQueue = true,
}) async {
  await initializeDateFormatting('id');
  tester.view.physicalSize = const Size(1200, 3200);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final db = memoryDb();
  addTearDown(db.close);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        appEnvProvider.overrideWithValue(env ?? testEnv('https://example.test')),
        secureStoreProvider.overrideWithValue(MemorySecureStore()),
        deviceIdentityProvider.overrideWithValue(testDevice()),
        databaseProvider.overrideWithValue(db),
        connectivityProvider.overrideWith(() => FakeConnectivity(online)),
        authControllerProvider.overrideWith(
          authController ?? () => FakeAuth(auth ?? AuthSignedIn(profile: profile({Role.staff}), sub: 'user-sub-1')),
        ),
        // E4: the home reads local progress drafts (drift stream) and /projects/progress; stubbed so tests
        // that do not care stay free of DB timers and network.
        if (stubProgress) ...[
          openProgressDraftsProvider.overrideWith((ref) => Stream.value(const <ProgressDraft>[])),
          projectProgressProvider.overrideWith((ref) async => throw const NetworkException()),
          addendumInboxProvider.overrideWith((ref) async => const <Addendum>[]),
        ],
        // D4: the draft editor / line editor read the project's RAP (`GET /projects/{id}/rap`); offline-like
        // unless a test provides the items.
        if (stubRap) projectRapProvider.overrideWith((ref, id) async => throw const NetworkException()),
        // User 2026-10-18: Beranda = `GET /me/modules`; widget tests use the offline menu of the profile.
        if (stubMenu)
          menuProvider.overrideWith((ref) async {
            final p = ref.watch(currentProfileProvider);
            return p == null ? const [] : fallbackMenu(p);
          }),
        // D0712: Finance screens (Finance tab, inbox section) read the reimburse receipt review list; empty unless a
        // test provides it (stubReceiptQueue: false + its own override).
        if (stubReceiptQueue) receiptReviewQueueProvider.overrideWith((ref) async => const <ExpenseSummary>[]),
        ...overrides,
      ],
      child: MaterialApp(
        theme: buildTheme(),
        locale: const Locale('id'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: child,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// D2410: pumps frames without waiting to settle — a screen's busy spinner keeps animating behind the result popup
/// (`pumpAndSettle` would time out) until the popup is closed.
Future<void> pumpFrames(WidgetTester tester, [int count = 10]) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// D2410: taps "Ya, …" of the confirmation popup (shared/widgets/action_feedback.dart) and lets the action run up to
/// its result popup (frames only, see [pumpFrames]).
Future<void> confirmPopup(WidgetTester tester, {Key key = const Key('confirm-action')}) async {
  await tester.tap(find.byKey(key));
  await pumpFrames(tester);
}

/// D2410: [confirmPopup], then OK on the result popup when one is shown.
Future<void> confirmAndAck(WidgetTester tester, {Key key = const Key('confirm-action')}) async {
  await confirmPopup(tester, key: key);
  if (find.byKey(const Key('result-ok')).evaluate().isNotEmpty) await dismissResult(tester);
}

/// D2410: closes the result popup ("Berhasil" / "Gagal" / "Tersimpan di antrian") with OK.
Future<void> dismissResult(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('result-ok')));
  await tester.pumpAndSettle();
}

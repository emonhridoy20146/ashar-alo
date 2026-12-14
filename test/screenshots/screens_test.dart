@Tags(['screenshots'])
library;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/location/location_engine.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/core/settings/ui_prefs.dart';
import 'package:ashar_alo/features/attendance/attendance.dart';
import 'package:ashar_alo/features/auth/auth.dart';
import 'package:ashar_alo/features/collections/collections.dart';
import 'package:ashar_alo/features/collections/src/application/record_collection.dart';
import 'package:ashar_alo/features/collections/src/collection_providers.dart' show receiptAllocatorProvider;
import 'package:ashar_alo/features/customers/customers.dart';
import 'package:ashar_alo/features/map/src/map_screen.dart' show mapFiltersProvider, mapListModeProvider;

import '../flows/helpers.dart';

/// Renders key screens with the real fonts to PNG (test/screenshots/goldens).
/// Regenerate: `flutter test --tags screenshots --update-goldens`.
Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> files) async {
    final l = FontLoader(name);
    for (final f in files) {
      l.addFont(rootBundle.load(f));
    }
    await l.load();
  }

  await family('AnekBangla', [for (final w in [500, 600, 700]) 'assets/fonts/AnekBangla-$w.ttf']);
  await family('HindSiliguri', [for (final w in [400, 500, 600, 700]) 'assets/fonts/HindSiliguri-$w.ttf']);
  await family('JetBrainsMono', ['assets/fonts/JetBrainsMono-500.ttf', 'assets/fonts/JetBrainsMono-600.ttf']);
  await family('MaterialIcons', ['fonts/MaterialIcons-Regular.otf']);
  await family('Phosphor', ['assets/fonts/Phosphor-Regular.ttf']);
  await family('PhosphorFill', ['assets/fonts/Phosphor-Fill.ttf']);
}

const _size = Size(412, 892);

Future<void> _settle(WidgetTester t, {int rounds = 12}) async {
  for (var i = 0; i < rounds; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<Harness> _ready(WidgetTester t, {bool signIn = true, bool dark = false, String lang = 'bn', Future<void> Function(Harness h)? setup}) async {
  final h = Harness();
  await t.runAsync(() async {
    if (signIn) {
      await h.signIn();
      await h.read(attendanceServiceProvider).record(AttendanceEventType.workIn, fix: await h.read(locationEngineProvider).currentFix(), selfie: testJpeg());
      // Some realistic activity for today.
      final rc = h.read(recordCollectionProvider);
      await h.read(receiptAllocatorProvider).topUp(h.read(fieldApiProvider), deviceId: h.read(deviceIdentityProvider).deviceId, businessDate: h.clock.businessDate());
      final repo = h.read(customerRepositoryProvider);
      Future<void> collect(String id, int poisha, PaymentMethod m, [String? txn]) async {
        final c = (await repo.getOne(id))!;
        await rc(CollectionInput(customerId: id, customerName: c.row.nameBn, customerCode: c.code, amountPoisha: poisha, method: m, txnRef: txn, outstandingPoisha: c.outstanding));
      }

      await collect('c-1001', 250000, PaymentMethod.cash);
      await collect('c-1003', 180000, PaymentMethod.bkash, '9AB3KD72X1');
      await collect('c-1008', 120000, PaymentMethod.cash);
      h.api.addPendingHandover();
      await h.read(syncEngineProvider).kick();
    } else {
      await h.read(sessionProvider.notifier).restore();
    }
    await h.read(uiPrefsProvider.notifier).update(UiPrefs(language: lang, themeMode: dark ? ThemeMode.dark : ThemeMode.light));
    // Extra state, before the app is on screen (a sync started by the app
    // only advances with pumps).
    if (setup != null) await setup(h);
  });
  t.view.physicalSize = _size * 2;
  t.view.devicePixelRatio = 2;
  await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
  await _settle(t);
  return h;
}

Future<void> _shot(WidgetTester t, Harness h, String name, {String? go, Future<void> Function()? then}) async {
  if (go != null) {
    h.read(routerProvider).go(go);
    await _settle(t);
  }
  if (then != null) {
    await then();
    await _settle(t);
  }
  // Real shadows for the picture (the test default draws solid outlines).
  debugDisableShadows = false;
  await t.pump();
  await expectLater(find.byType(FieldApp), matchesGoldenFile('goldens/$name.png'));
  debugDisableShadows = true;
  await t.pumpWidget(const SizedBox.shrink());
  // Closing drift inside the fake-async zone can hang; the in-memory DB is
  // dropped with the test isolate.
  h.container.dispose();
  // Real turns as well as fake ones: a stream combined from two (combineLatest2) lets go of its second source only
  // after the first has let go, and drift sets a timer each time; one fake pump left those pending.
  await _settle(t, rounds: 3);
}


void main() {
  setUpAll(_loadFonts);

  testWidgets('01 login', (t) async => _shot(t, await _ready(t, signIn: false), '01-login'));
  testWidgets('02 today', (t) async => _shot(t, await _ready(t), '02-today', go: '/today'));
  testWidgets('03 customers', (t) async => _shot(t, await _ready(t), '03-customers', go: '/customers'));
  testWidgets('04 customer detail', (t) async => _shot(t, await _ready(t), '04-customer-detail', go: '/customers/c-1002'));
  testWidgets('05 collect amount', (t) async => _shot(t, await _ready(t), '05-collect-amount', go: '/collect/c-1002'));
  testWidgets('06 receipt', (t) async {
    final h = await _ready(t);
    final db = h.read(databaseProvider);
    final id = await t.runAsync(() async => (await db.select(db.collections).get()).first.clientId);
    await _shot(t, h, '06-receipt', go: '/collect/success/$id');
  });
  testWidgets('07 map', (t) async => _shot(t, await _ready(t), '07-map', go: '/map'));
  testWidgets('08 sync centre', (t) async => _shot(t, await _ready(t), '08-sync-centre', go: '/sync'));
  testWidgets('09 me', (t) async => _shot(t, await _ready(t), '09-me', go: '/me'));
  testWidgets('32 khata', (t) async => _shot(t, await _ready(t), '32-khata', go: '/khata'));
  testWidgets('10 promise sheet', (t) async {
    final h = await _ready(t);
    await _shot(t, h, '10-promise', go: '/customers/c-1002?action=promise');
  });
  testWidgets('11 today dark', (t) async => _shot(t, await _ready(t, dark: true), '11-today-dark', go: '/today'));
  testWidgets('12 today english', (t) async => _shot(t, await _ready(t, lang: 'en'), '12-today-en', go: '/today'));
  testWidgets('13 customer without pin', (t) async => _shot(t, await _ready(t), '13-customer-no-pin', go: '/customers/c-1010'));
  testWidgets('15 work-in with photo', (t) async => _shot(t, await _ready(t, signIn: true), '15-work-in', go: '/attendance/work-in'));
  testWidgets('16 map filtered', (t) async {
    final h = await _ready(t);
    h.read(mapFiltersProvider.notifier).state = {CustomerFilter.overdue};
    await _shot(t, h, '16-map-filtered', go: '/map');
  });
  testWidgets('17 map list view', (t) async {
    final h = await _ready(t);
    h.read(mapListModeProvider.notifier).state = true;
    await _shot(t, h, '17-map-list', go: '/map');
  });
  testWidgets('19 today co-work invitation', (t) async {
    final h = await _ready(t, setup: (h) async {
      h.api.coworkInviteFrom('u-fs-021', note: 'বিকেলে বাজার এলাকা একসাথে');
      await h.read(syncEngineProvider).syncNow();
    });
    await _shot(t, h, '19-cowork-invite', go: '/today');
  });
  testWidgets('22 my performance', (t) async => _shot(t, await _ready(t), '22-performance', go: '/performance'));
  // There is no leaderboard in v1 (no targets); shot 23 shows my performance in English, dark (coordinator 2026-12-14).
  testWidgets('23 my performance en dark', (t) async => _shot(t, await _ready(t, lang: 'en', dark: true), '23-performance-en-dark', go: '/performance'));
  testWidgets('14 set location', (t) async => _shot(t, await _ready(t), '14-set-location', go: '/customers/c-1010/pin'));
  // FR-MF-176: a poor fix (> 100 m) on the set-pin screen: the mark, the warning, retry and place on the map.
  testWidgets('14b set location, poor GPS fix', (t) async {
    final h = await _ready(t, setup: (h) async {
      (h.read(locationEngineProvider) as FakeLocationEngine).fix = GeoFix(lat: 22.7105, lng: 90.3495, accuracyM: 220, fixAt: h.clock.nowUtc());
    });
    await _shot(t, h, '14b-set-location-poor-fix', go: '/customers/c-1010/pin');
  });
  // FR-MF-175: on duty with Android "approximate" location the gate stops at the precise step.
  testWidgets('33 location gate, precise step', (t) async {
    final h = await _ready(t, setup: (h) async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('flutter.baseflow.com/geolocator'),
        (call) async => switch (call.method) {
          'isLocationServiceEnabled' => true,
          'checkPermission' || 'requestPermission' => 3,
          'getLocationAccuracy' => 0, // LocationAccuracyStatus.reduced
          _ => throw UnsupportedError(call.method),
        },
      );
    });
    await _shot(t, h, '33-location-gate-precise', then: () async {
      await t.ensureVisible(find.byKey(const Key('gate-step-precise')));
    });
  });
  testWidgets('24 notices', (t) async => _shot(t, await _ready(t), '24-notices', go: '/notices'));
  // Contract 1.13.0, the real ERP shape: risk grade, detailed address, directions, invoice with products and a late fee.
  testWidgets('29 customer ERP details', (t) async => _shot(t, await _ready(t), '29-customer-erp', go: '/customers/c-1021'));
  // The loan as a passbook page (was the Howlader invoice with its product items; Ashar Alo loans have none).
  testWidgets('30 member loan', (t) async {
    final h = await _ready(t);
    await _shot(t, h, '30-member-loan', go: '/customers/c-1021', then: () async {
      // The loan section sits under the month and guarantor sections.
      await t.drag(find.byType(Scrollable).first, const Offset(0, -1300));
    });
  });
  testWidgets('31 collect same-day warning', (t) async {
    final h = await _ready(t, setup: (h) async {
      final c = (await h.read(customerRepositoryProvider).getOne('c-1005'))!;
      await h.read(recordCollectionProvider)(
          CollectionInput(customerId: c.id, customerName: c.row.nameBn, customerCode: c.code, amountPoisha: 100000, method: PaymentMethod.cash, erpPlanId: 'P-2404', outstandingPoisha: c.outstanding));
    });
    await _shot(t, h, '31-collect-same-day', go: '/collect/c-1005');
  });
  testWidgets('25 notice detail', (t) async => _shot(t, await _ready(t), '25-notice-detail', go: '/notices/bc-1'));
  testWidgets('26 my leave', (t) async => _shot(t, await _ready(t), '26-leave', go: '/attendance/leave'));
  testWidgets('27 ask for leave', (t) async => _shot(t, await _ready(t), '27-leave-request', go: '/attendance/leave/new'));
  testWidgets('28 work calendar', (t) async => _shot(t, await _ready(t), '28-work-calendar', go: '/attendance/calendar'));
}

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/core/permissions/permission_service.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/core/theme/app_theme.dart';
import 'package:ashar_alo/features/customers/src/customer_providers.dart';
import 'package:ashar_alo/features/customers/src/domain/customer.dart';
import 'package:ashar_alo/features/customers/src/presentation/samity_ui.dart';
import 'package:ashar_alo/features/samity/src/samity_data.dart';
import 'package:ashar_alo/l10n/app_localizations.dart';

/// FR-MF-230: the samity line and the samity filter chip / picker, in bn and en, light and dark, at font scale 1.3.
void main() {
  late AppDatabase db;
  late ProviderContainer container;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> seed(int samities) async {
    for (var i = 1; i <= samities; i++) {
      await SamityPullHandler().upsert(db, 'sm-$i', {
        'id': 'sm-$i',
        'branchId': 'b-1',
        'code': 'S-0$i',
        'name': {'bn': 'পাড়া $i', 'en': 'Para $i'},
        'active': i != 3,
      });
    }
    await db.into(db.customers).insertOnConflictUpdate(CustomersCompanion.insert(
          serverId: 'c-1',
          code: 'AA-1',
          nameBn: 'করিম উদ্দিন',
          samityId: const Value('sm-1'),
          samityCode: const Value('S-01'),
          samityNameBn: const Value('পাড়া ১'),
          samityNameEn: const Value('Para 1'),
        ));
  }

  Future<void> pump(WidgetTester t, {String lang = 'bn', bool dark = false, double scale = 1.0, bool allowed = true, bool noSamity = false}) async {
    final row = await t.runAsync(() => (db.select(db.customers)..where((c) => c.serverId.equals('c-1'))).getSingle());
    final customer = Customer(noSamity ? row!.copyWith(samityId: const Value(null)) : row!);
    container = ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);
    addTearDown(container.dispose);
    container.read(accessProvider.notifier).set(permissions: allowed ? [Perm.samityView] : const [], flags: const {});
    // Keep the samity stream alive so the chip sees its list.
    container.listen(samitiesProvider, (_, _) {});
    await t.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: Locale(lang),
        theme: dark ? AppTheme.dark() : AppTheme.light(),
        localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (c, w) => MediaQuery(data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)), child: w!),
        home: Scaffold(body: Column(children: [const SamityFilterChip(), SamityLine(customer: customer)])),
      ),
    ));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    await t.pump(const Duration(milliseconds: 100));
  }

  for (final (lang, dark, scale, line, chip) in [
    ('bn', false, 1.0, 'S-01 · পাড়া ১', 'সমিতি'),
    ('en', true, 1.3, 'S-01 · Para 1', 'Samity'),
    ('bn', true, 1.3, 'S-01 · পাড়া ১', 'সমিতি'),
  ]) {
    testWidgets('$lang ${dark ? 'dark' : 'light'} x$scale: the member line and the chip show; nothing overflows', (t) async {
      await t.runAsync(() => seed(2));
      await pump(t, lang: lang, dark: dark, scale: scale);
      expect(find.text(line), findsOneWidget);
      expect(find.text(chip), findsOneWidget);
      expect(tester(t), isNull, reason: 'no layout exception');
    });
  }

  testWidgets('one samity only: no filter chip, the member line still shows', (t) async {
    await t.runAsync(() => seed(1));
    await pump(t);
    expect(find.byKey(const Key('samity-filter-chip')), findsNothing, reason: 'one samity: nothing to choose');
    expect(find.text('S-01 · পাড়া ১'), findsOneWidget);
  });

  testWidgets('without mf.samity.view neither the line nor the chip show', (t) async {
    await t.runAsync(() => seed(2));
    await pump(t, allowed: false);
    expect(find.text('S-01 · পাড়া ১'), findsNothing);
    expect(find.byKey(const Key('samity-filter-chip')), findsNothing);
  });

  testWidgets('a member without a samity shows no line', (t) async {
    await t.runAsync(() => seed(2));
    await pump(t, noSamity: true);
    expect(find.byKey(const Key('samity-line')), findsNothing);
    expect(find.byKey(const Key('samity-filter-chip')), findsOneWidget);
  });

  testWidgets('the picker offers every samity (a closed one marked), several can be picked, "all" clears, the chip counts', (t) async {
    await t.runAsync(() => seed(3));
    await pump(t, lang: 'en');
    await t.tap(find.byKey(const Key('samity-filter-chip')));
    await t.pumpAndSettle();
    expect(find.text('Choose samity'), findsOneWidget);
    expect(find.text('S-03 · Para 3'), findsOneWidget);
    expect(find.text('Closed'), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('samity-pick-sm-1')));
    await t.tap(find.byKey(const ValueKey('samity-pick-sm-2')));
    await t.pump();
    expect(container.read(customerSamityFilterProvider), {'sm-1', 'sm-2'});
    await t.tap(find.text('Done'));
    await t.pumpAndSettle();
    expect(find.text('Samity (2)'), findsOneWidget);
    await t.tap(find.byKey(const Key('samity-filter-chip')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('samity-pick-all')));
    await t.pump();
    expect(container.read(customerSamityFilterProvider), isEmpty);
  });

  testWidgets('a picked samity that left the scope drops out by itself, so it never hides every member', (t) async {
    await t.runAsync(() => seed(2));
    await pump(t);
    container.read(customerSamityFilterProvider.notifier).state = {'sm-2', 'sm-9'};
    await t.pump();
    expect(container.read(effectiveSamityFilterProvider), {'sm-2'});
    await t.runAsync(() => SamityPullHandler().delete(db, 'sm-2', reason: 'scope'));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    await t.pump();
    expect(container.read(effectiveSamityFilterProvider), isEmpty);
  });
}

Object? tester(WidgetTester t) => t.takeException();

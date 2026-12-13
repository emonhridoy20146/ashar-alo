import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/collections/collections.dart';
import 'package:ashar_alo/features/collections/src/application/record_collection.dart';
import 'package:ashar_alo/features/customers/customers.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// FR-MF-320, 322…324: the Ledger tab and its books, from the phone's own data, offline too.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 8}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Future<Harness> open(WidgetTester t, {Future<void> Function(Harness h)? setup}) async {
    final h = Harness();
    await t.runAsync(() async {
      await h.signIn();
      if (setup != null) await setup(h);
    });
    t.view.physicalSize = const Size(412, 892) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    return h;
  }

  Future<void> collectOffline(Harness h, String id, int poisha) async {
    h.api.offline = true;
    final c = (await h.read(customerRepositoryProvider).getOne(id))!;
    await h.read(recordCollectionProvider).call(CollectionInput(customerId: c.id, customerName: c.row.nameBn, customerCode: c.code, amountPoisha: poisha, method: PaymentMethod.cash, outstandingPoisha: c.outstanding));
  }

  testWidgets('Ledger tab: the day total and an unsent receipt marked as only on the phone; tap opens the receipt', (t) async {
    final h = await open(t, setup: (h) => collectOffline(h, 'c-1002', 50000));
    await t.tap(find.text('খাতা').last);
    await settle(t);
    expect(find.descendant(of: find.byKey(const Key('khata-total')), matching: find.textContaining('500')), findsOneWidget);
    expect(find.text('ফোনে আছে · সিঙ্ক হয়নি'), findsOneWidget);
    expect(find.text('সার্ভারে জমা হয়েছে'), findsNothing);
    final db = h.read(databaseProvider);
    final id = (await t.runAsync(() => db.select(db.collections).get()))!.single.clientId;
    await t.tap(find.byKey(ValueKey('khata-receipt-$id')));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/receipt/$id');
    expect(t.takeException(), isNull);
  });

  testWidgets('collection sheet: members grouped by samity, today counted from the phone, Collect opens the flow', (t) async {
    final h = await open(t, setup: (h) async {
      final db = h.read(databaseProvider);
      // Two members in one samity, both due today; one pays.
      for (final id in ['c-1001', 'c-1002']) {
        await (db.update(db.customers)..where((c) => c.serverId.equals(id))).write(const CustomersCompanion(
          samityId: Value('sm-1'),
          samityCode: Value('S-01'),
          samityNameBn: Value('উত্তর পাড়া'),
          dueToday: Value(true),
          installmentPoisha: Value(50000),
        ));
      }
      await collectOffline(h, 'c-1001', 50000);
    });
    h.read(routerProvider).go('/khata');
    await settle(t);
    await t.scrollUntilVisible(find.byKey(const ValueKey('khata-own-sheet')), 200, scrollable: find.byType(Scrollable).first);
    await t.tap(find.byKey(const ValueKey('khata-own-sheet')));
    await settle(t);
    final row = find.byKey(const ValueKey('khata-samity-sm-1'));
    expect(row, findsOneWidget);
    expect(find.descendant(of: row, matching: find.text('S-01 · উত্তর পাড়া')), findsOneWidget);
    expect(find.descendant(of: row, matching: find.textContaining('1/2')), findsOneWidget);
    // The demo branch has four more samities now; the members without one come last.
    await t.scrollUntilVisible(find.byKey(const ValueKey('khata-samity-none')), 200, scrollable: find.byType(Scrollable).first);
    expect(find.byKey(const ValueKey('khata-samity-none')), findsOneWidget);
    await t.scrollUntilVisible(row, -200, scrollable: find.byType(Scrollable).first);

    await t.tap(row);
    await settle(t);
    expect(find.byKey(const ValueKey('khata-member-c-1001')), findsOneWidget);
    expect(find.byKey(const ValueKey('khata-member-c-1002')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const ValueKey('khata-member-c-1001')), matching: find.textContaining('আজ দিয়েছেন')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const ValueKey('khata-member-c-1002')), matching: find.text('আজ দেয়')), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('khata-collect-c-1002')));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/collect/c-1002');
    expect(t.takeException(), isNull);
  });

  testWidgets('arrears list: late members by bucket, hardest first; a row opens the member', (t) async {
    final h = await open(t, setup: (h) async {
      final db = h.read(databaseProvider);
      await db.update(db.customers).write(const CustomersCompanion(daysOverdue: Value(0), overduePoisha: Value(0), payState: Value('onTrack')));
      await (db.update(db.customers)..where((c) => c.serverId.equals('c-1001'))).write(const CustomersCompanion(daysOverdue: Value(5), overduePoisha: Value(50000)));
      await (db.update(db.customers)..where((c) => c.serverId.equals('c-1002'))).write(const CustomersCompanion(daysOverdue: Value(120), overduePoisha: Value(300000)));
    });
    h.read(routerProvider).go('/khata/arrears');
    await settle(t);
    final late = t.getTopLeft(find.byKey(const ValueKey('khata-arrears-c-1002'))).dy;
    final recent = t.getTopLeft(find.byKey(const ValueKey('khata-arrears-c-1001'))).dy;
    expect(late, lessThan(recent));
    expect(find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith('khata-arrears-')), findsNWidgets(2));
    await t.tap(find.byKey(const ValueKey('khata-arrears-c-1002')));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/customers/c-1002');
  });

  testWidgets('arrears list: nobody late says so', (t) async {
    final h = await open(t, setup: (h) async {
      final db = h.read(databaseProvider);
      await db.update(db.customers).write(const CustomersCompanion(daysOverdue: Value(0), overduePoisha: Value(0), payState: Value('onTrack')));
    });
    h.read(routerProvider).go('/khata/arrears');
    await settle(t);
    expect(find.text('কারও কিস্তি বকেয়া নেই'), findsOneWidget);
  });

  testWidgets('planner: Bangla digits are read, the result is advisory and nothing is queued', (t) async {
    final h = await open(t);
    h.read(routerProvider).go('/khata/planner');
    await settle(t);
    expect(find.byKey(const Key('planner-empty')), findsOneWidget);
    expect(find.textContaining('সুদ বা সার্ভিস চার্জ ধরা হয়নি'), findsOneWidget);
    await t.enterText(find.byKey(const Key('planner-amount')), '১২০০০');
    await t.enterText(find.byKey(const Key('planner-count')), '12');
    await settle(t, rounds: 2);
    expect(find.descendant(of: find.byKey(const Key('planner-each')), matching: find.textContaining('1,000')), findsOneWidget);
    expect((await t.runAsync(() => h.read(outboxReaderProvider).unsyncedCount()))!, 0);
    expect(t.takeException(), isNull);
  });

  testWidgets('statement (FR-MF-326): opens from the member page, shows the loan, keeps unsynced money apart, no phone number', (t) async {
    final h = await open(t, setup: (h) => collectOffline(h, 'c-1002', 50000));
    h.read(routerProvider).go('/customers/c-1002');
    await settle(t);
    final action = find.text('হিসাব বিবরণী');
    if (action.evaluate().isEmpty) {
      // Behind "more" when the bar is full.
      await t.tap(find.text('আরও').last);
      await settle(t);
    }
    await t.tap(find.text('হিসাব বিবরণী').last);
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/khata/statement/c-1002');
    expect(find.textContaining('GLC-'), findsWidgets);
    expect(find.byKey(const Key('statement-unsynced')), findsOneWidget);
    expect(find.byKey(const Key('statement-share')), findsOneWidget);
    final db = h.read(databaseProvider);
    final c = (await t.runAsync(() => (db.select(db.customers)..where((x) => x.serverId.equals('c-1002'))).getSingle()))!;
    for (final phone in RegExp(r'01\d{9}').allMatches(c.phonesJson).map((m) => m.group(0)!)) {
      expect(find.textContaining(phone), findsNothing, reason: 'no phone number on the statement');
    }
    expect(t.takeException(), isNull);
  });
}

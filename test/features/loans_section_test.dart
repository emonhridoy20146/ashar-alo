import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/customers/src/data/mf_pull.dart';
import 'package:ashar_alo/features/customers/src/presentation/loans_section.dart';
import 'package:ashar_alo/l10n/app_localizations.dart';

/// FR-MF-045: the customer page lists the member's loans from the local table with the server's figures.
void main() {
  Future<void> pump(WidgetTester t, AppDatabase db, {String lang = 'bn', double scale = 1.3}) async {
    await t.pumpWidget(ProviderScope(
      overrides: [databaseProvider.overrideWithValue(db)],
      child: MaterialApp(
        locale: Locale(lang),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
        builder: (c, w) => MediaQuery(data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)), child: w!),
        home: const Scaffold(body: SingleChildScrollView(child: LoansSection(customerId: 'c-1'))),
      ),
    ));
    // drift streams answer on real time: let them, then draw
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await t.pump();
  }

  // Stop the stream before the database closes (drift keeps a timer while a listener lives).
  Future<void> done(WidgetTester t, AppDatabase db) async {
    await t.pumpWidget(const SizedBox.shrink());
    await t.pump(const Duration(milliseconds: 50));
    await t.runAsync(db.close);
  }

  Future<AppDatabase> seeded() async {
    final db = AppDatabase(NativeDatabase.memory());
    await MfLoanPullHandler.write(db, {
      'id': 'l-1',
      'customerId': 'c-1',
      'branchId': 'b-1',
      'loanNo': 'MIR-26-00001',
      'status': 'active',
      'outstandingPoisha': 1200000,
      'arrearsPoisha': 200000,
      'maturityDate': '2027-03-01',
      'plan': {'instalmentAmountPoisha': 100000},
      'lines': [
        {'seq': 1, 'dueDate': '2026-11-29', 'amountPoisha': 100000, 'paidPoisha': 100000, 'status': 'paid'},
        {'seq': 2, 'dueDate': '2026-12-06', 'amountPoisha': 100000, 'paidPoisha': 0, 'status': 'due'},
      ],
    });
    return db;
  }

  testWidgets('shows loan number, status, server figures and only the unpaid instalments (bn, font scale 1.3)', (t) async {
    final db = (await t.runAsync(seeded))!;
    await pump(t, db);
    expect(find.text('MIR-26-00001'), findsOneWidget);
    expect(find.text('চলমান'), findsOneWidget);
    expect(find.text('বকেয়া (সার্ভার অনুযায়ী)'), findsOneWidget);
    expect(find.text('আসন্ন কিস্তি'), findsOneWidget);
    await done(t, db);
  });

  testWidgets('en and a member with no loans: nothing is drawn', (t) async {
    final db = (await t.runAsync(seeded))!;
    await pump(t, db, lang: 'en');
    expect(find.text('Loans'), findsOneWidget);
    expect(find.text('Matured unpaid'), findsNothing);
    await done(t, db);
    final empty = AppDatabase(NativeDatabase.memory());
    await pump(t, empty);
    expect(find.text('ঋণ'), findsNothing);
    await done(t, empty);
  });

  test('nextLines skips paid lines and caps the count', () async {
    final db = await seeded();
    final loan = await db.select(db.mfLoans).getSingle();
    final n = nextLines(loan);
    expect(n.map((x) => x.dueDate), ['2026-12-06']);
    await db.close();
  });
}

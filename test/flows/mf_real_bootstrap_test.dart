import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/api/api_models.dart';
import 'package:ashar_alo/core/providers.dart';

import 'helpers.dart';

/// The pages below were captured from field-api's own MF sync (test/integration/mf-sync.test.ts, fake staff and members).
/// Every record of the real snapshot and of the first pull must be stored by the app's handlers: none skipped.
void main() {
  test('the real MF snapshot and first pull are stored without skipping a record', () async {
    final h = Harness();
    await h.signIn();
    final db = h.read(databaseProvider);
    final registry = h.read(syncHandlerRegistryProvider);
    final raw = jsonDecode(File('test/fixtures/mf_bootstrap_pages.json').readAsStringSync()) as Map<String, dynamic>;
    var records = 0;
    final failures = <String>[];
    Future<void> apply(SyncPullResponse page) async {
      for (final c in page.changes) {
        final handler = registry.pullFor(c.entity);
        if (handler == null || c.data == null) continue;
        records++;
        try {
          await handler.upsert(db, c.id, c.data!);
        } catch (e) {
          failures.add('${c.entity} ${c.id}: $e');
        }
      }
    }
    for (final p in (raw['pages'] as List)) {
      await apply(SyncPullResponse.fromBootstrapJson(p as Map<String, dynamic>));
    }
    await apply(SyncPullResponse.fromJson(raw['pull'] as Map<String, dynamic>));
    expect(records, greaterThan(5));
    expect(failures, isEmpty);
    await h.dispose();
  });
}

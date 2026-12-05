import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_models.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/sync/sync_handlers.dart';

/// Samities (clusters of members under a branch, FR-MF-230, contract 1.77.0, ADR-MF-017).
///
/// The server decides which samities a user works with (their scope); the app only shows what arrives. A samity
/// that leaves the scope comes as a tombstone (`reason: scope`) and is deleted here. The payload is
/// `{id, branchId, code, name:{bn,en?}, note?, active}`; nothing in it is money or personal data.
class SamityPullHandler implements PullHandler {
  @override
  String get entity => 'samity';

  @override
  Future<void> upsert(AppDatabase db, String id, Json d) async {
    final name = I18nText.fromJson(d['name']);
    await db.into(db.samities).insertOnConflictUpdate(SamitiesCompanion(
          id: Value(id),
          branchId: Value((d['branchId'] as String?) ?? ''),
          code: Value((d['code'] as String?) ?? id),
          nameBn: Value(name.bn),
          nameEn: Value(name.en),
          note: Value(d['note'] as String?),
          active: Value((d['active'] as bool?) ?? true),
          version: Value((d['version'] as num?)?.toInt() ?? 0),
          updatedAt: Value(d['updatedAt'] == null ? null : DateTime.parse(d['updatedAt'] as String).toUtc()),
        ));
  }

  /// A samity out of the user's scope (or removed). Only the cluster list goes: the members keep the copy of the
  /// code and name they came with until the server re-sends or removes them, and no unsynced work (outbox,
  /// collections, media) points at this table (CLAUDE.md §2.4).
  @override
  Future<void> delete(AppDatabase db, String id, {String? reason}) => (db.delete(db.samities)..where((t) => t.id.equals(id))).go();
}

/// A samity on the phone.
class Samity {
  const Samity(this.row);
  final SamityRow row;

  String get id => row.id;
  String get code => row.code;
  String? get branchId => row.branchId;
  bool get active => row.active;
  String? get note => row.note;

  String nameOf(String lang) => lang == 'en' ? (row.nameEn ?? row.nameBn) : row.nameBn;

  /// "কোড · নাম" as shown on chips and lines.
  String label(String lang) => samityLabel(code: row.code, name: nameOf(lang)) ?? row.id;
}

/// "কোড · নাম"; one part alone when the other is blank; null when both are.
String? samityLabel({String? code, String? name}) {
  final parts = [for (final s in [code, name]) if (s != null && s.trim().isNotEmpty) s.trim()];
  return parts.isEmpty ? null : parts.join(' · ');
}

/// The user's samities (the server already limited them to the scope), by code. Inactive ones are included so a
/// member of one still finds it in the filter; the filter sheet marks them.
final samitiesProvider = StreamProvider<List<Samity>>((ref) {
  final db = ref.watch(databaseProvider);
  final q = db.select(db.samities)..orderBy([(t) => OrderingTerm.asc(t.code)]);
  return q.watch().map((rows) => [for (final r in rows) Samity(r)]);
});

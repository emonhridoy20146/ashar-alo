import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/features/places/src/places_data.dart';

/// FR-MF-043: places arrive from the MF server and are kept apart from unsent work.
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Map<String, dynamic> dto(String id, {String? clientId, String name = 'মসজিদ', String by = 'u-1'}) => {
        'id': id,
        'clientId': ?clientId,
        'name': name,
        'icon': 'mosque',
        'source': 'mf',
        'location': {'lat': 22.16, 'lng': 90.42},
        'version': 1,
        'createdBy': by,
        'updatedAt': '2026-12-04T04:00:00Z',
      };

  test('a place from the server is saved with its owner id (a string, as the MF contract sends it)', () async {
    await PlacePullHandler().upsert(db, 'p-1', dto('p-1', clientId: 'k-0', by: 'u-9'));
    final row = await (db.select(db.mapPlaces)..where((t) => t.serverId.equals('p-1'))).getSingle();
    expect([row.name, row.icon, row.createdById, row.lat, row.lng], ['মসজিদ', 'mosque', 'u-9', 22.16, 90.42]);
    expect(MapPlace(row).isMine('u-1'), isFalse);
    expect(MapPlace(row).isMine('u-9'), isTrue);
  });

  test('my own place made offline is matched by its clientId on the first pull and keeps its local id', () async {
    await db.into(db.mapPlaces).insert(MapPlacesCompanion.insert(
          localId: 'k-1',
          clientId: const Value('k-1'),
          name: 'ফার্মেসি',
          icon: 'hospital',
          lat: 22.1,
          lng: 90.4,
          createState: const Value('queued'),
          createMutationId: const Value('k-1'),
        ));
    await PlacePullHandler().upsert(db, 'p-2', dto('p-2', clientId: 'k-1', name: 'ফার্মেসি'));
    final rows = await db.select(db.mapPlaces).get();
    expect(rows, hasLength(1));
    expect([rows.single.localId, rows.single.serverId, rows.single.createState], ['k-1', 'p-2', 'synced']);
  });

  test('an unsent edit of mine wins over the server words; an office removal never drops unsent work', () async {
    await db.into(db.mapPlaces).insert(MapPlacesCompanion.insert(
          localId: 'p-3',
          serverId: const Value('p-3'),
          name: 'নতুন নাম',
          icon: 'shop',
          lat: 22.1,
          lng: 90.4,
          editState: const Value('queued'),
          editMutationId: const Value('m-1'),
        ));
    await PlacePullHandler().upsert(db, 'p-3', dto('p-3', name: 'পুরনো নাম'));
    expect((await db.select(db.mapPlaces).getSingle()).name, 'নতুন নাম');
    await PlacePullHandler().delete(db, 'p-3');
    expect(await db.select(db.mapPlaces).get(), hasLength(1));
  });
}

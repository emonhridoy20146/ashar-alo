import 'dart:convert';

import 'package:ashar_alo/app/bootstrap.dart';
import 'package:ashar_alo/core/api/fake/fake_field_api.dart';
import 'package:ashar_alo/core/map/map_tiles.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

/// FR-MF-325 (contract 1.104.0): once signed in, the app asks `GET /mf/maps/config?client=app`, draws the office's
/// map and keeps it for offline starts; an older field-api (404) or no network keeps what the phone had, silently;
/// the older app-config tileProvider never replaces the server's answer.
void main() {
  final barikoi = <String, dynamic>{
    ...FakeFieldApi.demoMapConfig,
    'configuredProvider': 'barikoi',
    'provider': 'barikoi',
    'tileUrl': 'https://map.barikoi.example/tiles/{z}/{x}/{y}.png?key=public',
    'attribution': '© Barikoi',
    'offline': {
      'allowed': true,
      'maxAreaKm2': 25,
      'maxZoom': 16,
      'downloadUrl': 'https://map.barikoi.example/tiles/{z}/{x}/{y}.png?key=public',
      'maxTiles': 2000,
      'maxRequestsPerSecond': 2,
      'refreshDays': 30,
    },
  };

  test('signed in: the office map is asked once, drawn, stored; app-config does not replace it', () async {
    final h = Harness();
    h.api.mapConfigAnswer = barikoi;
    await h.signIn();
    expect(h.api.requestLog.where((r) => r == 'GET /maps/config').length, 1);
    final map = h.read(mapProviderConfigProvider);
    expect(map.kind, MapProviderKind.barikoi);
    expect(map.fromServer, isTrue);
    expect(map.canSaveOffline, isTrue);
    final stored = MapProviderConfig.fromStored(await h.read(databaseProvider).kvGet(MapProviderConfig.storeKey));
    expect(stored, map, reason: 'kept for an offline start');
    await loadAppConfig(h.container);
    expect(h.read(mapProviderConfigProvider), map, reason: 'the older tileProvider never replaces the server answer');
    // Throttled: another sync does not ask again within the refresh window.
    await h.read(syncEngineProvider).syncNow();
    await h.read(syncEngineProvider).idle;
    expect(h.api.requestLog.where((r) => r == 'GET /maps/config').length, 1);
    h.container.dispose();
  });

  test('an older field-api (404): nothing breaks, the stored choice and app-config tileProvider stay in use', () async {
    final h = Harness();
    h.api.mapConfigAnswer = null;
    final kept = MapProviderConfig.fromMapConfig(barikoi);
    await h.read(databaseProvider).kvSet(MapProviderConfig.storeKey, jsonEncode(kept.toJson()));
    h.read(mapProviderConfigProvider.notifier).state = kept;
    await h.signIn();
    expect(h.api.requestLog, contains('GET /maps/config'));
    expect(h.read(mapProviderConfigProvider), kept, reason: 'a 404 keeps what the phone had');

    final fresh = Harness();
    fresh.api.mapConfigAnswer = null;
    await fresh.signIn();
    await loadAppConfig(fresh.container);
    final map = fresh.read(mapProviderConfigProvider);
    expect(map.fromServer, isFalse);
    expect(map.urlTemplate, osmUrlTemplate, reason: 'app-config tileProvider (OSM in the demo) still applies');
    expect(map.canSaveOffline, isFalse);
    h.container.dispose();
    fresh.container.dispose();
  });
}

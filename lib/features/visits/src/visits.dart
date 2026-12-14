import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../auth/auth.dart' show sessionProvider;
import '../../../core/location/geofence.dart';
import '../../../core/ui/far_confirm.dart';
import '../../../core/api/api_models.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/colleague_activity.dart';
import '../../../core/location/action_location.dart';
import '../../../core/location/location_engine.dart';
import '../../../core/media/media.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/sync/outbox.dart';
import '../../../core/sync/sync_handlers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/busy.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/paper.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart';

/// The outcomes a visit can be saved with. The Howlader "wants to return a product" outcome is not offered (owner
/// 2026-12-14: no returned products in Ashar Alo); a visit already saved with it still reads in history below.
const visitOutcomes = ['paid', 'partial_paid', 'promised', 'not_home', 'refused', 'shifted_address', 'customer_dead', 'runaway', 'other'];

String outcomeLabel(AppLocalizations l, String o) => switch (o) {
      'paid' => l.visitOutcomePaid,
      'partial_paid' => l.visitOutcomePartial,
      'promised' => l.visitOutcomePromised,
      'not_home' => l.visitOutcomeNotHome,
      'refused' => l.visitOutcomeRefused,
      'shifted_address' => l.visitOutcomeShifted,
      'customer_dead' => l.visitOutcomeDead,
      'runaway' => l.visitOutcomeRunaway,
      // Only for visits saved before 2026-12-14 (no longer offered).
      'product_returned_request' => l.visitOutcomeReturn,
      'other' => l.visitOutcomeOther,
      // Contract: a value this app does not know yet is shown as its code.
      _ => o,
    };

IconData outcomeIcon(String o) => switch (o) {
      'paid' => AloIcons.task_alt_rounded,
      'partial_paid' => AloIcons.timelapse_rounded,
      'promised' => AloIcons.handshake_rounded,
      'not_home' => AloIcons.door_front_door_rounded,
      'refused' => AloIcons.block_rounded,
      'shifted_address' => AloIcons.moving_rounded,
      'customer_dead' => AloIcons.sentiment_very_dissatisfied_rounded,
      'runaway' => AloIcons.directions_run_rounded,
      'product_returned_request' => AloIcons.assignment_return_rounded,
      _ => AloIcons.more_horiz_rounded,
    };

class VisitPushHandler extends PushResultHandler {
  @override
  Set<String> get mutationTypes => const {'visit', 'visit_checkout'};
  @override
  Future<void> onResult(AppDatabase db, OutboxRow m, SyncPushResult r) async {
    if (m.entity != 'visit' || m.op != 'create') return;
    await (db.update(db.visits)..where((t) => t.clientId.equals(m.mutationId))).write(
      VisitsCompanion(serverId: Value(r.entityId), syncState: Value(r.result == 'rejected' ? 'failed' : 'synced')),
    );
  }
}

/// Pull: visits by others on my customers (last 5) and server copies of mine.
class VisitPullHandler implements PullHandler {
  @override
  String get entity => 'visit';
  @override
  Future<void> upsert(AppDatabase db, String id, Json d) async {
    final clientId = (d['clientId'] as String?) ?? id;
    final geo = (d['geo'] as Json?) ?? const {};
    // 1.9.0: coWork is null for a single visit, and also when the server
    // could not confirm the claim (flag cowork_invalid) — then it is single.
    final coWork = d['coWork'] as Json?;
    // A colleague's visit (FR-M-057): kept apart so my own counts stay mine; a joint visit I took part in is mine too.
    final me = await savedUserId(db);
    final userRef = d['user'] is Json ? d['user'] as Json : null; // MF contract: a user ref; older shape userId/userName
    final staffId = (userRef?['id'] ?? d['userId']) as String?;
    final partners = ((coWork?['participantIds'] as List?) ?? const []).cast<String>();
    if (isColleague(me: me, staffId: staffId) && !partners.contains(me)) {
      await upsertColleagueActivity(
        db,
        kind: 'visit',
        serverId: id,
        customerId: d['customerId'] as String,
        staffId: staffId!,
        staffName: (d['userName'] as String?) ?? (userRef?['name'] is Json ? ((userRef!['name'] as Json)['bn'] ?? '') as String : ''),
        at: DateTime.parse(d['checkInAt'] as String).toUtc(),
        outcome: (d['outcome'] as String?) ?? 'other',
      );
      return;
    }
    await db.into(db.visits).insertOnConflictUpdate(VisitsCompanion.insert(
          clientId: clientId,
          serverId: Value(id),
          customerId: d['customerId'] as String,
          checkInAt: DateTime.parse(d['checkInAt'] as String).toUtc(),
          outcome: (d['outcome'] as String?) ?? 'other',
          lat: Value((geo['lat'] as num?)?.toDouble()),
          lng: Value((geo['lng'] as num?)?.toDouble()),
          distanceToPinM: Value((d['distanceToPinM'] as num?)?.toInt()),
          syncState: const Value('synced'),
          userId: Value(staffId),
          coWorkSessionId: Value(coWork?['sessionId'] as String?),
          coWorkParticipantIdsJson: Value(coWork == null ? null : jsonEncode(coWork['participantIds'] ?? const [])),
        ));
  }

  @override
  Future<void> delete(AppDatabase db, String id, {String? reason}) => deleteColleagueActivity(db, 'visit', id);
}

/// Media hook: once photos are confirmed, link them to the visit.
Future<void> linkVisitPhotos(OutboxWriter outbox, AppDatabase db, String visitClientId, List<String> mediaIds) async {
  await (db.update(db.visits)..where((t) => t.clientId.equals(visitClientId))).write(VisitsCompanion(photoMediaClientIdsJson: Value(jsonEncode(mediaIds))));
  await outbox.enqueue(
    mutationId: const Uuid().v7(),
    entity: 'visit',
    op: 'update',
    dependsOn: [visitClientId],
    payload: {'clientId': visitClientId, 'photoMediaIds': mediaIds},
  );
}

/// Saves a visit offline (FR-MF-100). Joint visits (co-work) do not exist in Ashar Alo.
Future<String> recordVisit(WidgetRef ref, {required Customer customer, required String outcome, required GeoFix? fix, Uint8List? photo, String? note}) =>
    ref.read(visitServiceProvider).record(customer: customer, outcome: outcome, fix: fix, photo: photo, note: note);

class VisitService {
  VisitService(this._ref);
  final Ref _ref;

  Future<String> record({required Customer customer, required String outcome, required GeoFix? fix, Uint8List? photo, String? note}) async {
    final ref = _ref;
    final db = ref.read(databaseProvider);
    final clock = ref.read(clockProvider);
    final id = const Uuid().v7();
    final at = clock.nowUtc();
    final dist = fix != null && customer.hasPin ? distanceMeters(fix.lat, fix.lng, customer.row.lat!, customer.row.lng!) : null;
    await db.transaction(() async {
      await db.into(db.visits).insert(VisitsCompanion.insert(
            clientId: id,
            customerId: customer.id,
            checkInAt: at,
            outcome: outcome,
            lat: Value(fix?.lat),
            lng: Value(fix?.lng),
            accuracyM: Value(fix?.accuracyM),
            mock: Value(fix?.mock ?? false),
            distanceToPinM: Value(dist),
            note: Value(note),
          ));
      await ref.read(outboxWriterProvider).enqueue(mutationId: id, entity: 'visit', payload: {
        'clientId': id,
        'customerId': customer.id,
        'checkInAt': at.toIso8601String(),
        'deviceTime': clock.deviceNowUtc().toIso8601String(),
        'outcome': outcome,
        ...geoFields(fix, ref.read(locationEngineProvider).lastFailureReason),
        'source': 'manual',
      });
      await ref.read(customerRepositoryProvider).applyLocalVisit(customer.id, at);
    });
    if (photo != null) {
      final user = await ref.read(secureStoreProvider).read('session_user');
      final code = user == null ? '' : ((jsonDecode(user) as Map)['employeeCode'] ?? '').toString();
      final f = ref.read(fmtProvider);
      final wm = '${f.dateTime(at).replaceAll(RegExp('[^\\x00-\\x7F]'), '')} ${clock.businessDate()} $code ${fix == null ? '' : '${fix.lat.toStringAsFixed(5)},${fix.lng.toStringAsFixed(5)}'}';
      final processed = await processPhoto(photo, watermark: wm.trim());
      await ref.read(mediaServiceProvider).enqueue(photo: processed, kind: 'visit_photo', ownerEntity: 'visit', ownerClientId: id, fix: fix);
    }
    if (note != null && note.trim().isNotEmpty) {
      // Note is its own entity, depending on the visit.
      final nid = const Uuid().v7();
      await db.transaction(() async {
        await db.into(db.notes).insert(NotesCompanion.insert(clientId: nid, customerId: customer.id, body: note.trim(), createdAt: at));
        await ref.read(outboxWriterProvider).enqueue(
          mutationId: nid,
          entity: 'note',
          dependsOn: [id],
          payload: {'clientId': nid, 'customerId': customer.id, 'text': note.trim(), 'category': 'general', 'visitClientId': id},
        );
      });
    }
    unawaited(ref.read(syncEngineProvider).kick(reason: 'visit'));
    return id;
  }
}

final visitServiceProvider = Provider<VisitService>(VisitService.new);

final visitsForCustomerProvider = StreamProvider.family<List<VisitRow>, String>((ref, id) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.visits)..where((t) => t.customerId.equals(id))..orderBy([(t) => OrderingTerm.desc(t.checkInAt)])).watch();
});

/// My visits today, split single / co-work (FR-CW-005): visits I recorded,
/// plus partners' joint visits I took part in. Others' visits on my
/// customers do not count.
typedef VisitSplit = ({int solo, int coWork});

VisitSplit splitVisits(Iterable<VisitRow> rows, {required String? me}) {
  var solo = 0, joint = 0;
  for (final v in rows) {
    final mine = v.userId == null || v.userId == me;
    if (mine) {
      v.coWorkSessionId != null ? joint++ : solo++;
    } else if (v.coWorkSessionId != null && me != null && _ids(v.coWorkParticipantIdsJson).contains(me)) {
      joint++;
    }
  }
  return (solo: solo, coWork: joint);
}

List<String> _ids(String? json) => json == null ? const [] : (jsonDecode(json) as List).cast<String>();

/// Visits already on this phone for the customer since [dayStartUtc]: how many, and the latest check-in; null when none.
({int count, DateTime checkInAt})? sameDayVisits(List<VisitRow> rows, DateTime dayStartUtc) {
  final today = rows.where((v) => !v.checkInAt.isBefore(dayStartUtc)).toList();
  if (today.isEmpty) return null;
  final last = today.map((v) => v.checkInAt).reduce((a, b) => a.isAfter(b) ? a : b);
  return (count: today.length, checkInAt: last);
}

final todayVisitSplitProvider = StreamProvider<VisitSplit>((ref) {
  final db = ref.watch(databaseProvider);
  final me = ref.watch(sessionProvider).user?.id;
  final start = parseBusinessDateUtcStart(ref.watch(clockProvider).businessDate());
  return (db.select(db.visits)..where((t) => t.checkInAt.isBiggerOrEqualValue(start) & t.userName.isNull())).watch().map((rows) => splitVisits(rows, me: me));
});

final todayVisitCountProvider = Provider<AsyncValue<int>>((ref) => ref.watch(todayVisitSplitProvider).whenData((s) => s.solo + s.coWork));

/// Visit credit for targets (FR-CW-005): solo + joint × `cowork.visitCredit`
/// (0–1, default 1). Worked out on the phone so the Today card works
/// offline; the server's figure is the official one.
double visitCredit(VisitSplit s, num? weight) => s.solo + s.coWork * ((weight ?? 1).clamp(0, 1)).toDouble();

final todayVisitCreditProvider = Provider<double>((ref) {
  final s = ref.watch(todayVisitSplitProvider).value ?? (solo: 0, coWork: 0);
  return visitCredit(s, ref.watch(serverSettingsProvider)['cowork.visitCredit'] as num?);
});

DateTime parseBusinessDateUtcStart(String ymd) {
  final p = ymd.split('-').map(int.parse).toList();
  return DateTime.utc(p[0], p[1], p[2]).subtract(const Duration(hours: 6));
}

/// Visit check-in (design guide §5.5).
class VisitScreen extends ConsumerStatefulWidget {
  const VisitScreen({super.key, required this.customerId});
  final String customerId;
  @override
  ConsumerState<VisitScreen> createState() => _VisitScreenState();
}

class _VisitScreenState extends ConsumerState<VisitScreen> {
  String? _outcome;
  Uint8List? _photo;
  final _note = TextEditingController();
  late Future<GeoFix?> _fix = ref.read(locationEngineProvider).currentFix();
  bool _busy = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    final bytes = await ref.read(photoCapturerProvider).capture(context);
    if (bytes != null) setState(() => _photo = bytes);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final c = ref.watch(customerProvider(widget.customerId)).value;
    if (c == null) return Scaffold(appBar: paperAppBar(context), body: const LedgerSkeleton());
    Widget label(String text) => Padding(
          padding: const EdgeInsets.only(bottom: Space.s8),
          child: Row(children: [
            Semantics(header: true, child: Text(text, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant))),
            const SizedBox(width: Space.s12),
            Expanded(child: Container(height: 1, color: cs.outlineVariant)),
          ]),
        );
    return Scaffold(
      appBar: paperAppBar(context),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s24),
        children: [
          // What this page is as the kicker, the member as the title, their number under it.
          PageHead(
            padding: const EdgeInsets.only(top: Space.s4, bottom: Space.s16),
            kicker: l.visitTitle,
            title: c.nameOf(lang),
            below: Text(c.code, style: AppTheme.mono(t.bodySmall!).copyWith(color: cs.onSurfaceVariant)),
          ),
          FutureBuilder<GeoFix?>(
            future: _fix,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return InfoBanner(icon: AloIcons.my_location_rounded, text: l.collectGpsSearching);
              }
              final g = s.data;
              if (g == null) return InfoBanner(icon: AloIcons.location_disabled_rounded, text: l.collectGpsNone, tone: BannerTone.warning);
              if (g.mock) return InfoBanner(icon: AloIcons.gpp_maybe_rounded, text: l.collectGpsMock, tone: BannerTone.danger);
              final d = c.hasPin ? distanceMeters(g.lat, g.lng, c.row.lat!, c.row.lng!) : null;
              final radius = geofenceRadiusM(ref.read(serverSettingsProvider));
              if (d != null && d > radius) return InfoBanner(icon: AloIcons.wrong_location_rounded, text: l.visitFar(f.distance(d)), tone: BannerTone.warning);
              return InfoBanner(icon: AloIcons.gps_fixed_rounded, text: l.collectGpsAccurate(f.num(g.accuracyM.round())), tone: BannerTone.success);
            },
          ),
          // FR-M-035: going back the same day is allowed (customer not home earlier) but said, so a second visit by mistake is noticed.
          if (sameDayVisits(ref.watch(visitsForCustomerProvider(widget.customerId)).value ?? const [], parseBusinessDateUtcStart(ref.watch(clockProvider).businessDate())) case final earlier?) ...[
            const SizedBox(height: Space.s12),
            InfoBanner(icon: AloIcons.event_repeat_rounded, text: l.visitAlreadyToday(f.time(earlier.checkInAt), f.num(earlier.count)), tone: BannerTone.warning),
          ],
          const SizedBox(height: Space.s24),
          label(l.visitOutcome),
          Wrap(spacing: Space.s8, runSpacing: Space.s8, children: [
            for (final o in visitOutcomes)
              ChoiceChip(
                selected: _outcome == o,
                avatar: Icon(outcomeIcon(o), size: 18, color: _outcome == o ? cs.onPrimary : cs.onSurfaceVariant),
                showCheckmark: false,
                label: Text(outcomeLabel(l, o)),
                onSelected: (_) {
                  HapticFeedback.selectionClick();
                  setState(() => _outcome = o);
                },
              ),
          ]),
          const SizedBox(height: Space.s24),
          if (_photo == null)
            // The camera as one quiet row: a tonal pill, and under it the plain rule that it is the camera only.
            FilledButton.tonalIcon(onPressed: _takePhoto, icon: const Icon(AloIcons.photo_camera_rounded), label: Text(l.visitTakePhoto))
          else
            ClipRRect(
              borderRadius: Radii.brLg,
              child: Stack(children: [
                Image.memory(_photo!, height: 200, width: double.infinity, fit: BoxFit.cover),
                Positioned(
                  right: Space.s8,
                  bottom: Space.s8,
                  child: FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget)),
                    onPressed: _takePhoto,
                    icon: const Icon(AloIcons.refresh_rounded),
                    label: Text(l.visitRetake),
                  ),
                ),
              ]),
            ),
          const SizedBox(height: Space.s8),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.only(top: Space.s2), child: Icon(AloIcons.info_outline_rounded, size: 16, color: cs.onSurfaceVariant)),
            const SizedBox(width: Space.s8),
            Expanded(child: Text(l.visitCameraOnly, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
          ]),
          const SizedBox(height: Space.s24),
          label(l.actionNote),
          TextField(controller: _note, maxLines: 3, maxLength: 2000, decoration: InputDecoration(hintText: l.noteHint)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s16),
          child: FilledButton(
            onPressed: _outcome == null || _busy
                ? null
                : () async {
                    setState(() => _busy = true);
                    final fix = await _fix;
                    // FR-M-090: tracking.requireLocationForActions — no visit without a location; a new fix is
                    // looked for after the staff member fixed the cause.
                    if (!context.mounted) return;
                    if (!await allowActionWithFix(context, ref, fix)) {
                      if (mounted) {
                        setState(() {
                          _busy = false;
                          _fix = ref.read(locationEngineProvider).currentFix();
                        });
                      }
                      return;
                    }
                    // FR-M-043: far from the customer's pin → ask once, never block.
                    final far = farFromPinM(fix: fix, pinLat: c.hasPin ? c.row.lat : null, pinLng: c.hasPin ? c.row.lng : null, radiusM: geofenceRadiusM(ref.read(serverSettingsProvider)));
                    if (far != null) {
                      if (!context.mounted) return;
                      if (!await confirmFarFromPin(context, distance: f.distance(far))) {
                        if (mounted) setState(() => _busy = false);
                        return;
                      }
                    }
                    await recordVisit(ref, customer: c, outcome: _outcome!, fix: fix, photo: _photo, note: _note.text);
                    if (!context.mounted) return;
                    showAppSnack(context, l.visitSaved);
                    if (_outcome == 'paid' || _outcome == 'partial_paid') {
                      context.pushReplacement('/collect/${c.id}');
                    } else if (_outcome == 'promised') {
                      context.pop('promise');
                    } else {
                      context.pop();
                    }
                  },
            // FR-M-096: a spinner while the visit waits for the location and is saved.
            child: BusyLabel(busy: _busy, label: l.actionSave),
          ),
        ),
      ),
    );
  }
}

Stream<List<VisitRow>> watchVisitsFor(WidgetRef ref, String customerId) {
  final db = ref.read(databaseProvider);
  return (db.select(db.visits)..where((t) => t.customerId.equals(customerId))..orderBy([(t) => OrderingTerm.desc(t.checkInAt)])).watch();
}


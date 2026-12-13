import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../core/api/api_models.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/colleague_activity.dart';
import '../../../core/format/money.dart';
import '../../../core/location/action_location.dart';
import '../../../core/location/location_engine.dart';
import '../../../core/notifications/reminders.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/sync/sync_handlers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/busy.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart';

/// Who made a promise, as the lists show it (owner request 2026-12-03): "আমি" for my own, else "Name · branch code".
/// [mine] is a promise this phone made; [makerId] the server's `createdBy`. The branch code is [branchCode] (the
/// customer's branch: a field staff member has no staff directory); it is not added twice. Null when nobody is known.
String? promiseMakerLabel(AppLocalizations l, {bool mine = false, String? makerId, String? makerName, String? myId, String? branchCode}) {
  if (mine || (makerId != null && makerId == myId)) return l.promiseByMe;
  final name = makerName?.trim();
  if (name == null || name.isEmpty) return null;
  final code = branchCode?.trim();
  if (code == null || code.isEmpty || name.endsWith(' · $code')) return name;
  return '$name · $code';
}

/// "promised by" for a customer's latest promise (contract 1.64.0: `latest.maker`, never the older open promise),
/// falling back to `createdBy` / `createdByName` from an older server.
String? latestMakerLabel(AppLocalizations l, PromiseCycleLatest? latest, {String? myId, String? customerBranchCode}) => latest == null
    ? null
    : promiseMakerLabel(
        l,
        makerId: latest.maker?.id ?? latest.createdBy,
        makerName: (latest.maker?.name.isNotEmpty ?? false) ? latest.maker!.name : latest.createdByName,
        myId: myId,
        branchCode: latest.maker?.branchCode ?? customerBranchCode,
      );

/// The promise's owner (the customer's assignee then) when someone else made it: "Rakib · BRL01" (1.64.0).
String? latestOwnerLabel(PromiseCycleLatest? latest) {
  final o = latest?.owner, m = latest?.maker;
  if (o == null || o.name.isEmpty || (m != null && o.id == m.id)) return null;
  return o.branchCode == null ? o.name : '${o.name} · ${o.branchCode}';
}

/// Max days ahead a promise may be set (spec default, FR-PRM-001).
const promiseMaxDaysAhead = 30;

/// Stable 31-bit notification id for a promise clientId.
int reminderIdFor(String clientId) => clientId.hashCode & 0x7fffffff;

String? _bn(Object? n) => n is Json ? (n['bn'] ?? n['en']) as String? : n as String?;

class PromisePullHandler implements PullHandler {
  @override
  String get entity => 'promise';
  @override
  Future<void> upsert(AppDatabase db, String id, Json d) async {
    final clientId = (d['clientId'] as String?) ?? id;
    // A colleague's promise (FR-M-057): kept apart so "my promises" and the reminders stay mine.
    // `ownerId` is the customer's assignee; who made the promise is `createdBy` (contract 1.31.0).
    final owner = d['ownerId'] as String?;
    // MF contract: `createdBy` is a user ref {id, name{bn}}; the older shape was the id string.
    final createdBy = d['createdBy'];
    final makerRef = createdBy is Json ? createdBy : null;
    final maker = makerRef != null ? makerRef['id'] as String? : (createdBy as String?) ?? owner;
    final me = await savedUserId(db);
    if (isColleague(me: me, staffId: maker) && (owner == null || isColleague(me: me, staffId: owner))) {
      await upsertColleagueActivity(
        db,
        kind: 'promise',
        serverId: id,
        customerId: d['customerId'] as String,
        staffId: maker!,
        staffName: (d['createdByName'] as String?) ?? _bn(makerRef?['name']) ?? (d['ownerName'] as String?) ?? '',
        at: d['createdAt'] == null ? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true) : DateTime.parse(d['createdAt'] as String).toUtc(),
        amountPoisha: (d['promisedAmountPoisha'] as num?)?.toInt(),
        promisedDate: d['promisedDate'] as String?,
        status: (d['status'] as String?) ?? 'open',
        note: d['note'] as String?,
      );
      return;
    }
    await db.into(db.promises).insertOnConflictUpdate(PromisesCompanion.insert(
          clientId: clientId,
          serverId: Value(id),
          customerId: d['customerId'] as String,
          erpPlanId: Value((d['loanId'] ?? d['erpPlanId']) as String?),
          promisedDate: d['promisedDate'] as String,
          promisedAmountPoisha: (d['promisedAmountPoisha'] as num).toInt(),
          paidTowardsPoisha: Value((((d['paidTowardPoisha'] ?? d['paidTowardsPoisha']) as num?) ?? 0).toInt()),
          status: Value((d['status'] as String?) ?? 'open'),
          note: Value(d['note'] as String?),
          createdByName: Value(isColleague(me: me, staffId: maker) ? ((d['createdByName'] as String?) ?? _bn(makerRef?['name'])) : null),
          followUpOf: Value(d['followUpOf'] as String?),
          followUpId: Value(d['followUpId'] as String?),
          attempt: Value(((d['attempt'] as num?) ?? 1).toInt()),
          createdAt: d['createdAt'] == null ? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true) : DateTime.parse(d['createdAt'] as String).toUtc(),
          syncState: const Value('synced'),
        ));
  }

  @override
  Future<void> delete(AppDatabase db, String id, {String? reason}) async {
    await (db.delete(db.promises)..where((t) => t.serverId.equals(id))).go();
    await deleteColleagueActivity(db, 'promise', id);
  }
}

/// The loan a new promise is about: the member's active loan (the server needs one, `loanId`). With several active
/// loans the one that matures first. Null when the member has no active loan on this phone.
Future<String?> activeLoanIdFor(AppDatabase db, String customerId) async {
  final loans = await (db.select(db.mfLoans)..where((t) => t.customerId.equals(customerId) & t.status.equals('active'))).get();
  if (loans.isEmpty) return null;
  loans.sort((a, b) => (a.maturityDate ?? '9999').compareTo(b.maturityDate ?? '9999'));
  return loans.first.id;
}

class PromisePushHandler extends PushResultHandler {
  @override
  Set<String> get mutationTypes => const {'promise', 'promise_cancel'};

  /// Older app versions queued promises without `loanId`, which the server refuses ("a loan of this customer is
  /// required"). Before each push, a waiting or refused promise gets its member's active loan and goes back in the
  /// queue under the same `mutationId`; one whose member has no active loan stays as it is.
  @override
  Future<void> beforePush(AppDatabase db) async {
    final rows = await (db.select(db.outbox)..where((t) => t.entity.equals('promise') & t.state.isIn(const ['pending', 'failed']))).get();
    for (final m in rows) {
      final payload = jsonDecode(m.payloadJson) as Map<String, dynamic>;
      if (payload['loanId'] != null) continue;
      final customerId = payload['customerId'] as String?;
      if (customerId == null) continue;
      final loanId = await activeLoanIdFor(db, customerId);
      if (loanId == null) continue;
      payload['loanId'] = loanId;
      await (db.update(db.outbox)..where((t) => t.mutationId.equals(m.mutationId))).write(OutboxCompanion(
        payloadJson: Value(jsonEncode(payload)),
        state: const Value('pending'),
        attempts: const Value(0),
        nextAttemptAt: const Value(null),
        lastError: const Value(null),
      ));
      await (db.update(db.promises)..where((t) => t.clientId.equals(m.mutationId) & t.syncState.equals('failed'))).write(const PromisesCompanion(syncState: Value('queued')));
    }
  }
  @override
  Future<void> onResult(AppDatabase db, OutboxRow m, SyncPushResult r) async {
    if (m.entity != 'promise') return;
    await (db.update(db.promises)..where((t) => t.clientId.equals(m.mutationId))).write(
      PromisesCompanion(serverId: Value(r.entityId), syncState: Value(r.result == 'rejected' ? 'failed' : 'synced')),
    );
  }
}

Stream<List<PromiseRow>> watchPromisesFor(WidgetRef ref, String customerId) {
  final db = ref.read(databaseProvider);
  return (db.select(db.promises)..where((t) => t.customerId.equals(customerId))..orderBy([(t) => OrderingTerm.desc(t.createdAt)])..limit(10)).watch();
}

/// Open promises that fall due today (FR-M-044): the bell lists them.
final promisesDueTodayProvider = StreamProvider<List<PromiseRow>>((ref) {
  final db = ref.watch(databaseProvider);
  final today = ref.watch(clockProvider).businessDate();
  return (db.select(db.promises)..where((t) => t.status.equals('open') & t.promisedDate.equals(today))).watch();
});

/// Promises created today by me (end-of-day summary).
final todayPromiseCountProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  final clock = ref.watch(clockProvider);
  final start = parseBusinessDate(clock.businessDate()).subtract(dhakaOffset);
  final q = db.selectOnly(db.promises)
    ..addColumns([db.promises.clientId.count()])
    ..where(db.promises.createdAt.isBiggerOrEqualValue(start) & db.promises.createdByName.isNull());
  return q.map((r) => r.read(db.promises.clientId.count()) ?? 0).watchSingle();
});

/// The id a follow-up names: the server id once the promise is on the server, else its clientId.
String promiseRefId(PromiseRow p) => p.serverId ?? p.clientId;

/// A broken promise nobody has followed up yet (FR-M-072): the server names no follow-up (`followUpId`, which
/// also covers a colleague's) and no promise on this phone names it in `followUpOf` (one not sent yet).
bool needsFollowUp(PromiseRow p, Iterable<PromiseRow> all) =>
    p.status == 'broken' && p.followUpId == null && !all.any((q) => q.followUpOf != null && (q.followUpOf == p.serverId || q.followUpOf == p.clientId));

/// The customer's latest broken promise without a follow-up, if any: a new promise on this customer follows it up.
Future<PromiseRow?> brokenToFollowUp(AppDatabase db, String customerId) async {
  final all = await (db.select(db.promises)..where((t) => t.customerId.equals(customerId))..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  for (final p in all) {
    if (needsFollowUp(p, all)) return p;
  }
  return null;
}

/// Broken promises without a follow-up, oldest due first (Today card, FR-M-072).
Stream<List<PromiseRow>> watchBrokenWithoutFollowUp(AppDatabase db) =>
    (db.select(db.promises)..orderBy([(t) => OrderingTerm.asc(t.promisedDate)])).watch().map((all) => [for (final p in all) if (needsFollowUp(p, all)) p]);

final brokenWithoutFollowUpProvider = StreamProvider<List<PromiseRow>>((ref) => watchBrokenWithoutFollowUp(ref.watch(databaseProvider)));

/// Records a promise offline-first (FR-PRM-001). A new promise supersedes
/// the open one locally; the server does the same on push.
///
/// Follow-up (contract 1.45.0, FR-M-072): when the customer has a broken promise without a follow-up, the new
/// promise is its follow-up: it carries `followUpOf` (the broken promise's id) and the next `attempt` number.
/// [followUpOf] names the broken promise explicitly (the "New promise (follow-up)" action).
Future<void> recordPromise(
  WidgetRef ref, {
  PromiseRow? followUpOf,
  required String customerId,
  required String date,
  required int amountPoisha,
  String? note,
  String? erpPlanId,
  required String reminderTitle,
  required String reminderBody,
  GeoFix? fix,
  String? noFixReason,
}) =>
    ref.read(promiseServiceProvider).record(
          followUpOf: followUpOf,
          customerId: customerId,
          date: date,
          amountPoisha: amountPoisha,
          note: note,
          erpPlanId: erpPlanId,
          reminderTitle: reminderTitle,
          reminderBody: reminderBody,
          fix: fix,
          noFixReason: noFixReason,
        );

/// Saving a promise from anywhere (screens use [recordPromise]; tests use this).
class PromiseService {
  PromiseService(this._ref);
  final Ref _ref;
  Future<void> record({
    PromiseRow? followUpOf,
    required String customerId,
    required String date,
    required int amountPoisha,
    String? note,
    String? erpPlanId,
    required String reminderTitle,
    required String reminderBody,
    GeoFix? fix,
    String? noFixReason,
  }) =>
      _record(_ref,
          followUpOf: followUpOf,
          customerId: customerId,
          date: date,
          amountPoisha: amountPoisha,
          note: note,
          erpPlanId: erpPlanId,
          reminderTitle: reminderTitle,
          reminderBody: reminderBody,
          fix: fix,
          noFixReason: noFixReason);
}

final promiseServiceProvider = Provider<PromiseService>(PromiseService.new);

Future<void> _record(
  Ref ref, {
  PromiseRow? followUpOf,
  required String customerId,
  required String date,
  required int amountPoisha,
  String? note,
  String? erpPlanId,
  required String reminderTitle,
  required String reminderBody,
  GeoFix? fix,
  String? noFixReason,
}) async {
  final db = ref.read(databaseProvider);
  final id = const Uuid().v7();
  final at = ref.read(clockProvider).nowUtc();
  final repo = ref.read(customerRepositoryProvider);
  final open = await (db.select(db.promises)..where((t) => t.customerId.equals(customerId) & t.status.equals('open'))).get();
  final prev = followUpOf ?? await brokenToFollowUp(db, customerId);
  final attempt = prev == null ? 1 : prev.attempt + 1;
  // The server records a promise against a loan: the caller's, else the member's active one (FR-MF-120).
  final loanId = erpPlanId ?? await activeLoanIdFor(db, customerId);
  if (loanId == null) throw StateError('promise without an active loan');
  await db.transaction(() async {
    for (final p in open) {
      await (db.update(db.promises)..where((t) => t.clientId.equals(p.clientId))).write(const PromisesCompanion(status: Value('superseded')));
    }
    await db.into(db.promises).insert(PromisesCompanion.insert(
          clientId: id,
          customerId: customerId,
          erpPlanId: Value(loanId),
          promisedDate: date,
          promisedAmountPoisha: amountPoisha,
          note: Value(note),
          createdAt: at,
          followUpOf: Value(prev == null ? null : promiseRefId(prev)),
          attempt: Value(attempt),
        ));
    await repo.applyLocalPromise(customerId, id: id, date: date, amountPoisha: amountPoisha, createdDate: businessDateOf(at));
    await ref.read(outboxWriterProvider).enqueue(mutationId: id, entity: 'promise', payload: {
      'clientId': id,
      'customerId': customerId,
      'loanId': loanId, // the loan (field kept under its ERP-era name until M3 removes plans)
      'promisedDate': date,
      'promisedAmountPoisha': amountPoisha,
      'note': ?note,
      if (prev != null) 'followUpOf': promiseRefId(prev),
      // Contract 1.58.0 (FR-LOC-018, FR-M-090): where the promise was made; null + the reason without a fix.
      ...geoFields(fix, noFixReason),
    }, dependsOn: prev != null && prev.serverId == null ? [prev.clientId] : const []);
  });
  final reminders = ref.read(reminderSchedulerProvider);
  for (final p in open) {
    unawaited(reminders.cancel(reminderIdFor(p.clientId)).catchError((Object _) {}));
  }
  try {
    await reminders.schedulePromise(id: reminderIdFor(id), businessDate: date, title: reminderTitle, body: reminderBody);
    await (db.update(db.promises)..where((t) => t.clientId.equals(id))).write(const PromisesCompanion(reminderScheduled: Value(true)));
  } catch (_) {
    // Reminder is best effort (notification permission may be denied).
  }
  unawaited(ref.read(syncEngineProvider).kick(reason: 'promise'));
}

/// Cancels an open promise. Depends on the create if it is not yet pushed.
Future<void> cancelPromise(WidgetRef ref, PromiseRow p) async {
  final db = ref.read(databaseProvider);
  final id = const Uuid().v7();
  await db.transaction(() async {
    await (db.update(db.promises)..where((t) => t.clientId.equals(p.clientId))).write(const PromisesCompanion(status: Value('cancelled')));
    await ref.read(customerRepositoryProvider).applyLocalPromise(p.customerId, id: null, date: null, amountPoisha: null);
    await ref.read(outboxWriterProvider).enqueue(
      mutationId: id,
      entity: 'promise_cancel',
      payload: {'clientId': id, 'promiseId': p.serverId ?? p.clientId},
      dependsOn: p.serverId == null ? [p.clientId] : const [],
    );
  });
  unawaited(ref.read(reminderSchedulerProvider).cancel(reminderIdFor(p.clientId)).catchError((Object _) {}));
  unawaited(ref.read(syncEngineProvider).kick(reason: 'promise'));
}

String promiseStatusLabel(AppLocalizations l, String s) => switch (s) {
      'kept' => l.promiseStatusKept,
      'partially_kept' => l.promiseStatusPartial,
      'broken' => l.promiseStatusBroken,
      'cancelled' => l.promiseStatusCancelled,
      'superseded' => l.promiseStatusSuperseded,
      _ => l.promiseStatusOpen,
    };

AppStatus promiseStatusTone(String s) => switch (s) {
      'kept' => AppStatus.paid,
      'partially_kept' => AppStatus.current,
      'broken' => AppStatus.overdue,
      'open' => AppStatus.promised,
      _ => AppStatus.pending,
    };

Future<void> showPromiseSheet(BuildContext context, String customerId, {PromiseRow? followUpOf}) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _PromiseSheet(customerId: customerId, followUpOf: followUpOf),
    );

class _PromiseSheet extends ConsumerStatefulWidget {
  const _PromiseSheet({required this.customerId, this.followUpOf});
  final String customerId;
  final PromiseRow? followUpOf;
  @override
  ConsumerState<_PromiseSheet> createState() => _PromiseSheetState();
}

class _PromiseSheetState extends ConsumerState<_PromiseSheet> {
  final _amount = TextEditingController();
  final _note = TextEditingController();
  late String _today;
  String? _date;
  bool _busy = false;
  bool _prefilled = false;
  String? _loanId;
  bool _loanChecked = false;
  PromiseRow? _broken;
  // FR-M-090: looked for while the sheet is filled in, so saving does not wait.
  late Future<GeoFix?> _fix = ref.read(locationEngineProvider).currentFix(timeout: const Duration(seconds: 15));

  @override
  void initState() {
    super.initState();
    _today = ref.read(clockProvider).businessDate();
    _date = _plus(1);
    _broken = widget.followUpOf;
    unawaited(activeLoanIdFor(ref.read(databaseProvider), widget.customerId).then((id) {
      if (!mounted) return;
      setState(() {
        _loanId = id;
        _loanChecked = true;
      });
    }));
    if (_broken == null) {
      unawaited(brokenToFollowUp(ref.read(databaseProvider), widget.customerId).then((p) {
        if (mounted && p != null) setState(() => _broken = p);
      }));
    }
  }

  String _plus(int days) => businessDateOf(parseBusinessDate(_today).subtract(dhakaOffset).add(Duration(days: days, hours: 12)));

  Future<void> _pick() async {
    final base = parseBusinessDate(_today);
    final picked = await showDatePicker(
      context: context,
      initialDate: parseBusinessDate(_date ?? _today),
      firstDate: base,
      lastDate: base.add(const Duration(days: promiseMaxDaysAhead)),
    );
    if (picked != null) {
      setState(() => _date = '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final customer = ref.watch(customerProvider(widget.customerId)).value;
    if (customer != null && !_prefilled) {
      _prefilled = true;
      final suggested = customer.row.installmentPoisha ?? (customer.row.overduePoisha > 0 ? customer.row.overduePoisha : customer.outstanding);
      if (suggested > 0) _amount.text = '${suggested ~/ 100}';
    }
    final poisha = parseMoneyInput(_amount.text) ?? 0;
    final quick = [(l.promiseToday, _plus(0)), (l.promiseTomorrow, _plus(1)), (l.promiseIn3, _plus(3)), (l.promiseIn7, _plus(7))];
    final isQuick = quick.any((q) => q.$2 == _date);
    final hasOpen = customer?.row.openPromiseDate != null;

    return Padding(
      padding: EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, MediaQuery.of(context).viewInsets.bottom + Space.s20),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          // The member as the kicker, the sheet's name as its title.
          if (customer != null) Text(customer.nameOf(Localizations.localeOf(context).languageCode), style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
          Semantics(header: true, child: Text(_broken == null ? l.promiseTitle : l.promiseFollowUpAction, style: t.titleLarge)),
          if (_broken != null) ...[
            const SizedBox(height: Space.s12),
            InfoBanner(
              icon: AloIcons.replay_rounded,
              tone: BannerTone.warning,
              text: '${l.promiseFollowUpOf(f.money(_broken!.promisedAmountPoisha), f.date(_broken!.promisedDate))} · ${l.promiseAttempt(f.num(_broken!.attempt + 1))}',
            ),
          ],
          const SizedBox(height: Space.s16),
          Text(l.promiseDate, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: Space.s8),
          Wrap(spacing: Space.s8, runSpacing: Space.s8, children: [
            for (final q in quick)
              ChoiceChip(
                showCheckmark: false,
                selected: _date == q.$2,
                label: Text('${q.$1} · ${f.date(q.$2)}'),
                onSelected: (_) => setState(() => _date = q.$2),
              ),
            ChoiceChip(
              showCheckmark: false,
              avatar: const Icon(AloIcons.calendar_month_rounded, size: 18),
              selected: !isQuick && _date != null,
              label: Text(!isQuick && _date != null ? f.date(_date!) : l.promisePickDate),
              onSelected: (_) => _pick(),
            ),
          ]),
          const SizedBox(height: Space.s20),
          // The label sits above the field (design guide §2.3), not floating inside it.
          Text(l.promiseAmount, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: Space.s8),
          Semantics(
            label: l.promiseAmount,
            child: TextField(
              controller: _amount,
              keyboardType: TextInputType.number,
              style: AppTheme.tabular(t.headlineSmall!),
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(prefixText: '৳ ', helperText: poisha > 0 ? f.words(poisha) : null),
            ),
          ),
          const SizedBox(height: Space.s12),
          TextField(controller: _note, maxLength: 500, decoration: InputDecoration(hintText: l.promiseNote)),
          if (_loanChecked && _loanId == null) ...[
            const SizedBox(height: Space.s12),
            InfoBanner(icon: AloIcons.info_outline_rounded, tone: BannerTone.warning, text: l.promiseNoActiveLoan),
          ],
          if (hasOpen) ...[
            const SizedBox(height: Space.s8),
            InfoBanner(
              icon: AloIcons.swap_horiz_rounded,
              tone: BannerTone.warning,
              text: l.promiseReplaces(f.money(customer!.row.openPromisePoisha ?? 0), f.date(customer.row.openPromiseDate!)),
            ),
          ],
          const SizedBox(height: Space.s12),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.s12),
            child: Row(children: [
              Icon(AloIcons.notifications_active_rounded, size: 18, color: cs.onSurfaceVariant),
              const SizedBox(width: Space.s8),
              Expanded(child: Text(l.promiseReminder, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
            ]),
          ),
          FilledButton(
            onPressed: poisha <= 0 || _date == null || _busy || customer == null || _loanId == null
                ? null
                : () async {
                    setState(() => _busy = true);
                    final fix = await _fix;
                    final noFixReason = fix == null ? ref.read(locationEngineProvider).lastFailureReason : null;
                    if (!context.mounted) return;
                    // FR-M-090: tracking.requireLocationForActions — no promise without a location.
                    if (!await allowActionWithFix(context, ref, fix, reason: noFixReason)) {
                      if (mounted) {
                        setState(() {
                          _busy = false;
                          _fix = ref.read(locationEngineProvider).currentFix(timeout: const Duration(seconds: 15));
                        });
                      }
                      return;
                    }
                    if (!context.mounted) return;
                    final name = customer.nameOf(Localizations.localeOf(context).languageCode);
                    final note = _note.text.trim();
                    await recordPromise(
                      ref,
                      followUpOf: _broken,
                      customerId: widget.customerId,
                      erpPlanId: _loanId,
                      date: _date!,
                      amountPoisha: poisha,
                      note: note.isEmpty ? null : note,
                      reminderTitle: l.reminderTitle(name),
                      reminderBody: l.reminderBody(f.money(poisha)),
                      fix: fix,
                      noFixReason: noFixReason,
                    );
                    if (!context.mounted) return;
                    Navigator.of(context).pop();
                    showAppSnack(context, l.promiseSaved);
                  },
            // FR-M-096: a spinner while the promise waits for the location and is saved.
            child: BusyLabel(busy: _busy, label: l.actionSave),
          ),
        ]),
      ),
    );
  }
}

/// Small row used on the customer timeline for a promise.
Widget promiseStatusChip(BuildContext context, PromiseRow p) {
  final l = AppLocalizations.of(context);
  return StatusBadge(promiseStatusTone(p.status), dense: true, label: p.syncState == 'queued' && p.status == 'open' ? l.statusQueued : promiseStatusLabel(l, p.status));
}

/// "New promise (follow-up)" on a broken promise that has none yet (FR-M-072); 48 dp. With [promise] the new
/// promise follows that one; with only [customerId] (a customer in the broken list, FR-M-086) the sheet finds the
/// customer's broken promise to follow up itself.
class PromiseFollowUpButton extends StatelessWidget {
  const PromiseFollowUpButton({super.key, this.promise, this.customerId}) : assert(promise != null || customerId != null);
  final PromiseRow? promise;
  final String? customerId;
  @override
  Widget build(BuildContext context) => TextButton.icon(
        style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
        onPressed: () => showPromiseSheet(context, promise?.customerId ?? customerId!, followUpOf: promise),
        icon: const Icon(AloIcons.replay_rounded),
        label: Text(AppLocalizations.of(context).promiseFollowUpAction),
      );
}

/// Today: the broken list (FR-M-086, owner rule 2026-11-30; was FR-M-072's broken promises without a follow-up):
/// customers whose latest promise was broken or partly kept and who have not paid since, newest break first, with
/// the count, so staff get a new promise. Nothing when there are none. "সব দেখুন" opens the Promise screen.
class BrokenPromisesCard extends ConsumerWidget {
  const BrokenPromisesCard({super.key});
  static const _max = 5;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rows = ref.watch(brokenPromiseCustomersProvider).value ?? const <Customer>[];
    if (rows.isEmpty) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final f = ref.watch(fmtProvider);
    final danger = context.semanticColors.danger;
    final cs = Theme.of(context).colorScheme;
    // Not a card: a ledger column head on the paper (mark, name, count, a rule to the edge), the members as ruled
    // rows under it, and "see all" at the foot.
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      const SizedBox(height: Space.s8),
      Semantics(
        header: true,
        label: l.homeKpiLabel(l.todayBrokenTitle, f.num(rows.length)),
        excludeSemantics: true,
        child: Row(children: [
          Icon(AloIcons.heart_broken_rounded, size: 20, color: danger.fg),
          const SizedBox(width: Space.s8),
          Expanded(child: Text(l.todayBrokenTitle, style: t.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis)),
          const SizedBox(width: Space.s8),
          Text(f.num(rows.length), key: const Key('broken-card-count'), style: AppTheme.tabular(t.titleMedium!).copyWith(color: danger.fg)),
        ]),
      ),
      const SizedBox(height: Space.s8),
      Container(height: 1.5, color: cs.onSurface),
      for (final (i, c) in rows.take(_max).indexed) ...[if (i > 0) const Divider(height: 1), _BrokenRow(customer: c)],
      const Divider(height: 1),
      Align(
        alignment: AlignmentDirectional.centerEnd,
        child: TextButton.icon(
          key: const Key('broken-card-all'),
          style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
          onPressed: () => context.push('/promises'),
          icon: const Icon(AloIcons.arrow_forward_rounded),
          iconAlignment: IconAlignment.end,
          label: Text(l.promiseHistorySeeAll),
        ),
      ),
    ]);
  }
}

class _BrokenRow extends ConsumerWidget {
  const _BrokenRow({required this.customer});
  final Customer customer;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final name = customer.nameOf(Localizations.localeOf(context).languageCode);
    final latest = customer.promiseCycle.latest;
    final marker = workMarksFor(ref, customer).marker;
    final mark = promiseMarkerText(l, f, customer, marker, ref.watch(todayProvider));
    final by = latestMakerLabel(l, latest, myId: ref.watch(myCustomerUserIdProvider), customerBranchCode: customer.row.branchCode);
    // Text on top, the action below at the end: the action's words do not fit beside a name at 360 dp.
    return Padding(
      padding: const EdgeInsets.only(top: Space.s8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        InkWell(
          onTap: () => context.push('/customers/${customer.id}'),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
              if (mark != null) ...[
                const SizedBox(height: Space.s4),
                PromiseMarkerChip(marker: marker, text: mark),
              ],
              if (latest != null)
                Text(
                  [l.todayBrokenRow(f.money(latest.promisedAmountPoisha), f.date(latest.promisedDate)), if (by != null) l.promisedBy(by)].join(' · '),
                  style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
                ),
            ]),
          ),
        ),
        Align(alignment: AlignmentDirectional.centerEnd, child: PromiseFollowUpButton(customerId: customer.id)),
      ]),
    );
  }
}

import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:convert';

import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_models.dart';
import '../../../core/db/app_database.dart';
import '../../../core/media/media.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/chips.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper.dart';
import '../../../core/ui/refreshable.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';

/// Entities that carry money: never offered for discard (CLAUDE.md §2.2).
const moneyEntities = {'collection', 'deposit', 'cash_closing'};

String syncEntityLabel(AppLocalizations l, String e) => switch (e) {
      'collection' => l.syncEntityCollection,
      'visit' || 'visit_checkout' => l.syncEntityVisit,
      'note' => l.syncEntityNote,
      'promise' || 'promise_cancel' => l.syncEntityPromise,
      'deposit' => l.syncEntityDeposit,
      'attendance_event' => l.syncEntityAttendance,
      'tag' => l.syncEntityTag,
      'place' || 'place_edit' || 'place_move_request' => l.syncEntityPlace,
      'customer_secondary_address' => l.syncEntityAddress,
      _ => l.syncEntityOther,
    };

IconData syncEntityIcon(String e) => switch (e) {
      'collection' => AloIcons.payments_rounded,
      'visit' || 'visit_checkout' => AloIcons.where_to_vote_rounded,
      'note' => AloIcons.sticky_note_2_rounded,
      'promise' || 'promise_cancel' => AloIcons.handshake_rounded,
      'deposit' => AloIcons.savings_rounded,
      'attendance_event' => AloIcons.badge_rounded,
      'tag' => AloIcons.flag_rounded,
      'place' || 'place_edit' || 'place_move_request' => AloIcons.add_location_alt_rounded,
      'customer_secondary_address' => AloIcons.home_work_rounded,
      _ => AloIcons.inventory_2_rounded,
    };

final _metaProvider = StreamProvider<SyncMetaRow?>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.syncMeta)..where((t) => t.id.equals(1))).watchSingleOrNull();
});
final _pendingByEntityProvider = StreamProvider<Map<String, int>>((ref) => ref.watch(outboxReaderProvider).watchPendingByEntity());
final _oldestProvider = StreamProvider<DateTime?>((ref) => ref.watch(outboxReaderProvider).watchOldestPending());
final _failedProvider = StreamProvider<List<OutboxRow>>((ref) => ref.watch(outboxReaderProvider).watchFailed());
final _conflictsProvider = StreamProvider<List<CollectionRow>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.collections)..where((t) => t.status.equals('conflict'))..orderBy([(t) => OrderingTerm.desc(t.recordedAt)])).watch();
});

/// Sync centre (FR-M-011, 06-offline-sync §9): what is waiting, what failed,
/// last success; Sync now and Retry. Nothing here deletes data.
class SyncCentreScreen extends ConsumerWidget {
  const SyncCentreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final status = ref.watch(syncStatusProvider).value ?? ref.read(syncEngineProvider).current;
    final meta = ref.watch(_metaProvider).value;
    final byEntity = ref.watch(_pendingByEntityProvider).value ?? const {};
    final oldest = ref.watch(_oldestProvider).value;
    final failed = ref.watch(_failedProvider).value ?? const <OutboxRow>[];
    final conflicts = ref.watch(_conflictsProvider).value ?? const <CollectionRow>[];
    final allPhotos = ref.watch(waitingMediaProvider).value ?? const <MediaQueueRow>[];
    // A photo that keeps failing is a problem (FR-M-089); the others are only waiting. Both retry on their own.
    final stuck = [for (final m in allPhotos) if (isStuckPhoto(m)) m];
    final photos = [for (final m in allPhotos) if (!isStuckPhoto(m)) m];
    final media = allPhotos.length;
    final upgrade = ref.watch(upgradeRequiredProvider);
    final last = meta?.lastSuccessAt ?? status.lastSuccessAt;
    final waiting = byEntity.values.fold(0, (a, b) => a + b);

    final problems = failed.length + conflicts.length + stuck.length;
    Widget count(String n) => Text(n, style: AppTheme.tabular(t.titleMedium!));
    const side = EdgeInsets.symmetric(horizontal: Space.screen);

    return Scaffold(
      appBar: paperAppBar(context),
      // Pull down = "Sync now" (blocked like the button while an update is required).
      body: PullToRefresh(
        onRefresh: upgrade ? () async {} : null,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: Space.s48),
          children: [
            PageHead(kicker: l.navMore, title: l.syncCentreTitle, padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16)),
            if (upgrade) Padding(padding: side.copyWith(bottom: Space.s16), child: InfoBanner(icon: AloIcons.system_update_rounded, tone: BannerTone.danger, text: l.syncBlockedUpgrade)),
            // The state of the book: when it last reached the office, then the one action. Straight on the paper.
            Padding(
              padding: side,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [const SyncChip(), const Spacer(), if (status.running) const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2.5))]),
                const SizedBox(height: Space.s12),
                Text(last == null ? l.syncNever : l.syncLastSuccess(f.dateTime(last)), style: t.titleLarge),
                if (oldest != null) ...[const SizedBox(height: Space.s4), Text(l.syncOldest(f.dateTime(oldest)), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant))],
                const SizedBox(height: Space.s16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: status.running || upgrade ? null : () => ref.read(syncEngineProvider).syncNow(),
                    icon: const Icon(AloIcons.sync_rounded),
                    label: Text(l.actionSyncNow),
                  ),
                ),
              ]),
            ),
            SectionHeader(l.syncWaitingTitle, count: waiting > 0 ? f.num(waiting) : null),
            if (waiting == 0 && media == 0)
              LedgerRow(icon: AloIcons.cloud_done_rounded, iconColor: context.semanticColors.success.fg, title: l.syncNothingWaiting)
            else
              LedgerRows(children: [
                for (final e in byEntity.entries) LedgerRow(icon: syncEntityIcon(e.key), title: syncEntityLabel(l, e.key), trailing: count(f.num(e.value))),
                if (media > 0) LedgerRow(icon: AloIcons.photo_camera_rounded, title: l.syncMediaTitle, value: l.syncMediaCount(f.num(media))),
              ]),
            if (photos.isNotEmpty) ...[const LedgerRule(), MediaQueueCard(photos: photos)],
            SectionHeader(l.syncProblemsTitle, count: problems > 0 ? f.num(problems) : null, color: problems == 0 ? null : cs.error),
            if (problems == 0)
              LedgerRow(icon: AloIcons.verified_rounded, iconColor: context.semanticColors.success.fg, title: l.syncNoProblems)
            else ...[
              LedgerRows(children: [
                if (stuck.isNotEmpty) MediaQueueCard(key: const ValueKey('stuck-photos'), photos: stuck, hint: l.mediaStuckHint),
                for (final c in conflicts) _ConflictCard(row: c),
                for (final m in failed) _FailedCard(row: m),
              ]),
              if (failed.any((m) => moneyEntities.contains(m.entity)) || conflicts.isNotEmpty) ...[
                const LedgerRule(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, 0),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(AloIcons.lock_rounded, size: 18, color: cs.onSurfaceVariant),
                    const SizedBox(width: Space.s8),
                    Expanded(child: Text(l.syncProblemMoneyHint, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
                  ]),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

/// A collection the office must look at: a ledger row: the member, the amount in its column, the stamp, then why.
class _ConflictCard extends ConsumerWidget {
  const _ConflictCard({required this.row});
  final CollectionRow row;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final msg = row.conflictMessage == null ? (row.conflictCode ?? '') : I18nText.fromJson(jsonDecode(row.conflictMessage!)).of(lang);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(padding: const EdgeInsets.only(top: Space.s2), child: Icon(AloIcons.payments_rounded, color: cs.error)),
        const SizedBox(width: Space.s16),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: Text(row.customerName, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis)),
              const SizedBox(width: Space.s8),
              MoneyText(row.amountPoisha, style: t.titleMedium),
            ]),
            Text(row.receiptNo, style: AppTheme.mono(t.bodySmall!).copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: Space.s4),
            StatusBadge(AppStatus.overdue, dense: true, label: l.statusConflict),
            const SizedBox(height: Space.s8),
            Text(l.syncProblemConflict(msg), style: t.bodyMedium),
            const SizedBox(height: Space.s2),
            Text(l.syncProblemManager, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
          ]),
        ),
      ]),
    );
  }
}

/// Something the server refused: what it was, when, why, and "আবার চেষ্টা করুন".
class _FailedCard extends ConsumerWidget {
  const _FailedCard({required this.row});
  final OutboxRow row;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.s8, Space.s12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(padding: const EdgeInsets.only(top: Space.s2), child: Icon(syncEntityIcon(row.entity), color: cs.error)),
        const SizedBox(width: Space.s16),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(syncEntityLabel(l, row.entity), style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
            Text(f.dateTime(row.createdAt), style: AppTheme.tabular(t.bodySmall!).copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: Space.s4),
            _FailedReason(row: row),
          ]),
        ),
        TextButton(onPressed: () => ref.read(syncEngineProvider).retryFailed(row.mutationId), child: Text(l.actionRetry)),
      ]),
    );
  }
}

/// Why a mutation was refused. A place (FR-M-063) says it in words with its name, and a refused direct
/// move (ADR-M30) adds that the marker went back; everything else shows the server's code.
class _FailedReason extends ConsumerWidget {
  const _FailedReason({required this.row});
  final OutboxRow row;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final generic = Text(l.syncProblemRejected(row.lastError ?? '—'), style: t.bodyMedium);
    return generic;
  }
}

/// Today banner: problems need attention (failed + conflicts).
class SyncProblemsBanner extends ConsumerWidget {
  const SyncProblemsBanner({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stuck = (ref.watch(waitingMediaProvider).value ?? const <MediaQueueRow>[]).where(isStuckPhoto).length;
    final n = (ref.watch(failedCountProvider).value ?? 0) + (ref.watch(openConflictCountProvider).value ?? 0) + stuck;
    if (n == 0) return const SizedBox.shrink();
    return InfoBanner(icon: AloIcons.error_rounded, tone: BannerTone.danger, text: AppLocalizations.of(context).todayProblemsBanner(ref.watch(fmtProvider).num(n)), onTap: onTap);
  }
}



/// The kind of a queued photo in words.
String mediaKindLabel(AppLocalizations l, String kind) => switch (kind) {
      'selfie' => l.mediaKindSelfie,
      'visit_photo' => l.mediaKindVisit,
      'deposit_slip' => l.mediaKindSlip,
      'location_proof' => l.mediaKindPin,
      _ => l.mediaKindOther,
    };

IconData _mediaKindIcon(String kind) => switch (kind) {
      'selfie' => AloIcons.face_rounded,
      'deposit_slip' => AloIcons.receipt_long_rounded,
      'location_proof' => AloIcons.add_location_alt_rounded,
      _ => AloIcons.photo_camera_rounded,
    };

/// Why a photo upload failed, in words (FR-M-069), from the row's `<step>:<code>`.
String mediaFailureText(AppLocalizations l, String? wire) {
  final f = MediaFailure.parse(wire);
  final reason = switch (f.code) {
    'NETWORK' => l.mediaReasonNetwork,
    'TIMEOUT' => l.mediaReasonTimeout,
    'MISSING' => l.mediaReasonMissing,
    'MEDIA_DELETED' => l.mediaReasonDeleted,
    'VALIDATION_FAILED' || 'HTTP_400' || 'HTTP_422' => l.mediaReasonInvalid,
    'FORBIDDEN' || 'HTTP_403' || 'SIGNATURE_EXPIRED' => l.mediaReasonSignature,
    'NOT_UPLOADED' || 'INVALID_STATE' => l.mediaReasonNotUploaded,
    'UNAVAILABLE' || 'HTTP_500' || 'HTTP_502' || 'HTTP_503' || 'HTTP_504' => l.mediaReasonServer,
    _ => l.mediaReasonCode(f.code),
  };
  return switch (f.step) {
    'presign' => l.mediaStepPresign(reason),
    'upload' => l.mediaStepUpload(reason),
    'confirm' => l.mediaStepConfirm(reason),
    _ => reason,
  };
}

/// Every photo not yet on the server: what it is, when it was taken, its state and the last error in words,
/// with a Retry button each and one for all (FR-M-069). Nothing here deletes a photo. Ledger rows on the paper.
class MediaQueueCard extends ConsumerWidget {
  const MediaQueueCard({super.key, required this.photos, this.hint});
  final List<MediaQueueRow> photos;

  /// The line above the list; the general "photos go on their own" hint when null.
  final String? hint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s4),
        child: Text(hint ?? l.mediaQueueHint, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
      ),
      for (final (i, m) in photos.indexed) ...[
        if (i > 0) const LedgerRule(),
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.s8, Space.s12),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.only(top: Space.s2), child: Icon(_mediaKindIcon(m.kind), color: m.state == 'failed' ? cs.error : cs.onSurfaceVariant)),
            const SizedBox(width: Space.s16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(mediaKindLabel(l, m.kind), style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                Text(f.dateTime(m.capturedAt), style: AppTheme.tabular(t.bodySmall!).copyWith(color: cs.onSurfaceVariant)),
                const SizedBox(height: Space.s4),
                if (m.state == 'failed') ...[
                  Text(l.mediaStateFailed(mediaFailureText(l, m.lastError)), style: t.bodyMedium!.copyWith(color: cs.error)),
                  if (m.nextAttemptAt != null) Text(l.mediaNextTry(f.num(m.attempts), f.time(m.nextAttemptAt!)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                ] else
                  Text(l.mediaStateWaiting, style: t.bodyMedium),
              ]),
            ),
            TextButton(onPressed: () => ref.read(mediaServiceProvider).retryNow(m.clientId), child: Text(l.actionRetry)),
          ]),
        ),
      ],
      if (photos.length > 1)
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s4, Space.screen, Space.s12),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(onPressed: () => ref.read(mediaServiceProvider).retryNow(), icon: const Icon(AloIcons.cloud_upload_rounded), label: Text(l.mediaRetryAll)),
          ),
        ),
    ]);
  }
}

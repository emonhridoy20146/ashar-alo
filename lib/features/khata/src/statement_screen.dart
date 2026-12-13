import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/db/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/alo_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper.dart';
import '../../../l10n/app_localizations.dart';
import '../../collections/collections.dart';
import '../../customers/customers.dart';

/// Collections the server has answered for (CLAUDE.md §2.5); the rest are only on the phone.
const _atServer = {'received', 'verified', 'resolved_applied', 'posted', 'resolved_posted', 'posting'};
const _gone = {'voided', 'resolved_voided', 'rejected'};

/// This member's collections on the phone that the server has not taken yet (newest first).
final _unsyncedForProvider = StreamProvider.family<List<CollectionRow>, String>(
  (ref, id) => ref.watch(collectionRepositoryProvider).watchForCustomer(id).map((l) => [for (final c in l) if (!_atServer.contains(c.status) && !_gone.contains(c.status)) c]),
);

/// FR-MF-326 — a member's statement, a passbook page to show or send to the member: each loan with its figures and
/// instalment lines as the server last sent them, and, apart, what this phone collected that has not synced yet (never
/// mixed into the outstanding, CLAUDE.md §2.5). Shared as an image. No phone number, NID or guarantor on it (§2.15).
class StatementScreen extends ConsumerStatefulWidget {
  const StatementScreen({super.key, required this.customerId});
  final String customerId;

  @override
  ConsumerState<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends ConsumerState<StatementScreen> {
  final _slip = GlobalKey();
  bool _sharing = false;

  Future<void> _share(String code) async {
    final boundary = _slip.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;
    setState(() => _sharing = true);
    try {
      final image = await boundary.toImage(pixelRatio: 1080 / boundary.size.width);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      if (png == null) return;
      // The file name carries the member code only (no name or number, CLAUDE.md §2.15).
      await SharePlus.instance.share(ShareParams(files: [XFile.fromData(png.buffer.asUint8List(), mimeType: 'image/png', name: 'statement-$code.png')]));
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final customer = ref.watch(customerProvider(widget.customerId)).value;
    final plans = ref.watch(customerPlansProvider(widget.customerId)).value;
    final unsynced = ref.watch(_unsyncedForProvider(widget.customerId)).value ?? const <CollectionRow>[];
    return Scaffold(
      appBar: paperAppBar(context),
      body: customer == null || plans == null
          ? const LedgerSkeleton()
          : ListView(padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s48), children: [
              PageHead(title: l.stmtTitle, kicker: customer.code, padding: const EdgeInsets.only(bottom: Space.s16)),
              // Always drawn light, so the shared picture is paper whatever the phone's theme.
              Theme(
                data: AppTheme.light(),
                child: RepaintBoundary(key: _slip, child: _Slip(customer: customer, plans: plans, unsynced: unsynced)),
              ),
            ]),
      bottomNavigationBar: customer == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s12),
                child: FilledButton.icon(
                  key: const Key('statement-share'),
                  onPressed: _sharing ? null : () => _share(customer.code),
                  icon: const Icon(AloIcons.share_rounded),
                  label: Text(l.stmtShare),
                ),
              ),
            ),
    );
  }
}

class _Slip extends ConsumerWidget {
  const _Slip({required this.customer, required this.plans, required this.unsynced});
  final Customer customer;
  final List<PlanWithSchedule> plans;
  final List<CollectionRow> unsynced;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final now = ref.watch(clockProvider).nowUtc();
    Widget row(String a, String b, {TextStyle? style}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: Space.s4),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(width: 96, child: Text(a, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
            Expanded(child: Text(b, style: style ?? t.bodyMedium!.copyWith(fontWeight: FontWeight.w600))),
          ]),
        );
    return DecoratedBox(
      decoration: BoxDecoration(color: cs.surface, border: Border.all(color: cs.outlineVariant), borderRadius: Radii.brLg),
      child: Padding(
        padding: const EdgeInsets.all(Space.s16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.receiptOrgName, textAlign: TextAlign.center, style: t.titleSmall!.copyWith(color: cs.primary)),
          Text(l.stmtTitle, textAlign: TextAlign.center, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: Space.s12),
          Container(height: 1.5, color: cs.onSurface),
          const SizedBox(height: Space.s8),
          row(l.stmtMember, '${customer.nameOf(lang)} · ${customer.code}'),
          if (customer.row.fatherName case final father? when father.isNotEmpty) row('', l.cust2Father(father), style: t.bodySmall),
          if (customer.samityLabel(lang) case final s?) row(l.stmtSamity, s),
          if (customer.row.erpFetchedAt != null) row('', l.detailAsOfErp(f.dateTime(customer.row.erpFetchedAt!)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
          if (plans.isEmpty) ...[
            const SizedBox(height: Space.s16),
            Text(l.stmtNoLoans, key: const Key('statement-no-loans'), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
          ],
          for (final p in plans) _LoanBlock(plan: p),
          if (unsynced.isNotEmpty) ...[
            const SizedBox(height: Space.s16),
            MarginNote(
              tone: context.statusColors.of(AppStatus.pending),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(l.stmtOnPhone, key: const Key('statement-unsynced'), style: t.bodySmall!.copyWith(color: context.statusColors.of(AppStatus.pending).fg)),
                for (final c in unsynced)
                  Padding(
                    padding: const EdgeInsets.only(top: Space.s4),
                    child: Row(children: [
                      Expanded(child: Text('${f.dateTime(c.recordedAt)} · ${c.receiptNo}', style: AppTheme.mono(t.bodySmall!))),
                      MoneyText(c.amountPoisha, style: t.labelLarge),
                    ]),
                  ),
              ]),
            ),
          ],
          const SizedBox(height: Space.s12),
          Text(l.stmtPrinted(f.dateTime(now)), textAlign: TextAlign.end, style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant)),
        ]),
      ),
    );
  }
}

class _LoanBlock extends ConsumerWidget {
  const _LoanBlock({required this.plan});
  final PlanWithSchedule plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final p = plan.plan;
    final lines = plan.visibleSchedule;
    return Padding(
      padding: const EdgeInsets.only(top: Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text([?p.invoiceNo, if (p.product.isNotEmpty) p.product].join(' · '), style: t.titleSmall),
        const SizedBox(height: Space.s4),
        FigureStrip(compact: true, closed: true, figures: [
          Figure.text(label: l.planTotal, value: f.money(p.totalPayablePoisha)),
          Figure.text(label: l.stmtPaid, value: f.money(p.paidPoisha)),
          Figure.text(label: l.stmtOutstanding, value: f.money(p.outstandingPoisha), color: p.outstandingPoisha > 0 ? context.statusColors.of(AppStatus.overdue).fg : null),
        ]),
        if (lines.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(top: Space.s8, bottom: Space.s4),
            child: Row(children: [
              SizedBox(width: 28, child: Text('#', style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant))),
              Expanded(child: Text(l.stmtDate, style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant))),
              SizedBox(width: 84, child: Text(l.stmtDue, textAlign: TextAlign.end, style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant))),
              SizedBox(width: 84, child: Text(l.stmtPaid, textAlign: TextAlign.end, style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant))),
            ]),
          ),
          for (final s in lines)
            Container(
              padding: const EdgeInsets.symmetric(vertical: Space.s4),
              decoration: BoxDecoration(border: Border(top: BorderSide(color: cs.outlineVariant))),
              child: Row(children: [
                SizedBox(width: 28, child: Text(f.num(s.seq), style: AppTheme.tabular(t.bodySmall!))),
                Expanded(child: Text(f.date(s.dueDate), style: AppTheme.tabular(t.bodySmall!))),
                SizedBox(width: 84, child: Text(f.money(s.amountPoisha), textAlign: TextAlign.end, style: AppTheme.tabular(t.bodySmall!))),
                SizedBox(
                  width: 84,
                  child: Text(
                    s.paidPoisha > 0 ? f.money(s.paidPoisha) : '—',
                    textAlign: TextAlign.end,
                    style: AppTheme.tabular(t.bodySmall!).copyWith(fontWeight: FontWeight.w600, color: s.paidPoisha >= s.amountPoisha ? context.semanticColors.success.fg : null),
                  ),
                ),
              ]),
            ),
        ],
      ]),
    );
  }
}

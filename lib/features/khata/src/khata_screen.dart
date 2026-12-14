import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/app_database.dart';
import '../../../core/feature/feature_manifest.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/alo_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/refreshable.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../collections/collections.dart';
import '../../customers/customers.dart' show todayProvider;
import '../../../core/ui/path_text.dart';

/// Statuses in which field-api has answered for a collection (CLAUDE.md §2.5). Anything else is still only on
/// the phone.
const _atOffice = {'received', 'verified', 'resolved_applied', 'posted', 'resolved_posted', 'posting'};

/// The Ledger tab: the day's total with its cash / mobile split, every receipt of the day as a ledger row (newest
/// first, tap opens the receipt), and the other books features publish (promises, today's work, my month…).
/// Everything is read from the phone, so the page is the same offline.
class KhataScreen extends ConsumerWidget {
  const KhataScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final access = ref.watch(accessProvider);
    final totals = ref.watch(todayTotalsProvider).value ?? const DayTotals();
    final rows = ref.watch(todayCollectionsProvider);
    final books = [
      for (final m in ref.watch(featureManifestsProvider))
        if (access.flag(m.flag))
          for (final a in m.quickActions)
            if ((a.permission == null || access.can(a.permission!)) && (a.visible?.call(ref) ?? true)) a,
    ]..sort((a, b) => a.order.compareTo(b.order));

    return Scaffold(
      body: PullToRefresh(
        child: CustomScrollView(physics: const AlwaysScrollableScrollPhysics(), slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(f.date(ref.watch(todayProvider), withYear: true), style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                Semantics(header: true, child: Text(l.khataTitle, style: t.headlineLarge)),
              ]),
            ),
          ),
          // The day's money: one figure, then its split on a ruled line. No card grid.
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.screen),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.khataDayTotal, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                MoneyText(totals.total, key: const Key('khata-total'), style: t.displayMedium),
                const SizedBox(height: Space.s12),
                Container(height: 1.5, color: cs.onSurface),
                IntrinsicHeight(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Expanded(child: _Figure(label: l.khataCash, value: f.money(totals.cash))),
                    VerticalDivider(width: 1, color: cs.outlineVariant),
                    Expanded(child: _Figure(label: l.khataMobile, value: f.money(totals.mobile))),
                    VerticalDivider(width: 1, color: cs.outlineVariant),
                    Expanded(child: _Figure(label: l.khataReceiptCount, value: f.num(totals.count))),
                  ]),
                ),
                Container(height: 1, color: cs.outlineVariant),
              ]),
            ),
          ),
          SliverToBoxAdapter(child: SectionHeader(l.khataReceipts)),
          ...rows.when(
            loading: () => [const SliverToBoxAdapter(child: _RowSkeleton())],
            error: (_, _) => [SliverToBoxAdapter(child: EmptyState(icon: AloIcons.error_outline_rounded, title: l.errorGeneric, body: ''))],
            data: (list) => list.isEmpty
                ? [SliverToBoxAdapter(child: EmptyState(icon: AloIcons.receipt_long_outlined, title: l.khataNoReceipts, body: l.khataNoReceiptsBody))]
                : [
                    SliverList.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, _) => const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                      itemBuilder: (_, i) => _ReceiptRow(row: list[i]),
                    ),
                  ],
          ),
          SliverToBoxAdapter(child: SectionHeader(l.khataOwnBooks)),
          SliverList.list(children: [
            _OwnBook(id: 'sheet', icon: AloIcons.groups_rounded, title: l.khataSheet, hint: l.khataSheetHint, route: '/khata/sheet'),
            const Divider(height: 1, indent: Space.screen + Space.s40, endIndent: Space.screen),
            _OwnBook(id: 'arrears', icon: AloIcons.schedule_rounded, title: l.khataArrears, hint: l.khataArrearsHint, route: '/khata/arrears'),
            const Divider(height: 1, indent: Space.screen + Space.s40, endIndent: Space.screen),
            _OwnBook(id: 'planner', icon: AloIcons.calendar_month_rounded, title: l.khataPlanner, hint: l.khataPlannerHint, route: '/khata/planner'),
          ]),
          if (books.isNotEmpty) ...[
            SliverToBoxAdapter(child: SectionHeader(l.khataBooks)),
            SliverList.separated(
              itemCount: books.length,
              separatorBuilder: (_, _) => const Divider(height: 1, indent: Space.screen + Space.s40, endIndent: Space.screen),
              itemBuilder: (_, i) => _BookRow(action: books[i]),
            ),
          ],
          // Room for the floating dock.
          const SliverToBoxAdapter(child: SizedBox(height: Sizes.dock + Space.s48)),
        ]),
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
        const SizedBox(height: Space.s2),
        FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: Text(value, style: AppTheme.tabular(t.titleMedium!), maxLines: 1)),
      ]),
    );
  }
}

/// One receipt of the day: time and method on the left, the member, the amount in its column on the right, and
/// whether the office has it.
class _ReceiptRow extends ConsumerWidget {
  const _ReceiptRow({required this.row});
  final CollectionRow row;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final method = PaymentMethodX.fromWire(row.method);
    final synced = _atOffice.contains(row.status);
    final state = synced ? l.khataAtOffice : l.khataOnPhone;
    return Semantics(
      button: true,
      label: l.khataReceiptA11y(row.customerName, f.words(row.amountPoisha), state),
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('khata-receipt-${row.clientId}'),
        onTap: () => context.push('/receipt/${row.clientId}'),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: Sizes.row2),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                width: 64,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(f.time(row.recordedAt), style: AppTheme.tabular(t.labelMedium!).copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: Space.s4),
                  Icon(methodIcon(method), size: 18, color: methodColor(method)),
                ]),
              ),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(row.customerName, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(row.receiptNo, style: AppTheme.mono(t.bodySmall!).copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: Space.s4),
                  StatusBadge(synced ? AppStatus.paid : AppStatus.pending, label: state, dense: true),
                ]),
              ),
              const SizedBox(width: Space.s8),
              MoneyText(row.amountPoisha, style: t.titleMedium),
            ]),
          ),
        ),
      ),
    );
  }
}

/// One of the Ledger's own books.
class _OwnBook extends StatelessWidget {
  const _OwnBook({required this.id, required this.icon, required this.title, required this.hint, required this.route});
  final String id;
  final IconData icon;
  final String title;
  final String hint;
  final String route;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListTile(
      key: ValueKey('khata-own-$id'),
      minTileHeight: Sizes.row2,
      leading: Icon(icon, color: cs.primary),
      title: Text(title),
      subtitle: PathText(hint),
      trailing: Icon(AloIcons.chevron_right_rounded, color: cs.onSurfaceVariant, size: 20),
      onTap: () => context.push(route),
    );
  }
}

/// A book another feature publishes (its quick action), as a plain row.
class _BookRow extends ConsumerWidget {
  const _BookRow({required this.action});
  final QuickActionDef action;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final cs = Theme.of(context).colorScheme;
    final count = action.badge?.call(ref) ?? 0;
    return ListTile(
      key: ValueKey('khata-book-${action.id}'),
      minTileHeight: Sizes.row2 - 8,
      leading: Icon(action.icon, color: cs.primary),
      title: Text(action.label(l)),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        if (count > 0) Badge(label: Text(f.num(count))),
        const SizedBox(width: Space.s8),
        Icon(AloIcons.chevron_right_rounded, color: cs.onSurfaceVariant, size: 20),
      ]),
      onTap: () => context.push(action.route),
    );
  }
}

class _RowSkeleton extends StatelessWidget {
  const _RowSkeleton();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget bar(double w, double h) => Container(width: w, height: h, decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: Radii.brSm));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.screen),
      child: Column(children: [
        for (var i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.s16),
            child: Row(children: [bar(48, 14), const SizedBox(width: Space.s16), Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: bar(150, 16))), bar(72, 16)]),
          ),
      ]),
    );
  }
}

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/format/digits.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/alo_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../collections/collections.dart';
import '../../customers/customers.dart';
import 'domain/khata_rules.dart';
import '../../../core/ui/paper.dart';

/// The members the books cover: the branch in view, without colleagues' members (the same scope as Home).
final _bookCustomersProvider = Provider<AsyncValue<List<Customer>>>((ref) {
  final scope = ref.watch(homeScopeUserIdProvider);
  return ref.watch(branchCustomersProvider).whenData((l) => [for (final c in l) if (!c.isOthers(scope) && !c.onlyReturned) c]);
});

/// The collection sheets (FR-MF-322), from the phone's members and today's collections on this phone.
final collectionSheetsProvider = Provider.family<AsyncValue<List<SamitySheet>>, String>((ref, lang) {
  final today = ref.watch(todayCollectionsProvider).value ?? const [];
  final collected = <String, int>{};
  for (final r in today) {
    collected[r.customerId] = (collected[r.customerId] ?? 0) + r.amountPoisha;
  }
  return ref.watch(_bookCustomersProvider).whenData((l) => buildSheets([
        for (final c in l)
          SheetMember(
            id: c.id,
            name: c.nameOf(lang),
            samityId: c.row.samityId,
            samityLabel: c.samityLabel(lang),
            installmentPoisha: c.installment ?? 0,
            dueToday: c.row.dueToday,
            overduePoisha: c.overdueAmount,
            outstandingPoisha: c.outstanding,
            collectedTodayPoisha: collected[c.id] ?? 0,
          ),
      ]));
});

/// Kicker + large title of a book page.
class _BookHeader extends StatelessWidget {
  const _BookHeader({required this.title, this.kicker});
  final String title;
  final String? kicker;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (kicker != null) Text(kicker!, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
        Semantics(header: true, child: Text(title, style: t.headlineMedium)),
      ]),
    );
  }
}

class _Fig extends StatelessWidget {
  const _Fig({required this.label, required this.value, this.color});
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
        const SizedBox(height: Space.s2),
        FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: Text(value, style: AppTheme.tabular(t.titleMedium!).copyWith(color: color), maxLines: 1)),
      ]),
    );
  }
}

/// A ruled strip of two or three figures.
class _FigStrip extends StatelessWidget {
  const _FigStrip(this.figs);
  final List<_Fig> figs;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.screen),
      child: Column(children: [
        Container(height: 1.5, color: cs.onSurface),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final (i, f) in figs.indexed) ...[if (i > 0) VerticalDivider(width: 1, color: cs.outlineVariant), Expanded(child: f)],
          ]),
        ),
        Container(height: 1, color: cs.outlineVariant),
      ]),
    );
  }
}

/// FR-MF-322 — the collection sheet: one row per samity with who paid today against who was due.
class CollectionSheetScreen extends ConsumerWidget {
  const CollectionSheetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final sheets = ref.watch(collectionSheetsProvider(lang));
    final list = sheets.value ?? const <SamitySheet>[];
    final expected = list.fold<int>(0, (s, x) => s + x.expectedTodayPoisha);
    final collected = list.fold<int>(0, (s, x) => s + x.collectedTodayPoisha);

    return Scaffold(
      appBar: paperAppBar(context),
      body: sheets.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => EmptyState(icon: AloIcons.error_outline_rounded, title: l.errorGeneric, body: ''),
        data: (_) => ListView(padding: const EdgeInsets.only(bottom: Space.s48), children: [
          _BookHeader(title: l.khataSheet, kicker: l.khataSheetKicker(f.num(list.where((s) => s.samityId != null).length))),
          if (list.isEmpty)
            EmptyState(icon: AloIcons.groups_rounded, title: l.khataSheetEmpty, body: l.khataSheetEmptyBody)
          else ...[
            _FigStrip([
              _Fig(label: l.khataSheetExpected, value: f.money(expected)),
              _Fig(label: l.khataSheetCollected, value: f.money(collected)),
              _Fig(label: l.khataSheetRemaining, value: f.money(expected > collected ? expected - collected : 0)),
            ]),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s8),
              child: Text(l.khataSheetFromPhone, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
            ),
            for (final (i, s) in list.indexed) ...[
              if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
              _SamityRow(sheet: s),
            ],
          ],
        ]),
      ),
    );
  }
}

class _SamityRow extends ConsumerWidget {
  const _SamityRow({required this.sheet});
  final SamitySheet sheet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final done = sheet.dueCount > 0 && sheet.paidCount >= sheet.dueCount;
    return InkWell(
      key: ValueKey('khata-samity-${sheet.samityId ?? 'none'}'),
      onTap: () => context.push('/khata/sheet/${Uri.encodeComponent(sheet.samityId ?? '-')}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Text(sheet.label ?? l.khataSheetNoSamity, style: t.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: Space.s8),
            MoneyText(sheet.collectedTodayPoisha, style: t.titleMedium),
          ]),
          const SizedBox(height: Space.s2),
          Row(children: [
            Expanded(
              child: Text(
                [l.khataSheetMembers(f.num(sheet.memberCount)), if (sheet.dueCount > 0) l.khataSheetPaidOf(f.num(sheet.paidCount), f.num(sheet.dueCount))].join(' · '),
                style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
            Text('${l.khataSheetExpected} ${f.money(sheet.expectedTodayPoisha)}', style: AppTheme.tabular(t.bodySmall!).copyWith(color: cs.onSurfaceVariant)),
          ]),
          if (sheet.expectedTodayPoisha > 0) ...[
            const SizedBox(height: Space.s8),
            LinearProgressIndicator(value: sheet.ratio, color: done ? context.semanticColors.success.fg : cs.primary),
          ],
        ]),
      ),
    );
  }
}

/// One samity's sheet: every member with the instalment, what came in today, and Collect.
class SamitySheetScreen extends ConsumerWidget {
  const SamitySheetScreen({super.key, required this.samityId});

  /// `-` = the members without a samity.
  final String samityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final access = ref.watch(accessProvider);
    final canCollect = access.flag('module.collections') && access.can(Perm.collectionRecord);
    final id = samityId == '-' ? null : samityId;
    final sheet = (ref.watch(collectionSheetsProvider(lang)).value ?? const <SamitySheet>[]).where((s) => s.samityId == id).firstOrNull;

    return Scaffold(
      appBar: paperAppBar(context),
      body: sheet == null
          ? EmptyState(icon: AloIcons.groups_rounded, title: l.khataSheetEmpty, body: l.khataSheetEmptyBody)
          : ListView(padding: const EdgeInsets.only(bottom: Space.s48), children: [
              _BookHeader(title: sheet.label ?? l.khataSheetNoSamity, kicker: '${l.khataSheet} · ${l.khataSheetMembers(f.num(sheet.memberCount))}'),
              _FigStrip([
                _Fig(label: l.khataSheetExpected, value: f.money(sheet.expectedTodayPoisha)),
                _Fig(label: l.khataSheetCollected, value: f.money(sheet.collectedTodayPoisha)),
                _Fig(label: l.khataSheetArrears, value: f.money(sheet.overduePoisha), color: sheet.overduePoisha > 0 ? context.statusColors.of(AppStatus.overdue).fg : null),
              ]),
              const SizedBox(height: Space.s8),
              for (final (i, m) in sheet.members.indexed) ...[
                if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                _MemberRow(member: m, no: i + 1, canCollect: canCollect),
              ],
            ]),
    );
  }
}

class _MemberRow extends ConsumerWidget {
  const _MemberRow({required this.member, required this.no, required this.canCollect});
  final SheetMember member;
  final int no;
  final bool canCollect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final b = Theme.of(context).brightness;
    final m = member;
    return InkWell(
      key: ValueKey('khata-member-${m.id}'),
      onTap: () => context.push('/customers/${m.id}'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.s12, Space.s12),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 32, child: Text(f.num(no), style: AppTheme.tabular(t.labelLarge!).copyWith(color: cs.onSurfaceVariant))),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(m.name, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
              if (m.installmentPoisha > 0) Text(l.khataSheetInstalment(f.money(m.installmentPoisha)), style: AppTheme.tabular(t.bodySmall!).copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: Space.s4),
              Wrap(spacing: Space.s4 + 2, runSpacing: Space.s4, children: [
                if (m.paidToday)
                  StatusBadge(AppStatus.paid, dense: true, label: '${l.khataSheetPaid} ${f.money(m.collectedTodayPoisha)}')
                else if (m.dueToday)
                  StatusBadge(AppStatus.dueToday, dense: true, label: l.khataSheetDue),
                if (m.overduePoisha > 0) StatusBadge(AppStatus.overdue, dense: true, label: '${l.khataSheetArrears} ${f.money(m.overduePoisha)}'),
                if (!m.paidToday && !m.dueToday && m.overduePoisha <= 0) Text(l.khataSheetNotDue, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ]),
          ),
          if (canCollect) ...[
            const SizedBox(width: Space.s8),
            FilledButton(
              key: ValueKey('khata-collect-${m.id}'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, Sizes.minTarget),
                padding: const EdgeInsets.symmetric(horizontal: Space.s16),
                backgroundColor: Lamp.tintOf(b),
                foregroundColor: b == Brightness.dark ? Lamp.dark : Lamp.ink,
              ),
              onPressed: () => context.push('/collect/${m.id}'),
              child: Text(l.actionCollect),
            ),
          ],
        ]),
      ),
    );
  }
}

/// FR-MF-323 — the arrears book: members who are late, hardest case first, with how long and how much.
class ArrearsScreen extends ConsumerWidget {
  const ArrearsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final all = ref.watch(_bookCustomersProvider);
    final groups = <ArrearsBucket, List<Customer>>{};
    for (final c in all.value ?? const <Customer>[]) {
      final b = arrearsBucketOf(daysOverdue: c.row.daysOverdue, maturedUnpaid: c.maturedUnpaid);
      if (b != null) groups.putIfAbsent(b, () => []).add(c);
    }
    for (final g in groups.values) {
      g.sort((a, b) => b.row.daysOverdue.compareTo(a.row.daysOverdue));
    }
    final count = groups.values.fold<int>(0, (s, g) => s + g.length);
    // A matured loan owes its whole balance; an instalment in arrears owes the arrears.
    int owed(Customer c) => c.maturedUnpaid ? c.outstanding : c.overdueAmount;
    final total = groups.values.fold<int>(0, (s, g) => s + g.fold<int>(0, (x, c) => x + owed(c)));
    String name(ArrearsBucket b) => switch (b) {
          ArrearsBucket.matured => l.payStateMaturedUnpaid,
          ArrearsBucket.over90 => l.khataBucketOver(f.num(90)),
          ArrearsBucket.d31to90 => l.khataBucketRange(f.num(31), f.num(90)),
          ArrearsBucket.d8to30 => l.khataBucketRange(f.num(8), f.num(30)),
          ArrearsBucket.d1to7 => l.khataBucketRange(f.num(1), f.num(7)),
        };
    final red = context.statusColors.of(AppStatus.overdue).fg;

    return Scaffold(
      appBar: paperAppBar(context),
      body: all.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => EmptyState(icon: AloIcons.error_outline_rounded, title: l.errorGeneric, body: ''),
        data: (_) => ListView(padding: const EdgeInsets.only(bottom: Space.s48), children: [
          _BookHeader(title: l.khataArrears, kicker: count == 0 ? null : l.khataArrearsKicker(f.num(count), f.money(total))),
          if (count == 0)
            EmptyState(icon: AloIcons.task_alt_rounded, title: l.khataArrearsNone, body: l.khataArrearsNoneBody)
          else
            for (final b in ArrearsBucket.values)
              if (groups[b] case final g?) ...[
                SectionHeader(name(b), count: f.num(g.length), color: red),
                for (final (i, c) in g.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                  InkWell(
                    key: ValueKey('khata-arrears-${c.id}'),
                    onTap: () => context.push('/customers/${c.id}'),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: Sizes.row2),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(c.nameOf(lang), style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                              Text(
                                [?c.samityLabel(lang), if (c.row.daysOverdue > 0) l.statusOverdueDays(f.daySpan(c.row.daysOverdue))].join(' · '),
                                style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ]),
                          ),
                          const SizedBox(width: Space.s8),
                          MoneyText(owed(c), style: t.titleMedium),
                        ]),
                      ),
                    ),
                  ),
                ],
              ],
        ]),
      ),
    );
  }
}

/// FR-MF-324 — the instalment planner. Advisory only: no interest or service charge, nothing saved, nothing sent.
class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  final _amount = TextEditingController();
  final _count = TextEditingController();
  PlanFrequency _frequency = PlanFrequency.weekly;

  @override
  void dispose() {
    _amount.dispose();
    _count.dispose();
    super.dispose();
  }

  /// Digits in either script; anything else is dropped.
  static int _int(String s) => int.tryParse(toLatinDigits(s).replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final taka = _int(_amount.text);
    final plan = planInstalments(totalPoisha: taka > 100000000 ? 0 : taka * 100, count: _int(_count.text), frequency: _frequency, firstDate: ref.watch(todayProvider));
    final digits = [FilteringTextInputFormatter.allow(RegExp(r'[0-9০-৯]')), LengthLimitingTextInputFormatter(9)];
    Widget label(String s) => Padding(padding: const EdgeInsets.only(bottom: Space.s4 + 2), child: Text(s, style: t.labelLarge));

    return Scaffold(
      appBar: paperAppBar(context),
      body: ListView(padding: const EdgeInsets.only(bottom: Space.s48), children: [
        _BookHeader(title: l.khataPlanner),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            InfoBanner(icon: AloIcons.info_outline_rounded, text: l.khataPlannerNote),
            const SizedBox(height: Space.s20),
            label(l.khataPlannerAmount),
            TextField(
              key: const Key('planner-amount'),
              controller: _amount,
              keyboardType: TextInputType.number,
              inputFormatters: digits,
              style: AppTheme.tabular(t.titleLarge!),
              decoration: const InputDecoration(prefixText: '৳ '),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: Space.s16),
            label(l.khataPlannerCount),
            TextField(
              key: const Key('planner-count'),
              controller: _count,
              keyboardType: TextInputType.number,
              inputFormatters: [digits.first, LengthLimitingTextInputFormatter(3)],
              style: AppTheme.tabular(t.titleLarge!),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: Space.s16),
            label(l.khataPlannerFrequency),
            SegmentedButton<PlanFrequency>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: PlanFrequency.weekly, label: Text(l.khataPlannerWeekly)),
                ButtonSegment(value: PlanFrequency.fortnightly, label: Text(l.khataPlannerFortnightly)),
                ButtonSegment(value: PlanFrequency.monthly, label: Text(l.khataPlannerMonthly)),
              ],
              selected: {_frequency},
              onSelectionChanged: (s) => setState(() => _frequency = s.first),
            ),
          ]),
        ),
        const SizedBox(height: Space.s24),
        if (plan.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen),
            child: Text(l.khataPlannerEmpty, key: const Key('planner-empty'), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
          )
        else ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.khataPlannerEach, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
              MoneyText(plan.first.amountPoisha, key: const Key('planner-each'), style: t.displayMedium),
              Text(f.words(plan.first.amountPoisha), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: Space.s12),
            ]),
          ),
          _FigStrip([
            _Fig(label: l.khataPlannerLast, value: f.money(plan.last.amountPoisha)),
            _Fig(label: l.khataPlannerEnds, value: f.date(plan.last.date, withYear: true)),
          ]),
          SectionHeader(l.khataPlannerSchedule, count: f.num(plan.length)),
          for (final (i, p) in plan.indexed) ...[
            if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
              child: Row(children: [
                SizedBox(width: 96, child: Text(l.khataPlannerLineNo(f.num(p.no)), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant))),
                Expanded(child: Text(f.date(p.date, withYear: true), style: AppTheme.tabular(t.bodyLarge!))),
                MoneyText(p.amountPoisha, style: t.titleSmall),
              ]),
            ),
          ],
        ],
      ]),
    );
  }
}

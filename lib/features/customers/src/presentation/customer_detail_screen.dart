import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/api/api_models.dart';
import '../../../../core/db/app_database.dart';
import '../../../../core/feature/feature_manifest.dart';
import '../../../../core/permissions/permission_service.dart';
import '../../../../core/providers.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/status_colors.dart';
import '../../../../core/theme/tag_colors.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/time/clock.dart';
import '../../../../core/ui/back_button.dart';
import '../../../../core/ui/common.dart';
import '../../../../core/ui/erp_freshness.dart';
import '../../../../core/ui/money_text.dart';
import '../../../../core/ui/status_badge.dart';
import '../../../../core/ui/tag_mark.dart';
import '../../../../l10n/app_localizations.dart';
import '../contact_attempts.dart';
import '../customer_refresh.dart';
import '../pin_correction.dart';
import 'samity_ui.dart';
import '../customer_providers.dart';
import '../data/customer_repository.dart';
import '../domain/bad_tag.dart';
import '../domain/customer.dart';
import '../domain/month_people.dart';
import '../domain/phones.dart';
import '../domain/returned_plan.dart';
import '../domain/schedule.dart';
import '../domain/work_marks.dart';
import '../phone_numbers.dart';
import 'passbook.dart';
import 'bad_tag_frame.dart';
import 'invoice_kind_label.dart';
import 'secondary_address_ui.dart';
import 'returned_mark.dart';
import '../../../../core/ui/paper.dart';

Future<void> launchCall(String phone) => launchUrl(Uri(scheme: 'tel', path: phone));

/// Opens an external maps app (FR-M-013); no in-app turn-by-turn.
Future<void> launchNavigate(double lat, double lng, String label) async {
  final geo = Uri.parse('geo:$lat,$lng?q=$lat,$lng(${Uri.encodeComponent(label)})');
  if (!await launchUrl(geo)) {
    await launchUrl(Uri.parse('https://www.google.com/maps/dir/?api=1&destination=$lat,$lng'), mode: LaunchMode.externalApplication);
  }
}

class CustomerDetailScreen extends ConsumerWidget {
  const CustomerDetailScreen({super.key, required this.customerId, this.initialAction});
  final String customerId;

  /// Customer action id to open once (e.g. `promise` after a receipt).
  final String? initialAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = ref.watch(customerProvider(customerId));
    return c.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (_, _) => Scaffold(body: Center(child: Text(l.errorGeneric))),
      data: (customer) => customer == null ? Scaffold(appBar: paperAppBar(context), body: EmptyState(icon: AloIcons.person_search_rounded, title: l.customersEmpty, body: '')) : _Detail(customer: customer, initialAction: initialAction),
    );
  }
}

class _Detail extends ConsumerStatefulWidget {
  const _Detail({required this.customer, this.initialAction});
  final Customer customer;
  final String? initialAction;
  @override
  ConsumerState<_Detail> createState() => _DetailState();
}

class _DetailState extends ConsumerState<_Detail> {
  bool _actionRun = false;
  bool _refreshing = false;
  final _pull = GlobalKey<RefreshIndicatorState>();

  /// FR-M-063: the reload button and pull down both ask the server for this customer, then sync.
  Future<void> _refresh() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    final r = await ref.read(customerRefreshServiceProvider).refresh(widget.customer.id);
    if (!mounted) return;
    setState(() => _refreshing = false);
    final l = AppLocalizations.of(context);
    final (text, icon) = switch (r.outcome) {
      CustomerRefreshOutcome.ok => _freshText(l, r.freshness),
      CustomerRefreshOutcome.offline => (l.customerRefreshOffline, AloIcons.cloud_off_rounded),
      CustomerRefreshOutcome.busy => (l.customerRefreshBusy, AloIcons.hourglass_top_rounded),
      CustomerRefreshOutcome.notFound => (l.customerRefreshNotFound, AloIcons.error_outline_rounded),
      CustomerRefreshOutcome.denied => (l.customerRefreshDenied, AloIcons.block_rounded),
      CustomerRefreshOutcome.failed => (l.customerRefreshFailed(r.code ?? '—'), AloIcons.error_outline_rounded),
    };
    showAppSnack(context, text, icon: icon);
  }

  /// FR-M-088: "ERP থেকে · এইমাত্র", or how old the server's copy is when the ERP did not answer.
  (String, IconData) _freshText(AppLocalizations l, CustomerFreshness? fr) {
    if (fr == null) return (l.customerRefreshDone, AloIcons.check_circle_rounded);
    final f = ref.read(fmtProvider);
    final now = ref.read(clockProvider).nowUtc();
    final at = fr.erpFetchedAt;
    if (fr.fromErp) return (l.customerFreshErp(at == null ? l.erpAgeJustNow : erpAgeText(l, f, at, now)), AloIcons.check_circle_rounded);
    if (at == null) return (l.freshPullErpDownNoTime, AloIcons.cloud_off_rounded);
    final age = erpAgeText(l, f, at, now);
    return fr.reason == 'not_in_erp'
        ? (l.customerFreshNotInErp(age), AloIcons.error_outline_rounded)
        : (l.freshPullErpDown(age), AloIcons.cloud_off_rounded);
  }

  @override
  Widget build(BuildContext context) {
    final customer = widget.customer;
    final lang = Localizations.localeOf(context).languageCode;
    final cs = Theme.of(context).colorScheme;
    final access = ref.watch(accessProvider);
    final manifests = ref.watch(featureManifestsProvider);
    final actions = [
      for (final m in manifests)
        if (access.flag(m.flag))
          for (final a in m.customerActions)
            if (access.can(a.permission)) a,
    ]..sort((a, b) => a.order.compareTo(b.order));
    final ctx = CustomerActionContext(customerId: customer.id, customerName: customer.nameOf(lang));
    // FR-M-086: sections other features add to the page (Promise history), in their order.
    final sections = [
      for (final m in manifests)
        if (access.flag(m.flag))
          for (final x in m.customerSections)
            if (x.permission == null || access.can(x.permission!)) x,
    ]..sort((a, b) => a.order.compareTo(b.order));
    final primary = actions.where((a) => a.primary).toList();
    final secondary = actions.where((a) => !a.primary).toList();
    if (!_actionRun && widget.initialAction != null) {
      _actionRun = true;
      final a = actions.where((a) => a.id == widget.initialAction).firstOrNull;
      if (a != null) WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) a.onTap(context, ref, ctx); });
    }

    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final b = Theme.of(context).brightness;
    final shownSecondary = secondary.take(secondary.length > 3 ? 2 : 3).toList();
    return Scaffold(
      body: RefreshIndicator(
        key: _pull,
        onRefresh: _refresh,
        child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            // Owner request 2026-11-23: a bigger back button with a tonal background and a visible ripple.
            automaticallyImplyLeading: false,
            leading: Navigator.of(context).canPop() ? const AppBackButton() : null,
            leadingWidth: Sizes.minTarget + Space.s16 + Space.s8,
            titleSpacing: Navigator.of(context).canPop() ? Space.s4 : Space.screen,
            // The member's code as the kicker over the name (design guide §4.1), in the mono face.
            title: Text(customer.code, style: AppTheme.mono(t.labelLarge!).copyWith(color: cs.onSurfaceVariant)),
            actions: [
              IconButton(
                tooltip: l.customerRefresh,
                // Same as pulling down: the indicator shows while the server is asked.
                onPressed: _refreshing ? null : () => _pull.currentState?.show() ?? _refresh(),
                icon: _refreshing
                    ? const SizedBox.square(dimension: Space.s20, child: CircularProgressIndicator(strokeWidth: 2.5))
                    : const Icon(AloIcons.refresh_rounded),
              ),
              const SizedBox(width: Space.s8),
            ],
          ),
          SliverToBoxAdapter(child: _Header(customer: customer)),
          // The page of the passbook: sections on the paper, each under a ruled head; no stack of cards.
          SliverList.list(children: [
            if (customer.badTag?.source == BadTagSource.visit) _Pad(top: Space.s16, child: _RunawayVisitCard(customer: customer)),
            if (customer.tagged || customer.row.badSuggested) _Pad(top: Space.s12, child: _TagCard(customer: customer)),
            if (customer.row.openPromiseDate != null) _Pad(top: Space.s12, child: _PromiseCard(customer: customer)),
            _Contact(customer: customer),
            _MonthCard(customer: customer),
            if (customer.guarantor != null) _GuarantorCard(customer: customer),
            for (final x in sections) _Pad(top: Space.s16, child: x.builder(context, customer.id)),
            _Plans(customerId: customer.id),
            // FR-M-085: invoices returned in the ERP, apart from the counted ones; never collectable.
            _ReturnedPlans(customerId: customer.id),
            _Timeline(customerId: customer.id),
            const SizedBox(height: Space.s48),
          ]),
        ],
        ),
      ),
      // The actions float over the paper in the dock's language: a paper pill, the others as icon and word, and
      // Collect as the marigold pill.
      bottomNavigationBar: actions.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.only(bottom: Space.s12),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Space.s16, Space.s8, Space.s16, 0),
                child: Container(
                  key: const Key('detail-action-bar'),
                  constraints: const BoxConstraints(minHeight: Sizes.dock),
                  padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s8),
                  decoration: BoxDecoration(
                    color: b == Brightness.dark ? cs.surfaceContainerHigh : cs.surface,
                    borderRadius: const BorderRadius.all(Radius.circular(Radii.full)),
                    border: Border.all(color: cs.outlineVariant),
                    boxShadow: Shadows.of(b, Shadows.dock),
                  ),
                  child: Row(
                  children: [
                    for (final a in shownSecondary)
                      Expanded(
                        child: _SecondaryAction(icon: a.icon, label: a.label(context), onTap: () => a.onTap(context, ref, ctx)),
                      ),
                    if (secondary.length > 3)
                      Expanded(
                        child: _SecondaryAction(
                          icon: AloIcons.more_horiz_rounded,
                          label: AppLocalizations.of(context).actionMore,
                          onTap: () => showModalBottomSheet<void>(
                            context: context,
                            useSafeArea: true,
                            builder: (sheet) => SafeArea(
                              child: Column(mainAxisSize: MainAxisSize.min, children: [
                                for (final (i, a) in secondary.skip(2).indexed) ...[
                                  if (i > 0) const RowRule(indent: Space.screen + Space.s40),
                                  ListTile(
                                    minTileHeight: 56,
                                    leading: Icon(a.icon, color: cs.primary),
                                    title: Text(a.label(context)),
                                    onTap: () {
                                      Navigator.of(sheet).pop();
                                      a.onTap(context, ref, ctx);
                                    },
                                  ),
                                ],
                                const SizedBox(height: Space.s8),
                              ]),
                            ),
                          ),
                        ),
                      ),
                    if (primary.isNotEmpty) ...[
                      if (secondary.isNotEmpty) const SizedBox(width: Space.s4),
                      Expanded(
                        flex: 2,
                        child: FilledButton.icon(
                          onPressed: () => primary.first.onTap(context, ref, ctx),
                          style: FilledButton.styleFrom(
                            backgroundColor: Lamp.of(b),
                            foregroundColor: Lamp.ink,
                            minimumSize: const Size(0, 52),
                            padding: const EdgeInsets.symmetric(horizontal: Space.s12),
                            textStyle: t.labelLarge!.copyWith(fontWeight: FontWeight.w700),
                          ),
                          icon: Icon(primary.first.icon),
                          label: Text(primary.first.label(context), maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                  ],
                  ),
                ),
              ),
            ),
    );
  }
}

/// A body inside the page margin.
class _Pad extends StatelessWidget {
  const _Pad({required this.child, this.top = 0});
  final Widget child;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(padding: EdgeInsets.fromLTRB(Space.screen, top, Space.screen, 0), child: child);
}

/// A secondary action of the floating bar: icon over its word, no box (the dock's places look the same).
class _SecondaryAction extends StatelessWidget {
  const _SecondaryAction({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      type: MaterialType.transparency,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: cs.primary),
              Text(label, style: Theme.of(context).textTheme.labelSmall!.copyWith(color: cs.onSurface), maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
    );
  }
}

/// Branch and assignee (contract 1.19.0): staff see the whole branch, so a
/// colleague's or an unassigned customer says whose it is.
class _OwnerRow extends ConsumerWidget {
  const _OwnerRow({required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final me = ref.watch(myCustomerUserIdProvider);
    final branch = customer.branchName(lang);
    final owner = customer.isMine(me)
        ? l.customerAssignedToMe
        : customer.row.assigneeId == null
            ? l.customerUnassigned
            : l.customerAssignedTo(customer.assigneeName ?? '—');
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: const EdgeInsets.only(top: 2), child: Icon(AloIcons.storefront_rounded, size: 18, color: cs.onSurfaceVariant)),
        const SizedBox(width: Space.s4),
        Expanded(child: Text([if (branch != null) l.customerBranch(branch), owner].join(' · '), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
      ],
    );
  }
}

/// The head of the member's page (design guide §4.1): the name as the headline, father's name, the samity line and
/// the stamps; then the outstanding as the display figure with when it was last read, the money still on the
/// phone in the `pending` tone, and the instalment / arrears on a ruled strip.
class _Header extends ConsumerWidget {
  const _Header({required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final today = ref.watch(todayProvider);
    // FR-M-081: a bad-tag customer's header sits in the frame of its tag kind; the frame's chip says what the
    // plain "tagged" badge said.
    final bad = customer.badTag;
    final badges = [for (final b in customer.badges(today)) if (bad == null || b != AppStatus.tagged) b];
    final father = customer.row.fatherName?.trim();
    final pending = customer.row.pendingFieldPoisha;
    final pendingStyle = context.statusColors.of(AppStatus.pending);
    final stamps = [
      for (final b in badges)
        StatusBadge(b, label: b == AppStatus.overdue ? l.statusOverdueDays(f.daySpan(customer.row.daysOverdue)) : null),
      // FR-M-085: an invoice of this customer was returned in the ERP.
      if (customer.hasReturned) const ReturnedCustomerMark(dense: false),
      if (customer.erpRisk != null) _ErpRiskChip(risk: customer.erpRisk!),
    ];
    final body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // FR-M-066: the open invoices by type at the right of the name ("১ কিস্তি · ২ বাকি").
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Semantics(header: true, child: Text(customer.row.nameBn, style: t.headlineMedium))),
              if (!customer.kinds.isEmpty) ...[
                const SizedBox(width: Space.s8),
                Padding(
                  padding: const EdgeInsets.only(top: Space.s8),
                  child: InvoiceKindLabel(key: const Key('header-kinds'), kinds: customer.kinds, counted: true),
                ),
              ],
            ],
          ),
          if (customer.row.nameEn != null) Text(customer.row.nameEn!, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
          if (father != null && father.isNotEmpty) Text(l.cust2Father(father), key: const Key('header-father'), style: t.bodyMedium),
          // FR-MF-230: the member's samity, when there is one.
          SamityLine(customer: customer),
          if (ref.watch(multiBranchProvider) || !customer.isMine(ref.watch(myCustomerUserIdProvider))) ...[
            const SizedBox(height: Space.s4),
            _OwnerRow(customer: customer),
          ],
          if (stamps.isNotEmpty) ...[
            const SizedBox(height: Space.s12),
            Wrap(spacing: Space.s8, runSpacing: Space.s8, children: stamps),
          ],
          // Owner request 2026-12-03: the open invoices' numbers near the top, in a highlight colour.
          if (customer.invoiceNos.isNotEmpty) ...[
            const SizedBox(height: Space.s8),
            Wrap(
              key: const Key('header-invoices'),
              spacing: Space.s8,
              runSpacing: Space.s8,
              children: [for (final no in customer.invoiceNos) InvoiceNoChip(no: no)],
            ),
          ],
          const SizedBox(height: Space.s20),
          // Money is the largest thing on the page: the server's outstanding, never a figure made on the phone.
          Text(l.detailOutstanding, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: MoneyText(customer.outstanding, key: const Key('detail-outstanding'), style: t.displayMedium),
          ),
          if (customer.row.erpFetchedAt != null)
            Text(l.detailAsOfErp(f.dateTime(customer.row.erpFetchedAt!)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
          if (pending > 0) ...[
            const SizedBox(height: Space.s4),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(padding: const EdgeInsets.only(top: 2), child: Icon(AloIcons.cloud_upload_rounded, size: 18, color: pendingStyle.fg)),
              const SizedBox(width: Space.s8),
              Expanded(
                child: Text(
                  l.detailPendingField(f.money(pending)),
                  key: const Key('detail-pending-line'),
                  style: t.bodyMedium!.copyWith(color: pendingStyle.fg, fontWeight: FontWeight.w600),
                ),
              ),
            ]),
          ],
          if (customer.overdueAmount > 0 || customer.installment != null) ...[
            const SizedBox(height: Space.s12),
            FigureStrip(closed: true, compact: true, figures: [
              if (customer.installment != null) Figure.text(label: l.detailInstallment, value: f.money(customer.installment!)),
              if (customer.overdueAmount > 0)
                Figure.text(label: l.statusOverdue, value: f.money(customer.overdueAmount), color: context.statusColors.of(AppStatus.overdue).fg),
            ]),
          ],
        ],
      );
    if (bad == null) {
      return Padding(padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s4), child: body);
    }
    return Container(
      key: const Key('detail-header-framed'),
      padding: const EdgeInsets.only(bottom: Space.s4),
      child: TagFrame(
        kind: bad.kind,
        radius: Radii.lg,
        inset: Space.s12,
        semanticsLabel: badTagSemantics(l, bad),
        child: Padding(padding: const EdgeInsets.fromLTRB(Space.s8, Space.s8, Space.s8, Space.s12), child: body),
      ),
    );
  }
}

/// "Contact & address": where the member lives, how to get there, every phone number as a row with a call mark,
/// and the way to the door (navigate, or set the pin).
class _Contact extends ConsumerWidget {
  const _Contact({required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final phones = customer.phoneList;
    final access = ref.watch(accessProvider);
    final canPropose = access.flag('module.customers') && access.can(Perm.customerLocationPropose);
    final VoidCallback? onWay = customer.hasPin
        ? () => launchNavigate(customer.row.lat!, customer.row.lng!, customer.row.nameBn)
        : (canPropose ? () => openPinCorrection(context, customer.id) : null);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionHeader(l.cust2Contact),
      // FR-M-101 (contract 1.65.0): the ERP address (always shown, labelled) and the second address kept in the
      // field system, with who added it, the open request and the actions.
      _Pad(child: Padding(padding: const EdgeInsets.symmetric(vertical: Space.s8), child: CustomerAddresses(customer: customer))),
      if (customer.directions != null) ...[
        const RowRule(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.only(top: 2), child: Icon(AloIcons.signpost_rounded, size: 20, color: cs.onSurfaceVariant)),
              const SizedBox(width: Space.s12),
              Expanded(
                child: Semantics(
                  label: l.detailDirections,
                  child: Text(customer.directions!, style: t.bodyMedium),
                ),
              ),
            ],
          ),
        ),
      ],
      if (phones.isNotEmpty) _PhonesRow(customer: customer, phones: phones),
      // FR-M-037: add more numbers (several at once); they are kept in the field system, not in the ERP.
      if (access.can(Perm.customerPhoneManage) && phoneRoom(phones) > 0) ...[
        const RowRule(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.s8),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => showAddPhonesSheet(context, customerId: customer.id, existing: phones),
              icon: const Icon(AloIcons.add_call),
              label: Text(l.phoneAddNumber),
            ),
          ),
        ),
      ],
      const RowRule(),
      // The way to the door: one row, the whole of it the target.
      InkWell(
        key: const Key('detail-way'),
        onTap: onWay,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: Sizes.primaryButton),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s8),
            child: Row(children: [
              Icon(customer.hasPin ? AloIcons.directions_rounded : AloIcons.add_location_alt_rounded, size: 22, color: onWay == null ? cs.onSurfaceVariant : cs.primary),
              const SizedBox(width: Space.s12),
              Expanded(
                child: Text(
                  customer.hasPin ? l.actionNavigate : (canPropose ? l.actionSetLocation : l.filterNoPin),
                  style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600, color: onWay == null ? cs.onSurfaceVariant : null),
                ),
              ),
              if (onWay != null) Icon(AloIcons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant),
            ]),
          ),
        ),
      ),
      _Pad(child: PinProposalStatus(customerId: customer.id)),
    ]);
  }
}

/// All phone numbers of the customer (FR-M-037) as ledger rows: the ERP's first, marked "ERP" (the main one in
/// the primary colour), then the ones added in the field, marked "added" with whose number it is; one still
/// waiting to reach the server shows a cloud icon. Each row calls the number and logs the attempt by its index
/// (never the number).
class _PhonesRow extends ConsumerWidget {
  const _PhonesRow({required this.customer, required this.phones});
  final Customer customer;
  final List<CustomerPhone> phones;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final numbers = [for (final p in phones) p.number];
    // FR-M-053: an added number that reached the server can be removed again (online; ERP numbers never).
    final canRemove = ref.watch(accessProvider).can(Perm.customerPhoneManage);
    // A single ERP number needs no mark saying where it is from.
    final single = phones.length == 1 && phones.first.fromErp;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < phones.length; i++) ...[
          const RowRule(),
          InkWell(
            onTap: () => callAndLog(context, ref, customerId: customer.id, phones: numbers, index: i),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: Sizes.primaryButton),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, Space.s4, Space.screen, Space.s4),
                child: Row(children: [
                  Expanded(
                    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(f.num(phones[i].number), style: AppTheme.tabular(t.bodyLarge!).copyWith(fontWeight: FontWeight.w600)),
                      if (phones[i].label != null) Text(phones[i].label!, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ]),
                  ),
                  if (phones[i].pending) ...[
                    Icon(AloIcons.cloud_upload_outlined, size: 18, color: cs.onSurfaceVariant, semanticLabel: l.phonePending),
                    const SizedBox(width: Space.s8),
                  ],
                  if (!single)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: 2),
                      decoration: BoxDecoration(
                        color: phones[i].primary ? cs.primaryContainer : (phones[i].fromErp ? cs.surfaceContainerHighest : cs.secondaryContainer),
                        borderRadius: Radii.brSm,
                      ),
                      child: Text(
                        phones[i].fromErp ? l.phoneErpPrimary : l.phoneAdded,
                        style: t.labelSmall!.copyWith(color: phones[i].primary ? cs.onPrimaryContainer : (phones[i].fromErp ? cs.onSurfaceVariant : cs.onSecondaryContainer)),
                      ),
                    ),
                  if (canRemove && !phones[i].fromErp && !phones[i].pending)
                    IconButton(
                      key: Key('phone-remove-${phones[i].number}'),
                      tooltip: l.phoneRemove,
                      onPressed: () => confirmRemovePhone(context, ref, customerId: customer.id, phone: phones[i]),
                      icon: const Icon(AloIcons.delete_outline_rounded),
                    ),
                  const SizedBox(width: Space.s8),
                  // The call mark; the whole row is the target.
                  ExcludeSemantics(
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: cs.secondaryContainer, shape: BoxShape.circle),
                      child: Icon(AloIcons.call_rounded, size: 20, color: cs.primary),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Guarantor's name and phone with a one-tap call (FR-M-029). The call is
/// logged with `target: guarantor` and shows on the timeline.
class _GuarantorCard extends ConsumerWidget {
  const _GuarantorCard({required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final g = customer.guarantor!;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionHeader(l.detailGuarantor),
      Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s4, Space.screen, Space.s4),
        child: Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(g.name.isEmpty ? l.guarantorNoName : g.name, style: t.titleMedium),
                if (g.phone.isNotEmpty) Text(f.num(g.phone), style: AppTheme.tabular(t.bodyLarge!).copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
            const SizedBox(width: Space.s12),
            if (g.canCall)
              Tooltip(
                message: l.guarantorCall,
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget), padding: const EdgeInsets.symmetric(horizontal: Space.s16)),
                  onPressed: () => callGuarantorAndLog(context, ref, customerId: customer.id, phone: g.phone),
                  icon: const Icon(AloIcons.call_rounded),
                  label: Text(l.guarantorCallShort),
                ),
              )
            else
              Flexible(child: Text(l.guarantorNoPhone, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), textAlign: TextAlign.end)),
          ],
        ),
      ),
    ]);
  }
}

class _TagCard extends ConsumerWidget {
  const _TagCard({required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final f = ref.watch(fmtProvider);
    if (customer.tagged) {
      final info = customer.row.tagReason == null ? const <String, dynamic>{} : jsonDecode(customer.row.tagReason!) as Map<String, dynamic>;
      final by = l.detailTaggedBy((info['setBy'] as String?) ?? '—', (info['reason'] as String?) ?? '');
      // FR-M-081: a bad or legal tag is shown in its kind's colours with the reason and the level in words;
      // a watch tag keeps the plain tagged look.
      final kind = tagKindOf(state: customer.row.tagState, severity: customer.row.tagSeverity, reasonCode: customer.row.tagReasonCode);
      if (kind == null) {
        final st = context.statusColors.of(AppStatus.tagged);
        return PassbookNote(
          icon: AloIcons.flag_rounded,
          fg: st.fg,
          bg: st.bg,
          child: Text(by, style: t.bodyMedium!.copyWith(color: st.fg, fontWeight: FontWeight.w600)),
        );
      }
      final st = context.tagColors.of(kind);
      final reason = tagKindForReason(customer.row.tagReasonCode);
      final level = customer.row.tagSeverity == 'legal' ? l.tagSeverityLegal : l.tagSeverityBad;
      return PassbookNote(
        key: const Key('detail-tag-card'),
        icon: tagKindIcon(kind),
        fg: st.fg,
        bg: st.bg,
        stroke: TagFrame.strokeOf(context, kind),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // "দীর্ঘদিন বকেয়া · খারাপ"; a tag with no known reason says only its level.
          Text(reason == TagKind.other ? level : '${tagKindLabel(l, reason)} · $level', style: t.titleSmall!.copyWith(color: st.fg)),
          const SizedBox(height: Space.s2),
          Text(by, style: t.bodyMedium!.copyWith(color: st.fg)),
        ]),
      );
    }
    final st = context.statusColors.of(AppStatus.badSuggested);
    final info = customer.row.badReasonJson == null ? const <String, dynamic>{} : jsonDecode(customer.row.badReasonJson!) as Map<String, dynamic>;
    return PassbookNote(
      icon: AloIcons.outlined_flag_rounded,
      fg: st.fg,
      bg: st.bg,
      dashed: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.detailBadSuggestion, style: t.titleSmall!.copyWith(color: st.fg)),
        const SizedBox(height: 2),
        Text(
          l.detailBadSuggestionBody(
            info['finalDueDate'] == null ? '—' : f.date(info['finalDueDate'] as String, withYear: true),
            f.money(((info['outstandingPoisha'] as num?) ?? customer.outstanding).toInt()),
          ),
          style: t.bodyMedium!.copyWith(color: st.fg),
        ),
      ]),
    );
  }
}

/// The latest visit says runaway (FR-M-081): why the header carries the পলাতক frame without (or besides) a tag.
class _RunawayVisitCard extends ConsumerWidget {
  const _RunawayVisitCard({required this.customer});
  final Customer customer;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final st = context.tagColors.of(TagKind.absconded);
    final at = customer.lastVisit?.at;
    return PassbookNote(
      key: const Key('detail-runaway-visit'),
      icon: tagKindIcon(TagKind.absconded),
      fg: st.fg,
      bg: st.bg,
      stroke: TagFrame.strokeOf(context, TagKind.absconded),
      child: Text(
        l.detailRunawayVisit(at == null ? '—' : ref.watch(fmtProvider).dateTime(at.toUtc())),
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: st.fg, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _PromiseCard extends ConsumerWidget {
  const _PromiseCard({required this.customer});
  final Customer customer;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final st = context.statusColors.of(AppStatus.promised);
    return PassbookNote(
      icon: AloIcons.handshake_rounded,
      fg: st.fg,
      bg: st.bg,
      child: Text(
        l.detailOpenPromise(f.money(customer.row.openPromisePoisha ?? 0), f.date(customer.row.openPromiseDate!)),
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: st.fg, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// "This month" (FR-M-038): was the customer visited, is there money in the
/// ERP or still waiting for it (two separate lines, never one sum), is a
/// promise open, and how many invoices there are. All from the phone's own
/// data, so it is right at once after a visit or a collection, also offline.
class _MonthCard extends ConsumerWidget {
  const _MonthCard({required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final sc = context.statusColors;
    final sem = context.semanticColors;
    final m = workMarksFor(ref, customer);
    final paid = ref.watch(paidThisMonthProvider.select((x) => x.value?[customer.id] ?? 0));
    final plans = ref.watch(customerPlansProvider(customer.id)).value ?? const <PlanWithSchedule>[];
    final invoices = plans.where((p) => p.plan.status != 'cancelled').toList();
    final lastVisit = customer.row.lastVisitAt;
    // FR-M-068: who did each, from the names on the phone; a name the phone does not have is left out.
    final who = ref.watch(monthPeopleProvider(customer.id)).value ?? MonthPeople.none;
    final promiseAmount = customer.row.openPromisePoisha;
    String? name(Who? w) => w == null ? null : [w.office ? l.monthOffice : w.name, if (w.more > 0) l.monthMore(f.num(w.more))].join(' ');
    final visitBy = name(who.visitBy);
    final paidBy = name(who.paidBy);
    final pendingBy = name(who.pendingBy);
    final promiseBy = name(who.promiseBy);
    Widget line(IconData icon, Color color, String text) => ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s8),
            child: Row(children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: Space.s12),
              Expanded(child: Text(text, style: t.bodyMedium!.copyWith(color: color == cs.outline ? cs.onSurfaceVariant : null))),
            ]),
          ),
        );
    final lines = [
      switch (m.visit) {
        VisitMark.today => line(AloIcons.directions_walk_rounded, sem.success.fg,
            visitBy == null ? l.marksVisitToday : '${l.monthVisitWho(visitBy)} · ${l.monthToday}'),
        VisitMark.month => line(AloIcons.directions_walk_rounded, sem.info.fg,
            visitBy == null ? l.monthLastVisit(f.date(businessDateOf(lastVisit!))) : '${l.monthVisitWho(visitBy)} · ${f.date(businessDateOf(lastVisit!))}'),
        VisitMark.none => line(AloIcons.directions_walk_rounded, cs.outline, l.marksVisitNone),
      },
      // ERP money of the month, with the collector the ERP recorded (an office payment: the person it names).
      if (paid > 0) line(AloIcons.payments_rounded, sc.of(AppStatus.paid).fg, [l.monthPaidAmount(f.money(paid)), ?paidBy].join(' · ')),
      if (customer.row.pendingFieldPoisha > 0) line(AloIcons.cloud_upload_outlined, sc.of(AppStatus.pending).fg, [l.monthPending(f.money(customer.row.pendingFieldPoisha)), ?pendingBy].join(' · ')),
      if (paid == 0 && customer.row.pendingFieldPoisha == 0) line(AloIcons.payments_rounded, cs.outline, l.marksPaidNone),
      if (customer.row.openPromiseDate != null)
        line(
          AloIcons.handshake_rounded,
          sc.of(AppStatus.promised).fg,
          promiseAmount == null
              ? [l.monthPromise(f.date(customer.row.openPromiseDate!)), ?promiseBy].join(' · ')
              : [l.monthPromiseAmount(f.money(promiseAmount)), ?promiseBy, f.date(customer.row.openPromiseDate!)].join(' · '),
        )
      else
        line(AloIcons.handshake_rounded, cs.outline, l.marksPromiseNone),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionHeader(l.monthTitle),
      if (invoices.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s4),
          child: Text(
            l.monthInvoices(f.num(invoices.length), f.num(invoices.where((p) => p.collectable).length)),
            style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
          ),
        ),
      for (final (i, x) in lines.indexed) ...[
        if (i > 0) const RowRule(indent: Space.screen + Space.s32),
        x,
      ],
    ]);
  }
}

/// The member's loans, each one a page of the passbook (design guide §4.2): its number in mono, the dates, the
/// three figures on a ruled strip, and the instalment lines as rows. The one sheet of the page.
class _Plans extends ConsumerWidget {
  const _Plans({required this.customerId});
  final String customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final plans = ref.watch(customerPlansProvider(customerId)).value ?? const <PlanWithSchedule>[];
    if (plans.isEmpty) return const SizedBox.shrink();
    return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(l.detailPlans),
          for (final p in sortedPlans(plans))
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.cardGap),
              child: AppCard(
              padding: EdgeInsets.zero,
              child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                initiallyExpanded: plans.length == 1,
                tilePadding: const EdgeInsets.fromLTRB(Space.s16, Space.s4, Space.s12, 0),
                childrenPadding: const EdgeInsets.fromLTRB(Space.s16, 0, Space.s16, Space.s12),
                expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                iconColor: cs.onSurfaceVariant,
                collapsedIconColor: cs.onSurfaceVariant,
                title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (p.plan.invoiceNo != null) Text(p.plan.invoiceNo!, style: AppTheme.mono(t.labelLarge!).copyWith(color: cs.onSurfaceVariant)),
                  Text(p.plan.product, style: t.titleMedium!.copyWith(color: p.closedInErp ? cs.onSurfaceVariant : null)),
                ]),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: Space.s2),
                    Text(
                      [
                        if (p.cash) l.planCashSale else if (p.credit) l.planCreditSale else l.detailInstallments(f.num(p.paidCount), f.num(p.shownCount)),
                        ?_frequency(l, f, p),
                      ].join(' · '),
                      style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
                    ),
                    if (p.closedInErp) ...[
                      const SizedBox(height: Space.s4),
                      Text(p.plan.status == 'cancelled' ? l.planCancelled : l.planReturned, style: t.bodySmall!.copyWith(color: context.semanticColors.warning.fg, fontWeight: FontWeight.w600)),
                    ],
                    const SizedBox(height: Space.s8),
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(Radii.full)),
                      child: LinearProgressIndicator(
                        value: p.plan.totalPayablePoisha == 0 ? 0 : p.plan.paidPoisha / p.plan.totalPayablePoisha,
                        minHeight: 4,
                      ),
                    ),
                    const SizedBox(height: Space.s4),
                    Text(
                      [
                        // A cash sale has no due date (contract 1.44.0); the sale date stands instead when known.
                        if (p.cash)
                          ?(p.plan.saleDate == null ? null : f.date(p.plan.saleDate!, withYear: true))
                        else
                          p.credit ? l.planPayBy(f.date(p.plan.finalDueDate, withYear: true)) : l.detailFinalDue(f.date(p.plan.finalDueDate, withYear: true)),
                        if (p.plan.writtenOffPoisha > 0) l.planWrittenOff(f.money(p.plan.writtenOffPoisha)),
                      ].join(' · '),
                      style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
                    ),
                    if (!p.closedInErp && p.dues.remainingCount > 0) ...[
                      const SizedBox(height: Space.s4),
                      Text(
                        [
                          if (!p.credit && !p.cash) l.planRemainingInstallments(f.num(p.dues.remainingCount)),
                          if (p.dues.overduePoisha > 0) l.collectChipOverdue(f.money(p.dues.overduePoisha)),
                        ].join(' · '),
                        style: t.bodySmall!.copyWith(
                          color: p.dues.overduePoisha > 0 ? context.statusColors.of(AppStatus.overdue).fg : cs.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    const SizedBox(height: Space.s12),
                    // Receivable · collected · outstanding, on the ruled totals line.
                    FigureStrip(closed: true, compact: true, figures: [
                      Figure.text(label: l.planTotal, value: f.money(p.plan.totalPayablePoisha)),
                      Figure.text(label: l.planPaidSoFar, value: f.money(p.plan.paidPoisha)),
                      Figure.text(
                        label: l.planLeft,
                        value: f.money(p.plan.outstandingPoisha),
                        color: p.plan.outstandingPoisha > 0 && !p.closedInErp ? cs.error : null,
                      ),
                    ]),
                    const SizedBox(height: Space.s4),
                  ],
                ),
                children: [
                  if (p.items.isNotEmpty || p.guarantor != null) _PlanFacts(plan: p),
                  for (final (i, s) in p.visibleSchedule.indexed) ...[
                    if (i > 0) const Divider(height: 1),
                    _ScheduleRow(line: s),
                  ],
                  if (p.rolledCount > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: Space.s4),
                      child: Text(l.planRolledHidden(f.num(p.rolledCount)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                    ),
                ],
              ),
            ),
            ),
            ),
        ],
    );
  }
}

/// "ফেরত চালান / Returned invoices" (FR-M-085, contract 1.53.0): the customer's invoices returned in the ERP, each
/// with the Returned chip and its payments. Nothing here is counted or collectable, so there is no collect action
/// and no money in red. Hidden when the customer has none.
class _ReturnedPlans extends ConsumerWidget {
  const _ReturnedPlans({required this.customerId});
  final String customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final plans = ref.watch(customerReturnedPlansProvider(customerId)).value ?? const <ReturnedPlan>[];
    if (plans.isEmpty) return const SizedBox.shrink();
    return Column(
          key: const Key('returned-plans'),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(l.returnedInvoicesTitle),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(padding: const EdgeInsets.only(top: 2), child: Icon(statusIcon(AppStatus.returned), size: 18, color: context.statusColors.of(AppStatus.returned).fg)),
                const SizedBox(width: Space.s8),
                Expanded(child: Text(l.returnedInvoicesNote, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant))),
              ]),
            ),
            for (final (n, p) in plans.indexed) ...[
              if (n > 0) const RowRule(),
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  key: Key('returned-plan-${p.erpPlanId}'),
                  initiallyExpanded: plans.length == 1,
                  tilePadding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.s12, 0),
                  childrenPadding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12),
                  expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                  iconColor: cs.onSurfaceVariant,
                  collapsedIconColor: cs.onSurfaceVariant,
                  title: Text(p.row.product.isEmpty ? (p.invoiceNo ?? '') : p.row.product, style: t.titleMedium!.copyWith(color: cs.onSurfaceVariant)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: Space.s4),
                      Wrap(
                        spacing: Space.s8,
                        runSpacing: Space.s4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const StatusBadge(AppStatus.returned, dense: true),
                          Text(
                            [
                              ?p.invoiceNo,
                              if (isCashKind(p.kind)) l.planCashSale else if (p.kind == 'credit') l.planCreditSale,
                              if (p.row.saleDate != null) f.date(p.row.saleDate!, withYear: true),
                            ].join(' · '),
                            style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
                          ),
                        ],
                      ),
                      const SizedBox(height: Space.s8),
                      Text(
                        '${l.planTotal} ${f.money(p.row.totalPayablePoisha)} · ${l.planPaidSoFar} ${f.money(p.row.paidPoisha)}',
                        style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                  children: [
                    if (p.items.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: Space.s8),
                        child: Text(p.items.map((i) => i.label).join(', '), style: t.bodyMedium),
                      ),
                    PassbookHead(l.returnedPaymentsTitle(f.num(p.payments.length)), top: Space.s4),
                    if (p.payments.isEmpty)
                      Text(l.returnedInvoiceNoPayments, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                    for (final (i, x) in p.payments.indexed) ...[
                      if (i > 0) const Divider(height: 1),
                      ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: Sizes.minTarget),
                        child: Row(children: [
                          Expanded(
                            child: Text(
                              [f.date(x.date, withYear: true), ?x.receiptNo, ?x.methodLabel, if (x.reversed) l.timelineRemoved].join(' · '),
                              style: t.bodyMedium,
                            ),
                          ),
                          const SizedBox(width: Space.s8),
                          // Shown, never counted: the plain colour, never the paid green.
                          Text(f.money(x.amountPoisha), style: AppTheme.tabular(t.bodyMedium!).copyWith(color: cs.onSurfaceVariant)),
                        ]),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
    );
  }
}

/// One instalment line of the passbook: number · date (with what the ERP recorded) · amount, and its stamp.
class _ScheduleRow extends ConsumerWidget {
  const _ScheduleRow({required this.line});
  final ScheduleLineRow line;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sc = context.statusColors;
    // amountPoisha already includes the late fee (contract), so left = amount − paid.
    final money = lineMoney(amountPoisha: line.amountPoisha, paidPoisha: line.paidPoisha);
    final state = lineState(status: line.status, amountPoisha: line.amountPoisha, paidPoisha: line.paidPoisha);
    // A line past its date stays "overdue" when partly paid; the paid and left amounts are shown under the date.
    final (icon, color, label) = switch (state) {
      'paid' => (AloIcons.check_circle_rounded, sc.of(AppStatus.paid).fg, l.schedulePaid),
      'overdue' => (AloIcons.error_rounded, sc.of(AppStatus.overdue).fg, l.scheduleOverdue),
      'due' => (AloIcons.event_rounded, sc.of(AppStatus.dueToday).fg, l.scheduleDue),
      'partial' => (AloIcons.timelapse_rounded, sc.of(AppStatus.dueToday).fg, l.schedulePartial),
      _ => (AloIcons.radio_button_unchecked_rounded, cs.outline, l.scheduleUpcoming),
    };
    final payments = decodeLinePayments(line.paymentsJson);
    final detail = [
      if (line.paidOn != null) l.scheduleLinePaidOn(f.date(line.paidOn!)),
      if (line.daysLate > 0) l.scheduleDaysLate(f.num(line.daysLate)),
      if (line.missed) l.scheduleMissed,
    ].join(' · ');
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.s8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 28, child: Padding(padding: const EdgeInsets.only(top: 2), child: Text(f.num(line.seq), style: AppTheme.tabular(t.bodySmall!).copyWith(color: cs.onSurfaceVariant)))),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(f.date(line.dueDate, withYear: true), style: AppTheme.tabular(t.bodyMedium!)),
              if (money.partlyPaid)
                Text(
                  l.schedulePaidOf(f.money(money.paidPoisha), f.money(money.leftPoisha)),
                  style: t.labelSmall!.copyWith(color: color, fontWeight: FontWeight.w600),
                ),
              // FR-M-054: the ERP's record of the line: paid on which day, how late, or missed.
              if (detail.isNotEmpty)
                Text(
                  detail,
                  key: Key('schedule-detail-${line.seq}'),
                  style: t.labelSmall!.copyWith(color: line.missed || line.daysLate > 0 ? sc.of(AppStatus.overdue).fg : cs.onSurfaceVariant),
                ),
            ],
          ),
        ),
        const SizedBox(width: Space.s12),
        Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
          MoneyText(line.amountPoisha, style: t.bodyMedium!.copyWith(fontWeight: FontWeight.w600), textAlign: TextAlign.end),
          if (line.lateFeePoisha > 0)
            Text(l.scheduleLateFee(f.money(line.lateFeePoisha)), style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant), textAlign: TextAlign.end, maxLines: 1, overflow: TextOverflow.ellipsis),
          Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: Space.s4),
            Text(label, style: t.labelMedium!.copyWith(color: color)),
          ]),
        ]),
      ]),
      ),
    );
    if (payments.isEmpty) return row;
    // Tap a line to see the ERP payments that went to it (date, receipt, amount).
    return InkWell(
      key: Key('schedule-line-${line.seq}'),
      onTap: () => showModalBottomSheet<void>(
        context: context,
        useSafeArea: true,
        builder: (_) => Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.scheduleLinePayments(f.num(line.seq)), style: t.titleLarge),
            const SizedBox(height: Space.s8),
            for (final (i, p) in payments.indexed) ...[
              if (i > 0) const Divider(height: 1),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(AloIcons.receipt_long_outlined, color: cs.onSurfaceVariant),
                title: Text(f.date(p.date, withYear: true)),
                subtitle: p.receiptNo == null ? null : Text(l.scheduleReceiptNo(p.receiptNo!)),
                trailing: MoneyText(p.amountPoisha, style: t.titleMedium),
              ),
            ],
          ]),
        ),
      ),
      child: row,
    );
  }
}

/// Merged timeline: ERP payments (this feature) + entries contributed by
/// other features through `TimelineSourceDef`.
class _Timeline extends ConsumerStatefulWidget {
  const _Timeline({required this.customerId});
  final String customerId;
  @override
  ConsumerState<_Timeline> createState() => _TimelineState();
}

class _TimelineState extends ConsumerState<_Timeline> {
  final _sources = <String, List<TimelineEntry>>{};
  final _subs = <StreamSubscription<List<TimelineEntry>>>[];
  bool _subscribed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_subscribed) return;
    _subscribed = true;
    for (final m in ref.read(featureManifestsProvider)) {
      for (final s in m.timelineSources) {
        _subs.add(s.watch(context, ref, widget.customerId).listen((v) => setState(() => _sources[s.id] = v)));
      }
    }
  }

  @override
  void dispose() {
    for (final s in _subs) {
      s.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final payments = ref.watch(customerPaymentsProvider(widget.customerId)).value ?? const <ErpPaymentRow>[];
    final amounts = <TimelineEntry, int>{};
    final entries = <TimelineEntry>[
      for (final p in payments)
        _paid(
          amounts,
          p.amountPoisha,
          TimelineEntry(
          at: DateTime.parse('${p.date}T06:00:00Z'),
          icon: AloIcons.receipt_long_rounded,
          title: l.timelineErpPayment(f.money(p.amountPoisha), p.source == 'office' ? l.timelineOffice : l.timelineField),
          // FR-M-085: a payment to a returned invoice is shown marked, never counted.
          statusChip: p.returned ? const StatusBadge(AppStatus.returned, key: Key('timeline-returned'), dense: true) : null,
          subtitle: [
            if (p.returned) l.returnedPaymentMark,
            f.date(p.date, withYear: true),
            if (p.receiptNo != null) p.receiptNo!,
            if (p.methodLabel != null) p.methodLabel!,
            if (p.collectorName != null) l.timelineCollector(p.collectorName!),
            if (p.advance) l.timelineAdvance,
            if (p.reversed) l.timelineRemoved,
          ].join(' · '),
        ),
        ),
      for (final v in _sources.values) ...v,
    ]..sort((a, b) => b.at.compareTo(a.at));

    // The passbook's running list: the date in its column at the left, what happened, the money at the right.
    return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(l.detailTimeline),
            if (entries.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
                child: Text(l.detailNothingYet, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
              ),
            for (var i = 0; i < entries.length && i < 25; i++) ...[
              if (i > 0) const RowRule(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 68,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(f.date(businessDateOf(entries[i].at)), style: AppTheme.tabular(t.labelMedium!).copyWith(color: cs.onSurfaceVariant), maxLines: 2),
                        const SizedBox(height: Space.s4),
                        Icon(entries[i].icon, size: 18, color: cs.onSurfaceVariant),
                      ]),
                    ),
                    const SizedBox(width: Space.s8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(entries[i].title, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                          if (entries[i].subtitle != null) Text(entries[i].subtitle!, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                          // an entry's own action (e.g. the receipt of a collection)
                          if (entries[i].trailing != null) Align(alignment: AlignmentDirectional.centerStart, child: entries[i].trailing),
                        ],
                      ),
                    ),
                    if (amounts[entries[i]] != null || entries[i].statusChip != null) ...[
                      const SizedBox(width: Space.s8),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        if (amounts[entries[i]] != null) MoneyText(amounts[entries[i]]!, style: t.titleMedium),
                        if (amounts[entries[i]] != null && entries[i].statusChip != null) const SizedBox(height: Space.s4),
                        ?entries[i].statusChip,
                      ]),
                    ],
                  ],
                ),
              ),
            ],
          ],
    );
  }
}

/// Remembers the money of a payment entry so the list can set it in the amount column.
TimelineEntry _paid(Map<TimelineEntry, int> amounts, int poisha, TimelineEntry e) {
  amounts[e] = poisha;
  return e;
}

/// Collectable plans first (newest final due first); returned and cancelled ones last.
List<PlanWithSchedule> sortedPlans(List<PlanWithSchedule> plans) => [...plans]
  ..sort((a, b) {
    final c = (a.closedInErp ? 1 : 0).compareTo(b.closedInErp ? 1 : 0);
    return c != 0 ? c : b.plan.finalDueDate.compareTo(a.plan.finalDueDate);
  });

String? _frequency(AppLocalizations l, Fmt f, PlanWithSchedule p) {
  if (p.credit || p.cash) return null;
  return switch (p.plan.frequency) {
    'monthly' => l.planFreqMonthly,
    'weekly' => l.planFreqWeekly,
    'daily' => l.planFreqDaily,
    'custom' => p.plan.customDays != null ? l.planFreqEveryNDays(f.num(p.plan.customDays!)) : l.planFreqCustom,
    _ => null,
  };
}

/// Products (with serial numbers) and the guarantor of this sale.
class _PlanFacts extends ConsumerWidget {
  const _PlanFacts({required this.plan});
  final PlanWithSchedule plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final g = plan.guarantor;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (plan.items.isNotEmpty) ...[
            Text(l.planProducts, style: t.labelMedium!.copyWith(color: cs.onSurfaceVariant)),
            for (final it in plan.items) ...[
              Text(it.label, style: t.bodyMedium),
              if (it.serials.isNotEmpty) Text(l.planSerials(it.serials.join(', ')), style: AppTheme.mono(t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
            ],
            const SizedBox(height: Space.s8),
          ],
          if (g != null) ...[
            Text(l.planGuarantor, style: t.labelMedium!.copyWith(color: cs.onSurfaceVariant)),
            Text([if (g.name.isNotEmpty) g.name, if (g.phone.isNotEmpty) f.num(g.phone)].join(' · '), style: t.bodyMedium),
          ],
        ],
      ),
    );
  }
}

/// The ERP's own risk grade, read only, next to the status badges.
class _ErpRiskChip extends StatelessWidget {
  const _ErpRiskChip({required this.risk});
  final ErpRisk risk;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final (fg, bg, level) = switch (risk.levelKey) {
      'high' => (sem.danger.fg, sem.danger.bg, l.erpRiskHigh),
      'medium' => (sem.warning.fg, sem.warning.bg, l.erpRiskMedium),
      'low' => (cs.onSurfaceVariant, cs.surfaceContainerHighest, l.erpRiskLow),
      _ => (cs.onSurfaceVariant, cs.surfaceContainerHighest, null),
    };
    final label = l.erpRiskBadge(risk.grade);
    // Medium and high risk say so in words too (colour + icon + label); low risk shows the grade only.
    final shown = risk.levelKey == 'medium' || risk.levelKey == 'high' ? '$label · $level' : label;
    return Semantics(
      label: [label, ?level].join(', '),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s4),
        decoration: BoxDecoration(color: bg, borderRadius: Radii.brSm),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(AloIcons.speed_rounded, size: 16, color: fg),
          const SizedBox(width: Space.s4),
          // Flexible: a long label (high risk with its words, or font scale 1.3) wraps instead of overflowing.
          Flexible(child: Text(shown, style: t.labelMedium!.copyWith(color: fg, fontWeight: FontWeight.w600))),
        ]),
      ),
    );
  }
}

/// One open invoice's number, highlighted (owner request 2026-12-03): the theme's primary container with its
/// on-colour, in the mono face so the digits line up; readable in light and dark.
class InvoiceNoChip extends StatelessWidget {
  const InvoiceNoChip({super.key, required this.no});
  final String no;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    return Semantics(
      label: l.detailInvoiceNo(no),
      excludeSemantics: true,
      child: Container(
        key: Key('header-invoice-$no'),
        padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s4),
        decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: Radii.brSm),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(AloIcons.receipt_long_outlined, size: 16, color: cs.onPrimaryContainer),
          const SizedBox(width: Space.s4),
          Text(no, style: AppTheme.mono(t.labelLarge!).copyWith(color: cs.onPrimaryContainer)),
        ]),
      ),
    );
  }
}

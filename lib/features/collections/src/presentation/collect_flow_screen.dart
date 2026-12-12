import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/location/geofence.dart';
import '../../../../core/location/action_location.dart';
import '../../../../core/location/location_engine.dart';
import '../../../../core/providers.dart';
import '../../../../core/settings/duty_settings.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/status_colors.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/ui/amount_keypad.dart';
import '../../../../core/ui/common.dart';
import '../../../../core/ui/far_confirm.dart';
import '../../../../core/ui/hold_to_confirm.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../customers/customers.dart';
import '../application/record_collection.dart';
import '../collection_providers.dart';
import '../domain/collection_rules.dart';
import 'method_visuals.dart';

/// Full-screen 3-step collect flow (design guide §4.3, FR-M-006): amount → method → review, on the paper.
class CollectFlowScreen extends ConsumerStatefulWidget {
  const CollectFlowScreen({super.key, required this.customerId});
  final String customerId;
  @override
  ConsumerState<CollectFlowScreen> createState() => _CollectFlowScreenState();
}

class _CollectFlowScreenState extends ConsumerState<CollectFlowScreen> {
  int _step = 0;
  String _amount = ''; // taka digits
  PaymentMethod _method = PaymentMethod.cash;
  String? _planId;
  final _txn = TextEditingController();
  final _paper = TextEditingController();
  final _payer = TextEditingController();
  final _note = TextEditingController();
  bool _saving = false;
  Future<GeoFix?>? _fix;

  int get _poisha => (int.tryParse(_amount) ?? 0) * 100;

  @override
  void dispose() {
    _txn.dispose();
    _paper.dispose();
    _payer.dispose();
    _note.dispose();
    super.dispose();
  }

  void _go(int step) {
    HapticFeedback.selectionClick();
    if (step == 2) _fix ??= ref.read(locationEngineProvider).currentFix();
    setState(() => _step = step);
  }

  Future<void> _confirm(Customer c) async {
    if (_saving) return;
    setState(() => _saving = true);
    final fix = await (_fix ?? Future.value(null));
    // FR-M-090: tracking.requireLocationForActions — no collection without a location (the server would keep it
    // flagged `no_location`, ADR-018; the office asked the app to hold it back). A new fix is looked for next time.
    if (!mounted) return;
    if (!await allowActionWithFix(context, ref, fix)) {
      if (mounted) {
        setState(() {
          _saving = false;
          _fix = ref.read(locationEngineProvider).currentFix();
        });
      }
      return;
    }
    // FR-M-043: far from the customer's pin → ask once, never block (money taken at the shop must still be recorded).
    final far = farFromPinM(fix: fix, pinLat: c.hasPin ? c.row.lat : null, pinLng: c.hasPin ? c.row.lng : null, radiusM: geofenceRadiusM(ref.read(serverSettingsProvider)));
    if (far != null) {
      if (!mounted) return;
      if (!await confirmFarFromPin(context, distance: ref.read(fmtProvider).distance(far))) {
        if (mounted) setState(() => _saving = false);
        return;
      }
    }
    try {
      final r = await ref.read(recordCollectionProvider)(
        CollectionInput(
          customerId: c.id,
          customerName: c.row.nameBn,
          customerCode: c.code,
          erpPlanId: _planId,
          amountPoisha: _poisha,
          method: _method,
          txnRef: _txn.text,
          physicalReceiptNo: _paper.text.trim().isEmpty ? null : _paper.text.trim(),
          payerName: _payer.text.trim().isEmpty ? null : _payer.text.trim(),
          note: _note.text.trim().isEmpty ? null : _note.text.trim(),
          outstandingPoisha: c.outstanding,
        ),
        fix: fix,
        noFixReason: fix == null ? ref.read(locationEngineProvider).lastFailureReason : null,
      );
      unawaited(HapticFeedback.heavyImpact());
      if (mounted) context.pushReplacement('/collect/success/${r.clientId}');
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppSnack(context, AppLocalizations.of(context).errorGeneric, icon: AloIcons.error_rounded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = ref.watch(customerProvider(widget.customerId)).value;
    // Only invoices that can still take money are offered (returned, cancelled and settled ones are not).
    final plans = (ref.watch(customerPlansProvider(widget.customerId)).value ?? const <PlanWithSchedule>[]).where((p) => p.collectable).toList();
    if (c == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    _planId ??= plans.isNotEmpty ? plans.first.plan.erpPlanId : null;
    final chosen = plans.where((p) => p.plan.erpPlanId == _planId).firstOrNull;
    final sameDay = sameDayPaymentRisk(
      planId: _planId,
      installment: chosen != null && !chosen.credit,
      erpPaidToday: ref.watch(plansPaidTodayProvider(widget.customerId)).value ?? const {},
      localPlanIdsToday: [for (final r in ref.watch(todayCollectionsProvider).value ?? const <CollectionRow>[]) if (r.customerId == widget.customerId) r.erpPlanId],
    );
    final steps = [l.collectStepAmount, l.collectStepMethod, l.collectStepReview];

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) _go(_step - 1);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: _step == 0 ? l.actionCancel : l.actionBack,
            icon: Icon(_step == 0 ? AloIcons.close_rounded : AloIcons.arrow_back_rounded),
            onPressed: () => _step == 0 ? context.pop() : _go(_step - 1),
          ),
          title: Text(l.collectTitle),
        ),
        body: Column(
          children: [
            _StepIndicator(steps: steps, current: _step),
            _CustomerStrip(customer: c),
            Expanded(
              child: AnimatedSwitcher(
                duration: Motion.base,
                switchInCurve: Motion.standard,
                child: switch (_step) {
                  0 => _AmountStep(
                    key: const ValueKey(0),
                    customer: c,
                    plans: plans,
                    planId: _planId,
                    onPlan: (p) => setState(() => _planId = p),
                    sameDay: sameDay,
                    amount: _amount,
                    onAmount: (v) => setState(() => _amount = v),
                    onNext: _poisha > 0 ? () => _go(1) : null,
                  ),
                  1 => _MethodStep(
                    key: const ValueKey(1),
                    methods: allowedMethods(ref.watch(serverSettingsProvider)),
                    method: _method,
                    onMethod: (m) => setState(() => _method = m),
                    txn: _txn,
                    paper: _paper,
                    payer: _payer,
                    note: _note,
                    onNext: () => _go(2),
                  ),
                  _ => _ReviewStep(
                    key: const ValueKey(2),
                    customer: c,
                    plan: chosen,
                    sameDay: sameDay,
                    poisha: _poisha,
                    method: _method,
                    txn: _txn.text,
                    fix: _fix,
                    saving: _saving,
                    onConfirm: () => _confirm(c),
                  ),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The three steps as ruled segments over their names: the ones reached are in pine, the current one heavier.
class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.steps, required this.current});
  final List<String> steps;
  final int current;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < steps.length; i++) ...[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 3,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: AnimatedContainer(duration: Motion.base, curve: Motion.standard, height: i == current ? 3 : 1.5, color: i <= current ? cs.primary : cs.outlineVariant),
                    ),
                  ),
                  const SizedBox(height: Space.s4),
                  Text(
                    steps[i],
                    style: t.labelMedium!.copyWith(color: i == current ? cs.primary : cs.onSurfaceVariant),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (i < steps.length - 1) const SizedBox(width: Space.s8),
          ],
        ],
      ),
    );
  }
}

/// Who pays and what is still owed, as one line of the ledger: name · code on the left, the outstanding in its
/// column on the right, a hairline under it.
class _CustomerStrip extends ConsumerWidget {
  const _CustomerStrip({required this.customer});
  final Customer customer;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final f = ref.watch(fmtProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.screen),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.s8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: Text(
                    '${customer.nameOf(lang)} · ${customer.code}',
                    style: t.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: Space.s12),
                Text(f.money(customer.outstanding), style: AppTheme.tabular(t.titleSmall!.copyWith(color: cs.onSurfaceVariant))),
              ],
            ),
          ),
          Container(height: 1, color: cs.outlineVariant),
        ],
      ),
    );
  }
}

class _AmountStep extends ConsumerWidget {
  const _AmountStep({
    super.key,
    required this.customer,
    required this.plans,
    required this.planId,
    required this.onPlan,
    required this.sameDay,
    required this.amount,
    required this.onAmount,
    required this.onNext,
  });
  final Customer customer;
  final List<PlanWithSchedule> plans;
  final String? planId;
  final ValueChanged<String> onPlan;
  final bool sameDay;
  final String amount;
  final ValueChanged<String> onAmount;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final poisha = (int.tryParse(amount) ?? 0) * 100;
    final over = poisha > customer.outstanding && customer.outstanding > 0;
    final chips = <(String, int)>[
      if (customer.installment != null && customer.installment! > 0) (l.collectChipInstallment(f.money(customer.installment!)), customer.installment!),
      if (customer.overdueAmount > 0) (l.collectChipOverdue(f.money(customer.overdueAmount)), customer.overdueAmount),
      if (customer.row.openPromisePoisha != null) (l.collectChipPromise(f.money(customer.row.openPromisePoisha!)), customer.row.openPromisePoisha!),
      // The whole outstanding, when it is a whole-taka amount (the keypad takes taka only).
      if (customer.outstanding > 0 && customer.outstanding % 100 == 0) (l.col2ChipFull(f.money(customer.outstanding)), customer.outstanding),
    ];
    return Column(
      children: [
        // FR-M-062: which invoice the money is for is always in view; a choice when there are several.
        if (plans.length > 1)
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, 0),
            child: DropdownButtonFormField<String>(
              key: const Key('collect-invoice-choice'),
              initialValue: planId,
              isExpanded: true,
              decoration: InputDecoration(labelText: l.collectWhichInvoice, helperText: l.collectInvoiceCount(f.num('${plans.length}')), helperMaxLines: 2),
              items: [for (final p in plans) DropdownMenuItem(value: p.plan.erpPlanId, child: Text(planChoiceLabel(p), overflow: TextOverflow.ellipsis))],
              onChanged: (v) => v == null ? null : onPlan(v),
            ),
          )
        else if (plans.length == 1)
          // One loan: a second quiet ledger line, not a field.
          Padding(
            key: const Key('collect-invoice-single'),
            padding: const EdgeInsets.symmetric(horizontal: Space.screen),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.s8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(child: Text(l.collectWhichInvoice, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
                      const SizedBox(width: Space.s12),
                      Expanded(
                        child: Text(planChoiceLabel(plans.single), style: t.bodySmall!.copyWith(fontWeight: FontWeight.w600), textAlign: TextAlign.end, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                ),
                Container(height: 1, color: cs.outlineVariant),
              ],
            ),
          ),
        Expanded(
          // The amount is the hero of the page; on a short screen the block scrolls instead of overflowing.
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Space.s8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                          child: Semantics(
                            liveRegion: true,
                            label: poisha == 0 ? l.collectEnterAmount : f.words(poisha),
                            child: ExcludeSemantics(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  poisha == 0 ? f.money(0) : f.money(poisha),
                                  maxLines: 1,
                                  style: AppTheme.tabular(t.displayLarge!.copyWith(color: poisha == 0 ? cs.outline : cs.onSurface)),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                          child: Text(
                            poisha == 0 ? l.collectEnterAmount : f.words(poisha),
                            style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        if (over)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, 0),
                            child: InfoBanner(icon: AloIcons.info_rounded, text: l.collectOverOutstanding, tone: BannerTone.warning),
                          ),
                        if (sameDay)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, 0),
                            child: InfoBanner(icon: AloIcons.event_repeat_rounded, text: l.collectSameDayWarning, tone: BannerTone.warning),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (chips.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, 0),
            child: Row(
              children: [
                for (final (i, (label, value)) in chips.indexed)
                  Padding(
                    padding: EdgeInsets.only(left: i == 0 ? 0 : Space.s8),
                    child: ActionChip(
                      label: Text(label),
                      labelStyle: AppTheme.tabular(t.labelLarge!),
                      backgroundColor: cs.surfaceContainerHigh,
                      side: BorderSide.none,
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        onAmount('${value ~/ 100}');
                      },
                    ),
                  ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s8),
          child: AmountKeypad(value: amount, onChanged: onAmount),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: onNext, child: Text(l.actionContinue)),
            ),
          ),
        ),
      ],
    );
  }
}

class _MethodStep extends StatelessWidget {
  const _MethodStep({
    super.key,
    required this.methods,
    required this.method,
    required this.onMethod,
    required this.txn,
    required this.paper,
    required this.payer,
    required this.note,
    required this.onNext,
  });
  final List<PaymentMethod> methods;
  final PaymentMethod method;
  final ValueChanged<PaymentMethod> onMethod;
  final TextEditingController txn;
  final TextEditingController paper;
  final TextEditingController payer;
  final TextEditingController note;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(top: Space.s8, bottom: Space.s16),
            children: [
              // The methods as ledger rows: a radio mark, the name, the method's glyph in the margin.
              for (final (i, m) in methods.indexed) ...[
                if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                _MethodRow(
                  method: m,
                  selected: m == method,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onMethod(m);
                  },
                ),
              ],
              Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1, color: cs.outlineVariant)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (method.needsTxnRef) ...[
                      const SizedBox(height: Space.s20),
                      ListenableBuilder(
                        listenable: txn,
                        builder: (context, _) => TextField(
                          controller: txn,
                          textCapitalization: TextCapitalization.characters,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')), _UpperCase()],
                          style: AppTheme.mono(t.bodyLarge!),
                          decoration: InputDecoration(
                            labelText: l.collectTxnId,
                            prefixIcon: const Icon(AloIcons.tag_rounded),
                            errorText: txn.text.length >= 8 && !isValidTxnRef(txn.text, method) ? l.collectTxnInvalid : null,
                            errorMaxLines: 3,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: Space.s8),
                    Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: Text(l.collectNote, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                        children: [
                          TextField(
                            controller: paper,
                            decoration: InputDecoration(labelText: l.collectPhysicalReceipt),
                          ),
                          const SizedBox(height: Space.s12),
                          TextField(
                            controller: payer,
                            decoration: InputDecoration(labelText: l.collectPayerName),
                          ),
                          const SizedBox(height: Space.s12),
                          TextField(
                            controller: note,
                            maxLength: 500,
                            maxLines: 2,
                            decoration: InputDecoration(labelText: l.collectNote),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
            child: ListenableBuilder(
              listenable: txn,
              builder: (_, _) => SizedBox(
                width: double.infinity,
                child: FilledButton(onPressed: !method.needsTxnRef || isValidTxnRef(txn.text, method) ? onNext : null, child: Text(l.actionContinue)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _UpperCase extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) => newValue.copyWith(text: newValue.text.toUpperCase());
}

/// One payment method as a ledger row (≥ 60 dp): radio mark, name, glyph.
class _MethodRow extends StatelessWidget {
  const _MethodRow({required this.method, required this.selected, required this.onTap});
  final PaymentMethod method;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
            child: Row(
              children: [
                Icon(selected ? AloIcons.radio_button_checked_rounded : AloIcons.radio_button_unchecked_rounded, color: selected ? cs.primary : cs.outline),
                const SizedBox(width: Space.s12),
                Expanded(
                  child: Text(methodLabel(l, method), style: t.bodyLarge!.copyWith(fontWeight: selected ? FontWeight.w600 : FontWeight.w400)),
                ),
                const SizedBox(width: Space.s12),
                Icon(methodIcon(method), color: methodInk(context, method)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewStep extends ConsumerWidget {
  const _ReviewStep({
    super.key,
    required this.customer,
    required this.plan,
    required this.sameDay,
    required this.poisha,
    required this.method,
    required this.txn,
    required this.fix,
    required this.saving,
    required this.onConfirm,
  });
  final Customer customer;
  final PlanWithSchedule? plan;
  final bool sameDay;
  final int poisha;
  final PaymentMethod method;
  final String txn;
  final Future<GeoFix?>? fix;
  final bool saving;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final theme = Theme.of(context);
    final t = theme.textTheme;
    final cs = theme.colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final cash = ref.watch(cashOnHandProvider).value;
    final settings = ref.watch(serverSettingsProvider);
    final blockOverLimit = cashBlocksOverLimit(settings);
    final overLimit = method == PaymentMethod.cash && cash != null && cash.limit > 0 && cash.onHand + poisha > cash.limit;
    final blocked = overLimit && blockOverLimit;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s16, Space.screen, Space.s16),
            children: [
              // Read like the receipt it will become: the amount in figures and words, then label / value rows.
              Text(l.collectReviewAmount, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(f.money(poisha), maxLines: 1, style: AppTheme.tabular(t.displayMedium!)),
              ),
              Text(
                f.words(poisha),
                style: t.bodyLarge!.copyWith(color: cs.primary, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: Space.s12),
              Container(height: 1.5, color: cs.onSurface),
              _ReviewRow(label: l.collectReviewCustomer, value: Text('${customer.nameOf(lang)}\n${customer.code}')),
              if (plan != null) _ReviewRow(label: l.collectReviewPlan, value: Text(planChoiceLabel(plan!))),
              _ReviewRow(
                label: l.collectReviewMethod,
                value: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(methodIcon(method), size: 18, color: methodInk(context, method)),
                    const SizedBox(width: Space.s8),
                    Flexible(child: Text(method.needsTxnRef ? '${methodLabel(l, method)} · ${normalizeTxnRef(txn)}' : methodLabel(l, method))),
                  ],
                ),
              ),
              const SizedBox(height: Space.s16),
              FutureBuilder<GeoFix?>(
                future: fix,
                builder: (context, snap) {
                  final sem = context.semanticColors;
                  if (snap.connectionState != ConnectionState.done) {
                    return InfoBanner(
                      icon: AloIcons.my_location_rounded,
                      text: l.collectGpsSearching,
                      trailing: const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                    );
                  }
                  final g = snap.data;
                  if (g == null) return InfoBanner(icon: AloIcons.location_disabled_rounded, text: l.collectGpsNone, tone: BannerTone.warning);
                  if (g.mock) return InfoBanner(icon: AloIcons.gpp_maybe_rounded, text: l.collectGpsMock, tone: BannerTone.danger);
                  // All is well: a quiet line, not a box.
                  return Row(
                    children: [
                      Icon(AloIcons.gps_fixed_rounded, color: sem.success.fg, size: 20),
                      const SizedBox(width: Space.s8),
                      Expanded(
                        child: Text(
                          l.collectGpsAccurate(f.num(g.accuracyM.round())),
                          style: t.bodyMedium!.copyWith(color: sem.success.fg, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  );
                },
              ),
              if (sameDay) ...[
                const SizedBox(height: Space.cardGap),
                InfoBanner(icon: AloIcons.event_repeat_rounded, text: l.collectSameDayWarning, tone: BannerTone.warning),
              ],
              if (overLimit) ...[
                const SizedBox(height: Space.cardGap),
                InfoBanner(
                  icon: AloIcons.account_balance_wallet_rounded,
                  text: blocked ? l.collectCashLimitBlocked : l.todayCashWarning(f.num(((cash.onHand + poisha) * 100 / cash.limit).round())),
                  tone: blocked ? BannerTone.danger : BannerTone.warning,
                ),
              ],
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
            child: saving
                ? const SizedBox(
                    height: Sizes.primaryButton,
                    child: Center(child: CircularProgressIndicator()),
                  )
                // The money action: the one marigold button of the flow (design guide §0.3 rule 2).
                : Theme(
                    data: theme.copyWith(colorScheme: cs.copyWith(primary: Lamp.of(theme.brightness), onPrimary: Lamp.ink)),
                    child: HoldToConfirmButton(label: l.collectHoldToConfirm, holdingLabel: l.collectHoldHint, enabled: !blocked, onConfirmed: onConfirm),
                  ),
          ),
        ),
      ],
    );
  }
}

/// Label left, value right, a hairline under it.
class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.label, required this.value});
  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: cs.outlineVariant))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.s12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.34),
              child: Text(label, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
            ),
            const SizedBox(width: Space.s12),
            Expanded(child: DefaultTextStyle(style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), textAlign: TextAlign.end, child: value)),
          ],
        ),
      ),
    );
  }
}

/// "INV-10045 · Walton fridge": the ERP invoice number staff and the office both see.
String planChoiceLabel(PlanWithSchedule p) => [if (p.plan.invoiceNo != null && p.plan.invoiceNo!.isNotEmpty) p.plan.invoiceNo!, p.plan.product].join(' · ');

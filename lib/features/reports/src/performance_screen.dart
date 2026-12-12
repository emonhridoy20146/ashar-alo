import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../l10n/app_localizations.dart';
import 'reports_data.dart';

String reportErrorText(AppLocalizations l, ReportError e) => switch (e) {
      ReportError.offline => l.reportOffline,
      ReportError.hidden => l.reportNotAllowed,
      ReportError.failed => l.errorGeneric,
    };

/// My month (FR-MF-205): collected, visits, promises kept, attendance. Online, with the last answer kept for
/// offline reading. Nothing here is a target or a rank: Ashar Alo has neither in v1.
class PerformanceScreen extends ConsumerStatefulWidget {
  const PerformanceScreen({super.key});
  @override
  ConsumerState<PerformanceScreen> createState() => _PerformanceScreenState();
}

class _PerformanceScreenState extends ConsumerState<PerformanceScreen> {
  int _delta = 0; // 0 = this month, -1 = last month …
  MyMonth? _data;
  ReportError? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  String get _month => monthOf(ref.read(clockProvider).businessDate(), delta: _delta);

  Future<void> _load() async {
    setState(() => _loading = true);
    final (data, err) = await ref.read(reportsServiceProvider).myMonth(_month);
    if (!mounted) return;
    setState(() {
      _loading = false;
      _data = data;
      _error = err;
    });
  }

  void _shift(int by) {
    setState(() {
      _delta += by;
      _data = null;
    });
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final d = _data;
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l.perfTitle)),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s32),
          children: [
            Row(children: [
              IconButton(onPressed: _delta > -11 ? () => _shift(-1) : null, tooltip: l.perfPrevMonth, icon: const Icon(AloIcons.chevron_left_rounded)),
              Expanded(child: Text(f.month(_month), textAlign: TextAlign.center, style: t.titleMedium)),
              IconButton(onPressed: _delta < 0 ? () => _shift(1) : null, tooltip: l.perfNextMonth, icon: const Icon(AloIcons.chevron_right_rounded)),
            ]),
            const SizedBox(height: Space.s8),
            if (d != null && d.fetchedAt != null && _error != null) ...[
              InfoBanner(icon: AloIcons.cloud_off_rounded, tone: BannerTone.warning, text: l.perfCachedAt(f.dateTime(d.fetchedAt!))),
              const SizedBox(height: Space.cardGap),
            ],
            if (d == null && _loading)
              const Padding(padding: EdgeInsets.all(Space.s48), child: Center(child: CircularProgressIndicator()))
            else if (d == null)
              EmptyState(
                icon: _error == ReportError.offline ? AloIcons.wifi_off_rounded : AloIcons.error_outline_rounded,
                title: reportErrorText(l, _error ?? ReportError.failed),
                body: '',
                action: OutlinedButton.icon(onPressed: _load, icon: const Icon(AloIcons.refresh_rounded), label: Text(l.actionRetry)),
              )
            else ...[
              AppCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.perfCollected, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 2),
                  MoneyText(d.collectedPoisha, style: t.headlineMedium!.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: Space.s4),
                  Text(l.perfReceipts(f.num(d.receipts)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                ]),
              ),
              const SizedBox(height: Space.cardGap),
              AppCard(
                child: Column(children: [
                  _Line(label: l.perfVisitsTotal, value: f.num(d.visits)),
                  _Line(label: l.perfPromisesMade, value: f.num(d.promises)),
                  _Line(label: l.perfPromisesKept, value: f.num(d.promisesKept)),
                  _Line(label: l.perfPresentDays, value: f.num(d.presentDays)),
                  _Line(label: l.perfLateDays, value: f.num(d.lateDays)),
                ]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.s8),
      child: Row(children: [Expanded(child: Text(label, style: t.bodyLarge)), Text(value, style: t.titleMedium)]),
    );
  }
}

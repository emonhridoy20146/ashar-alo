import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper.dart';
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
    const side = EdgeInsets.symmetric(horizontal: Space.screen);
    return Scaffold(
      appBar: paperAppBar(context),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: Space.s48),
          children: [
            PageHead(kicker: l.khataTitle, title: l.perfTitle, padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8)),
            // Which month: the name between two arrows, on a ruled line.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.s8),
              child: Row(children: [
                IconButton(onPressed: _delta > -11 ? () => _shift(-1) : null, tooltip: l.perfPrevMonth, icon: const Icon(AloIcons.chevron_left_rounded)),
                Expanded(child: Text(f.month(_month), textAlign: TextAlign.center, style: t.titleMedium)),
                IconButton(onPressed: _delta < 0 ? () => _shift(1) : null, tooltip: l.perfNextMonth, icon: const Icon(AloIcons.chevron_right_rounded)),
              ]),
            ),
            const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
            const SizedBox(height: Space.s16),
            if (d != null && d.fetchedAt != null && _error != null)
              Padding(
                padding: side.copyWith(bottom: Space.s16),
                child: InfoBanner(icon: AloIcons.cloud_off_rounded, tone: BannerTone.warning, text: l.perfCachedAt(f.dateTime(d.fetchedAt!))),
              ),
            if (d == null && _loading)
              const LedgerSkeleton(rows: 4)
            else if (d == null)
              Padding(
                padding: side,
                child: InfoBanner(
                  icon: _error == ReportError.offline ? AloIcons.wifi_off_rounded : AloIcons.error_outline_rounded,
                  tone: BannerTone.danger,
                  text: reportErrorText(l, _error ?? ReportError.failed),
                  trailing: TextButton(onPressed: _load, child: Text(l.actionRetry)),
                ),
              )
            else
              // The month's money as one figure, then the counts on ruled strips. No tiles.
              Padding(
                padding: side,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.perfCollected, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                  FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: MoneyText(d.collectedPoisha, style: t.displayMedium)),
                  Text(l.perfReceipts(f.num(d.receipts)), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: Space.s16),
                  FigureStrip(closed: true, figures: [Figure.text(label: l.perfVisitsTotal, value: f.num(d.visits)), Figure.text(label: l.perfPromisesMade, value: f.num(d.promises)), Figure.text(label: l.perfPromisesKept, value: f.num(d.promisesKept))]),
                  FigureStrip(heavyTop: false, closed: true, figures: [Figure.text(label: l.perfPresentDays, value: f.num(d.presentDays)), Figure.text(label: l.perfLateDays, value: f.num(d.lateDays))]),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}

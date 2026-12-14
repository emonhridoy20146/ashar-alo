import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/permissions/permission_service.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../l10n/app_localizations.dart';
import 'admin_data.dart';
import 'admin_widgets.dart';

/// Any of these opens the Admin tab (FR-MF-307); each screen and action then checks its own key.
const _officeKeys = [Perm.reportView, Perm.locationView, Perm.attendanceView, Perm.inboxView, Perm.customerLocationApprove];

bool hasOfficeKey(AccessSnapshot a) => _officeKeys.any(a.can);

/// The Admin tab: today's numbers on top, then the lists a manager works through. Online only; "ইন্টারনেট প্রয়োজন"
/// with a retry when there is no network.
///
/// Drawn as a ledger page (design guide §0.3): the day's collection as the one large figure, the portfolio on a
/// ruled figure strip, the counts as rows with the number in its column, then the lists as plain rows. No cards.
class AdminScreen extends ConsumerStatefulWidget {
  const AdminScreen({super.key});
  @override
  ConsumerState<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends ConsumerState<AdminScreen> {
  AdminResult<Map<String, dynamic>>? _overview;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final access = ref.read(accessProvider);
    final r = access.can(Perm.reportView) ? await ref.read(adminServiceProvider).overview() : const AdminResult<Map<String, dynamic>>.ok(null);
    if (!mounted) return;
    setState(() {
      _overview = r;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final access = ref.watch(accessProvider);
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final o = _overview?.data;
    final err = _overview?.error;
    int n(Object? v) => ((v as num?) ?? 0).toInt();
    final links = [
      if (access.can(Perm.inboxView)) AdminLinkTile(icon: AloIcons.inbox_rounded, label: l.officeInbox, route: '/admin/inbox'),
      if (access.can(Perm.locationView)) AdminLinkTile(icon: AloIcons.my_location_rounded, label: l.officeOnDuty, route: '/admin/on-duty'),
      if (access.can(Perm.promiseView)) AdminLinkTile(icon: AloIcons.handshake_rounded, label: l.officeBrokenPromises, route: '/admin/broken-promises'),
      if (access.can(Perm.customerLocationApprove)) AdminLinkTile(icon: AloIcons.pin_drop_rounded, label: l.officePins, route: '/admin/pins'),
    ];
    const rule = Divider(height: 1, indent: Space.screen, endIndent: Space.screen);
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          // Room for the floating dock.
          padding: const EdgeInsets.only(bottom: Sizes.dock + Space.s48),
          children: [
            PageHead(root: true, kicker: f.date(ref.watch(clockProvider).businessDate(), withYear: true), title: l.officeTitle),
            if (_loading && o == null)
              const LedgerSkeleton(rows: 3)
            else if (err != null)
              AdminErrorView(error: err, onRetry: _load)
            else if (o != null) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.officeCollectedToday, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: MoneyText(n((o['collections'] as Map?)?['todayPoisha']), style: t.displayMedium),
                  ),
                  const SizedBox(height: Space.s12),
                  FigureStrip(figures: [
                    Figure(label: l.officeOutstanding, value: MoneyText(n((o['portfolio'] as Map?)?['outstandingPoisha']), style: t.titleLarge)),
                    Figure(label: l.officeActiveLoans, value: Text(f.num(n((o['portfolio'] as Map?)?['loans'])))),
                  ]),
                  Container(height: 1, color: cs.outlineVariant),
                ]),
              ),
              // A count opens its list only for a holder of that list's key (the list would only say "not allowed").
              _CountRow(label: l.officeBrokenPromises, count: f.num(n((o['promises'] as Map?)?['brokenCount'])), route: access.can(Perm.promiseView) ? '/admin/broken-promises' : null),
              rule,
              _CountRow(label: l.officePinsWaiting, count: f.num(n(o['pinsWaiting'])), route: access.can(Perm.customerLocationApprove) ? '/admin/pins' : null),
              rule,
              _CountRow(label: l.officeConflicts, count: f.num(n(o['conflicts']))),
              rule,
              // `date` is not in the contract's MfDashboardOverview: the line only when the server sends one.
              if (o['date'] case final String date when RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date))
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, 0),
                  child: Text(l.officeAsOf(f.date(date)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                ),
            ],
            // An office key that opens nothing here (e.g. only attendance): say so rather than leave a blank page.
            if (!access.can(Perm.reportView) && links.isEmpty) EmptyState(icon: AloIcons.lock_outline_rounded, title: l.officeNothingYet, body: ''),
            if (links.isNotEmpty) ...[
              const SizedBox(height: Space.s24),
              Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: cs.onSurface)),
              for (final (i, x) in links.indexed) ...[if (i > 0) const Divider(height: 1, indent: Space.screen + Space.s40, endIndent: Space.screen), x],
            ],
          ],
        ),
      ),
    );
  }
}

/// A count of the day as a ledger row: what it counts on the left, the number in its column on the right, and a
/// chevron when the row opens its list.
class _CountRow extends StatelessWidget {
  const _CountRow({required this.label, required this.count, this.route});
  final String label;
  final String count;
  final String? route;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: Sizes.primaryButton),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
        child: Row(children: [
          Expanded(child: Text(label, style: t.bodyLarge)),
          const SizedBox(width: Space.s12),
          Text(count, style: AppTheme.tabular(t.titleMedium!)),
          // The chevron's place is kept on a row without one, so the numbers stay in one column.
          SizedBox(width: Space.s24, child: route == null ? null : Align(alignment: AlignmentDirectional.centerEnd, child: Icon(AloIcons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant))),
        ]),
      ),
    );
    if (route == null) return MergeSemantics(child: row);
    return MergeSemantics(child: Semantics(button: true, child: InkWell(onTap: () => context.push(route!), child: row)));
  }
}

import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/feature/feature_manifest.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/refreshable.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart';
import 'team_activity.dart';

/// What waits for me (FR-M-044), behind the bell: promises due today, new
/// tasks, co-work requests, unread notices and handovers. Each feature
/// supplies its own items through the `alertSources` extension point; a tap
/// opens the customer or the page that deals with it. From the phone's own
/// data, so it also works offline.
class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final sc = context.statusColors;
    final lang = Localizations.localeOf(context).languageCode;
    final alerts = ref.watch(alertsProvider);
    final today = ref.watch(todayProvider);
    final team = ref.watch(teamActivityProvider(today)).value ?? const [];
    final names = {for (final c in ref.watch(allCustomersProvider).value ?? const <Customer>[]) c.id: c.nameOf(lang)};
    final head = _PageHead(kicker: f.date(today, withYear: true), title: l.alertsTitle);
    return Scaffold(
      appBar: AppBar(),
      body: PullToRefresh(
        child: alerts.isEmpty && team.isEmpty
            ? PullableFill(
                alignment: Alignment.topCenter,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  head,
                  EmptyState(icon: AloIcons.notifications_none_rounded, title: l.alertsEmptyTitle, body: l.alertsEmptyBody),
                ]),
              )
            : ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(bottom: Space.s32),
                children: [
                  head,
                  // What waits for me: ledger rows on the paper, the kind as a mark in its status colour.
                  for (var i = 0; i < alerts.length; i++) ...[
                    if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                    Builder(builder: (context) {
                      final a = alerts[i];
                      final style = switch (a.kind) {
                        AlertKind.promise => sc.of(AppStatus.promised),
                        AlertKind.task => sem.warning,
                        AlertKind.cowork => sem.info,
                        AlertKind.notice => sem.info,
                        AlertKind.handover => sem.warning,
                      };
                      final name = a.customerId == null ? null : names[a.customerId];
                      final target = a.customerId != null ? '/customers/${a.customerId}' : a.route;
                      final lines = [if (name != null) a.title(l, f), ?a.subtitle?.call(l, f)];
                      return InkWell(
                        onTap: target == null ? null : () => context.push(target),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: Sizes.row2),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
                            child: Row(children: [
                              Icon(a.icon, size: 22, color: style.fg),
                              const SizedBox(width: Space.s12),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                                  Text(name ?? a.title(l, f), style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), maxLines: 2, overflow: TextOverflow.ellipsis),
                                  if (lines.isNotEmpty)
                                    Text(lines.join(' · '), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
                                ]),
                              ),
                              if (target != null) ...[
                                const SizedBox(width: Space.s8),
                                Icon(AloIcons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant),
                              ],
                            ]),
                          ),
                        ),
                      );
                    }),
                  ],
                  if (team.isNotEmpty) ...[
                    SectionHeader(l.alertsTeamSection, count: f.num(team.length)),
                    for (var i = 0; i < team.take(8).length; i++) ...[
                      if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                      TeamActivityTile(row: team[i], customerName: names[team[i].customerId]),
                    ],
                    if (team.length > 8)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Space.s8),
                          child: TextButton(onPressed: () => context.push('/today-work'), child: Text(l.alertsTeamMore)),
                        ),
                      ),
                  ],
                ],
              ),
      ),
    );
  }
}

/// The head of a page on the paper: a small kicker and a large Anek title (design guide §2.6).
class _PageHead extends StatelessWidget {
  const _PageHead({required this.kicker, required this.title});
  final String kicker;
  final String title;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(kicker, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
        Semantics(header: true, child: Text(title, style: t.headlineLarge)),
      ]),
    );
  }
}

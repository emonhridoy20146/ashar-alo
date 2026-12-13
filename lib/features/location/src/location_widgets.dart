import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/location/fix_grade.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../l10n/app_localizations.dart';
import 'location_tracker.dart';
import 'tracking_health.dart';
import 'tracking_setup_screen.dart';

/// Today card: "Near (customer)? Record a visit" after a 5-minute dwell.
class VisitSuggestionCard extends ConsumerWidget {
  const VisitSuggestionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(visitSuggestionProvider);
    if (s == null) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(AloIcons.place_rounded, color: cs.primary),
            const SizedBox(width: Space.s8),
            Expanded(child: Text(l.visitSuggestTitle(s.customerName), style: t.titleMedium)),
          ]),
          const SizedBox(height: Space.s8),
          Text(l.visitSuggestBody(f.duration(s.dwell)), style: t.bodyLarge),
          const SizedBox(height: Space.s12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () => ref.read(locationTrackerProvider).dismissSuggestion(), child: Text(l.visitSuggestNo)),
              const SizedBox(width: Space.s8),
              FilledButton.icon(
                icon: const Icon(AloIcons.how_to_reg_rounded),
                label: Text(l.visitSuggestYes),
                onPressed: () {
                  ref.read(locationTrackerProvider).dismissSuggestion();
                  context.push('/visit/${s.customerId}');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// "আরও": tracking status, so location sharing is always visible to the user (CLAUDE.md §2.6). A ledger block on the
/// paper: the mark, the title with the state under it, an on/off stamp, and the way to the background set-up.
class TrackingStatusCard extends ConsumerWidget {
  const TrackingStatusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final s = ref.watch(trackingStatusProvider);
    final pending = ref.watch(pendingPointsProvider).value ?? 0;
    final provider = s.providerId == 'paid' ? l.trackingProviderPaid : l.trackingProviderFree;
    final meta = t.bodySmall!.copyWith(color: cs.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.only(top: Space.s2),
              child: Icon(s.running ? AloIcons.my_location_rounded : (s.paused ? AloIcons.coffee_rounded : AloIcons.location_disabled_rounded), color: s.running ? sem.success.fg : cs.onSurfaceVariant),
            ),
            const SizedBox(width: Space.s16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.trackingTitle, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                Text(
                  s.running ? l.trackingOn(provider) : (s.paused ? l.dutyBreakLocationOff : l.trackingOff),
                  style: meta.copyWith(color: s.running ? sem.success.fg : cs.onSurfaceVariant),
                ),
                if (s.lastPointAt != null) Text(l.trackingLastPoint(f.time(s.lastPointAt!)), style: meta),
                // FR-MF-176: how good the last point was (no new GPS read for it).
                if (s.running && s.lastAccuracyM != null) ...[
                  const SizedBox(height: Space.s4),
                  FixGradeBadge(accuracyM: s.lastAccuracyM!),
                ],
                if (pending > 0) Text(l.trackingPending(f.num(pending)), style: meta),
              ]),
            ),
          ]),
          if (s.fellBack) ...[
            const SizedBox(height: Space.s12),
            InfoBanner(icon: AloIcons.info_outline_rounded, tone: BannerTone.warning, text: l.trackingFallback),
          ],
          // FR-M-078: the same health line as on Today, and the way to the background set-up.
          if (ref.watch(trackingIssueProvider) != null) ...[const SizedBox(height: Space.s12), const TrackingHealthBanner()],
          Padding(
            padding: const EdgeInsets.only(left: Space.s24 + Space.s4),
            child: TextButton.icon(
              key: const Key('tracking-setup-entry'),
              onPressed: () => context.push('/location/background-setup'),
              icon: const Icon(AloIcons.settings_suggest_rounded, size: 20),
              label: Text(l.trackSetupEntry),
            ),
          ),
        ],
      ),
    );
  }
}

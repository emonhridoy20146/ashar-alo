import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/location/tracking/native_tracking_service.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/paper.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import 'location_tracker.dart';
import 'oem_battery_guide_screen.dart';
import 'tracking_health.dart';

/// Background location set-up (FR-M-078): why it is needed, then 1. ignore battery optimisation (Android's own
/// dialog), 2. the phone brand's autostart / background screen with its steps and a deep link where one exists,
/// 3. what is running right now. Pull to read the phone's state again. Tracking itself still only runs on duty.
class TrackingSetupScreen extends ConsumerWidget {
  const TrackingSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final probe = ref.watch(trackingProbeStateProvider).value ?? const DeviceTrackingProbe();
    final onDuty = ref.watch(trackingOnDutyProvider);
    final running = ref.watch(trackingStatusProvider).running && probe.nativeRunning != false;
    final brandId = oemBrandFor(probe.manufacturer);
    final brand = oemBrands(l).firstWhere((b) => b.id == brandId);
    final makerName = (probe.manufacturer ?? '').isEmpty ? brand.name : probe.manufacturer!;

    Future<void> recheck() async {
      ref.invalidate(trackingProbeStateProvider);
      await ref.read(trackingProbeStateProvider.future);
    }

    final batteryStamp = switch (probe.batteryOptimised) {
      false => StatusBadge(AppStatus.paid, label: l.trackSetupAllowed),
      true => StatusPill(icon: AloIcons.warning_amber_rounded, label: l.trackSetupNotAllowed, status: AppStatus.dueToday),
      null => StatusPill(icon: AloIcons.info_outline_rounded, label: l.trackSetupUnknown, status: AppStatus.pending),
    };
    final (statusLabel, statusStyle, statusIcon) = !onDuty
        ? (l.trackSetupOffDuty, StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh), AloIcons.location_disabled_rounded)
        // FR-MF-170: a break that pauses location is expected, never the red "not running".
        : ref.watch(trackingBreakPausedProvider)
            ? (l.dutyBreakLocationOff, sem.warning, AloIcons.coffee_rounded)
        : probe.authFailed == true
            ? (l.trackSetupAuthFailed, sem.warning, AloIcons.sync_problem_rounded)
            : running
                ? (l.trackSetupRunning, sem.success, AloIcons.my_location_rounded)
                : (l.trackSetupNotRunning, sem.danger, AloIcons.location_off_rounded);

    return Scaffold(
      appBar: paperAppBar(context),
      body: RefreshIndicator(
        onRefresh: recheck,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: Space.s48),
          children: [
            PageHead(kicker: l.trackingTitle, title: l.trackSetupTitle),
            Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: InfoBanner(icon: AloIcons.info_outline_rounded, text: l.trackSetupWhy)),
            const SizedBox(height: Space.s20),
            // Three steps down one page, ruled apart. No cards.
            Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: cs.onSurface)),
            _Step(
              title: l.trackSetupBatteryTitle,
              status: batteryStamp,
              children: [
                Text(l.trackSetupBatteryBody, style: t.bodyMedium),
                if (probe.batteryOptimised != false) ...[
                  const SizedBox(height: Space.s12),
                  FilledButton.icon(
                    key: const Key('tracking-setup-battery'),
                    icon: const Icon(AloIcons.battery_charging_full_rounded),
                    label: Text(l.trackSetupAllow),
                    onPressed: () async {
                      await NativeTrackingService.requestIgnoreBatteryOptimisations();
                      await recheck();
                    },
                  ),
                ],
              ],
            ),
            const LedgerRule(endIndent: Space.screen),
            _Step(
              title: l.trackSetupAutostartTitle,
              children: [
                Text(l.trackSetupAutostartBody(makerName), style: t.bodyMedium),
                const SizedBox(height: Space.s12),
                OemSteps(steps: brand.steps),
                const SizedBox(height: Space.s4),
                OutlinedButton.icon(
                  key: const Key('tracking-setup-oem'),
                  icon: const Icon(AloIcons.open_in_new_rounded),
                  label: Text(l.trackSetupOpenSettings),
                  onPressed: () async {
                    final ok = await NativeTrackingService.openBackgroundSettings();
                    if (!ok && context.mounted) showAppSnack(context, l.trackSetupOpenFailed, icon: AloIcons.info_outline_rounded);
                  },
                ),
                TextButton(onPressed: () => context.push('/location/battery-guide'), child: Text(l.trackSetupAllBrands)),
              ],
            ),
            const LedgerRule(endIndent: Space.screen),
            _Step(
              title: l.trackSetupStatusTitle,
              children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Padding(padding: const EdgeInsets.only(top: Space.s2), child: Icon(statusIcon, color: statusStyle.fg)),
                  const SizedBox(width: Space.s12),
                  Expanded(child: Text(statusLabel, style: t.bodyLarge!.copyWith(color: statusStyle.fg, fontWeight: FontWeight.w600))),
                ]),
              ],
            ),
            const LedgerRule(endIndent: Space.screen),
          ],
        ),
      ),
    );
  }
}

/// One step of the set-up: its title with an optional stamp, then what to do. On the paper, between two rules.
class _Step extends StatelessWidget {
  const _Step({required this.title, required this.children, this.status});
  final String title;
  final Widget? status;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(header: true, child: Text(title, style: t.titleMedium)),
        if (status != null) ...[const SizedBox(height: Space.s4), Align(alignment: AlignmentDirectional.centerStart, child: status!)],
        const SizedBox(height: Space.s8),
        ...children,
      ]),
    );
  }
}

/// Today card (FR-M-078): shown only on duty when background tracking is not healthy; a tap opens the set-up.
class TrackingHealthBanner extends ConsumerWidget {
  const TrackingHealthBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issue = ref.watch(trackingIssueProvider);
    if (issue == null) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final (text, tone, icon) = switch (issue) {
      TrackingIssue.notRunning => (l.trackHealthOff, BannerTone.danger, AloIcons.location_off_rounded),
      TrackingIssue.authRefused => (l.trackHealthAuth, BannerTone.warning, AloIcons.sync_problem_rounded),
      TrackingIssue.batteryOptimised => (l.trackHealthBattery, BannerTone.warning, AloIcons.battery_alert_rounded),
    };
    return Semantics(
      liveRegion: true,
      child: InfoBanner(key: const Key('tracking-health-banner'), icon: icon, tone: tone, text: text, onTap: () => context.push('/location/background-setup')),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/customers/customers.dart';
import '../l10n/app_localizations.dart';
import '../core/location/gps_status.dart';
import '../core/providers.dart';
import '../core/settings/ui_prefs.dart';
import '../core/theme/alo_icons.dart';
import '../core/theme/status_colors.dart';
import '../core/theme/tokens.dart';
import '../core/ui/chips.dart';

/// One quiet pill for "where am I working and am I connected" (design guide §2.6): the branch in view and an
/// online / offline dot. A tap opens the status sheet: branch switch (more than one branch), internet, GPS, sync.
/// Replaces the coloured branch bar.
class StatusPill extends ConsumerWidget {
  const StatusPill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final branches = ref.watch(branchListProvider);
    // A branch that is no longer on the phone (access changed) falls back to all.
    final picked = ref.watch(selectedBranchIdProvider);
    final selected = branches.containsKey(picked) ? picked : null;
    final name = selected != null ? branches[selected]! : (branches.length == 1 ? branches.values.first : l.filterAllBranches);
    final online = (ref.watch(syncStatusProvider).value ?? ref.read(syncEngineProvider).current).online;
    final net = online ? l.networkOnline : l.syncOffline;
    return Semantics(
      button: true,
      liveRegion: true,
      label: l.statusPillA11y(name, net),
      excludeSemantics: true,
      child: Material(
        color: online ? cs.surface : cs.surfaceContainerHigh,
        shape: StadiumBorder(side: BorderSide(color: cs.outlineVariant)),
        child: InkWell(
          key: const Key('status-pill'),
          customBorder: const StadiumBorder(),
          onTap: () => showStatusSheet(context),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40, minWidth: Sizes.minTarget),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.s12),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                // Owner request 2026-11-23: online / offline in words at the top, left of the GPS icon.
                OnlineDot(color: online ? cs.onSurface : cs.onSurfaceVariant),
                Container(width: 1, height: 16, margin: const EdgeInsets.symmetric(horizontal: Space.s8), color: cs.outlineVariant),
                Flexible(child: Text(name, style: t.labelMedium, maxLines: 1, overflow: TextOverflow.ellipsis, softWrap: false)),
                const SizedBox(width: Space.s4),
                Icon(AloIcons.expand_more_rounded, size: 16, color: cs.onSurfaceVariant),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// The status sheet: which branch is in view (and the switch), internet, GPS and sync, each as one ledger row.
Future<void> showStatusSheet(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _StatusSheet(),
    );

class _StatusSheet extends ConsumerWidget {
  const _StatusSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final sem = context.semanticColors;
    final f = ref.watch(fmtProvider);
    final branches = ref.watch(branchListProvider);
    final picked = ref.watch(selectedBranchIdProvider);
    final selected = branches.containsKey(picked) ? picked : null;
    final online = (ref.watch(syncStatusProvider).value ?? ref.read(syncEngineProvider).current).online;
    final gps = ref.watch(gpsEnabledProvider).value ?? true;
    final pending = ref.watch(pendingCountProvider).value ?? 0;
    final failed = (ref.watch(failedCountProvider).value ?? 0) + (ref.watch(openConflictCountProvider).value ?? 0);

    Widget state(IconData icon, String label, String value, StatusStyle st) => ListTile(
          leading: Icon(icon, color: st.fg),
          title: Text(label),
          trailing: Text(value, style: t.labelLarge!.copyWith(color: st.fg)),
        );
    final quiet = StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh);

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8),
        child: ListView(shrinkWrap: true, padding: const EdgeInsets.only(bottom: Space.s16), children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.s20, 0, Space.s20, Space.s8),
            child: Semantics(header: true, child: Text(l.statusSheetTitle, style: t.titleLarge)),
          ),
          state(online ? AloIcons.wifi_rounded : AloIcons.wifi_off_rounded, l.statusNetwork, online ? l.networkOnline : l.syncOffline, online ? sem.success : quiet),
          const Divider(indent: Space.s20, endIndent: Space.s20),
          state(gps ? AloIcons.gps_fixed_rounded : AloIcons.gps_off_rounded, l.statusGps, gps ? l.gpsStatusOn : l.gpsStatusOff, gps ? sem.success : sem.danger),
          const Divider(indent: Space.s20, endIndent: Space.s20),
          ListTile(
            leading: Icon(failed > 0 ? AloIcons.sync_problem_rounded : AloIcons.sync_rounded, color: failed > 0 ? sem.danger.fg : cs.onSurfaceVariant),
            title: Text(l.statusSync),
            subtitle: Text(l.statusOpenSync),
            trailing: failed + pending > 0 ? Badge(label: Text(f.num(failed + pending)), backgroundColor: failed > 0 ? sem.danger.fg : cs.outline) : const Icon(AloIcons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).pop();
              context.push('/sync');
            },
          ),
          if (branches.length > 1) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.s20, Space.s20, Space.s20, Space.s4),
              child: Text(l.statusBranch, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
            ),
            for (final e in <MapEntry<String?, String>>[MapEntry(null, l.filterAllBranches), ...branches.entries])
              ListTile(
                key: ValueKey('status-branch-${e.key ?? 'all'}'),
                leading: Icon(e.key == selected ? AloIcons.radio_button_checked_rounded : AloIcons.radio_button_unchecked_rounded, color: e.key == selected ? cs.primary : cs.outline),
                title: Text(e.value, maxLines: 1, overflow: TextOverflow.ellipsis),
                selected: e.key == selected,
                onTap: () {
                  ref.read(selectedBranchIdProvider.notifier).state = e.key;
                  Navigator.of(context).pop();
                },
              ),
          ],
        ]),
      ),
    );
  }
}

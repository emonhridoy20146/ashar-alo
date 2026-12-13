import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/field_api.dart' show ApiFailureKind;
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/status_badge.dart';
import '../../../core/ui/sync_progress.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth.dart';
import 'permission_requests.dart';

/// Privacy & tracking consent (versioned). Honest tracking principle.
class ConsentScreen extends ConsumerWidget {
  const ConsentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final items = [
      (AloIcons.schedule_rounded, l.consentDutyOnly),
      (AloIcons.map_rounded, l.consentWhy),
      (AloIcons.visibility_rounded, l.consentVisible),
      (AloIcons.photo_camera_rounded, l.consentPhotos),
      (AloIcons.auto_delete_rounded, l.consentRetention),
      (AloIcons.lock_person_rounded, l.consentMembers),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: Space.s16),
                children: [
                  BrandHero(title: l.consentTitle, subtitle: l.consentIntro),
                  // What is recorded, as the lines of a page: a rule above, a hairline between.
                  Padding(padding: const EdgeInsets.symmetric(horizontal: Space.s24), child: Container(height: 1.5, color: cs.onSurface)),
                  for (final (i, (icon, text)) in items.indexed) ...[
                    if (i > 0) const Divider(height: 1, indent: Space.s24, endIndent: Space.s24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Space.s24, vertical: Space.s16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(padding: const EdgeInsets.only(top: Space.s2), child: Icon(icon, size: 24, color: cs.primary)),
                          const SizedBox(width: Space.s16),
                          Expanded(child: Text(text, style: t.bodyLarge)),
                        ],
                      ),
                    ),
                  ],
                  const Divider(height: 1, indent: Space.s24, endIndent: Space.s24),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(Space.s24, Space.s12, Space.s24, 0),
                    child: Text(l.consentVersion('2026-11-v1'), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.s24, Space.s8, Space.s24, Space.s24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(AloIcons.check_rounded),
                  onPressed: () => ref.read(sessionProvider.notifier).acceptConsent(),
                  label: Text(l.consentAgree),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Permissions primer: ALL permissions are mandatory before the user can
/// proceed. No "Later" button — field staff must grant every permission.
class PermissionsPrimerScreen extends ConsumerStatefulWidget {
  const PermissionsPrimerScreen({super.key});
  @override
  ConsumerState<PermissionsPrimerScreen> createState() => _PermissionsPrimerScreenState();
}

class _PermissionsPrimerScreenState extends ConsumerState<PermissionsPrimerScreen> with WidgetsBindingObserver {
  final _granted = <String>{};
  final _permanentlyDenied = <String>{};
  static const _ids = ['location', 'camera', 'notifications', 'battery'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkAll();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _checkAll();
  }

  Future<void> _checkAll() async {
    final req = ref.read(permissionRequesterProvider);
    for (final id in _ids) {
      final ok = await req.isGranted(id);
      if (ok && mounted) {
        setState(() {
          _granted.add(id);
          _permanentlyDenied.remove(id);
        });
      }
    }
  }

  Future<void> _ask(String id) async {
    if (_permanentlyDenied.contains(id)) {
      await _openAppSettings();
      return;
    }
    final r = await ref.read(permissionRequesterProvider).request(id);
    if (!mounted) return;
    switch (r) {
      case PermissionResult.granted:
        setState(() {
          _granted.add(id);
          _permanentlyDenied.remove(id);
        });
      case PermissionResult.permanentlyDenied:
        setState(() => _permanentlyDenied.add(id));
      case PermissionResult.denied:
        if (id == 'battery') await _openBatterySettings();
    }
  }

  Future<void> _openBatterySettings() async {
    try {
      await const MethodChannel('bd.asharalo.field/permissions').invokeMethod('openBatterySettings');
    } catch (_) {
      await _openAppSettings();
    }
  }

  Future<void> _openAppSettings() async {
    try {
      const channel = MethodChannel('bd.asharalo.field/permissions');
      await channel.invokeMethod('openAppSettings');
    } catch (_) {
      await Geolocator.openAppSettings();
    }
  }

  bool get _allGranted => _ids.where((id) => id != 'battery').every(_granted.contains);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final deniedHints = {
      'location': l.primerDeniedLocation,
      'camera': l.primerDeniedCamera,
      'notifications': l.primerDeniedNotifications,
      'battery': l.primerDeniedBattery,
    };
    final items = [
      ('location', AloIcons.location_on_rounded, l.primerLocation, l.primerLocationBody),
      ('camera', AloIcons.photo_camera_rounded, l.primerCamera, l.primerCameraBody),
      ('notifications', AloIcons.notifications_active_rounded, l.primerNotifications, l.primerNotificationsBody),
      ('battery', AloIcons.battery_saver_rounded, l.primerBattery, l.primerBatteryBody),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: Space.s16),
                children: [
                  BrandHero(title: l.primerTitle, subtitle: l.primerRequired),
                  // One ledger row per permission: what it is, why, and "allow" or the stamp once it is given.
                  Padding(padding: const EdgeInsets.symmetric(horizontal: Space.s24), child: Container(height: 1.5, color: cs.onSurface)),
                  for (final (i, (id, icon, title, body)) in items.indexed) ...[
                    if (i > 0) const Divider(height: 1, indent: Space.s24, endIndent: Space.s24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Space.s24, vertical: Space.s16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(padding: const EdgeInsets.only(top: Space.s2), child: Icon(icon, color: cs.primary)),
                          const SizedBox(width: Space.s16),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(title, style: t.titleMedium),
                              const SizedBox(height: Space.s2),
                              Text(body, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                              if (!_granted.contains(id) && _permanentlyDenied.contains(id)) ...[
                                const SizedBox(height: Space.s4),
                                Text(l.primerDeniedForever, style: t.bodySmall!.copyWith(color: sem.warning.fg)),
                              ] else if (!_granted.contains(id)) ...[
                                const SizedBox(height: Space.s4),
                                Text(deniedHints[id] ?? '', style: t.bodySmall!.copyWith(color: cs.error)),
                              ],
                              const SizedBox(height: Space.s8),
                              if (_granted.contains(id))
                                StatusBadge(AppStatus.paid, label: l.primerAllowed)
                              else
                                FilledButton.tonal(
                                  style: FilledButton.styleFrom(minimumSize: const Size(96, Sizes.minTarget)),
                                  onPressed: () => _ask(id),
                                  child: Text(_permanentlyDenied.contains(id) ? l.primerOpenSettings : l.primerAllow),
                                ),
                            ]),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const Divider(height: 1, indent: Space.s24, endIndent: Space.s24),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.s24, Space.s8, Space.s24, Space.s24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _allGranted ? () => ref.read(sessionProvider.notifier).finishPrimer() : null,
                  child: Text(l.actionContinue),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// How long "সম্পন্ন" shows after the first download (FR-M-094).
const bootstrapDoneHold = Duration(milliseconds: 700);

/// Initial bootstrap with progress (NFR-M-004, FR-M-094: percentage, what is loading, the counts).
class BootstrapScreen extends ConsumerStatefulWidget {
  const BootstrapScreen({super.key});
  @override
  ConsumerState<BootstrapScreen> createState() => _BootstrapScreenState();
}

class _BootstrapScreenState extends ConsumerState<BootstrapScreen> {
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  Future<void> _run() async {
    setState(() => _failed = false);
    // FR-M-094: "সম্পন্ন" stays a moment before Today opens.
    await ref.read(sessionProvider.notifier).runBootstrap(beforeAdvance: () => Future<void>.delayed(bootstrapDoneHold));
    if (!mounted) return;
    final st = ref.read(syncEngineProvider).current;
    if (st.lastErrorCode != null) setState(() => _failed = true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final status = ref.watch(syncStatusProvider).value ?? const SyncStatus();
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: Space.s32),
          children: [
            BrandHero(title: l.bootstrapTitle, subtitle: l.bootstrapBody),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.s24),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (_failed) ...[
                  // Owner report 2026-12-03: why it stopped (no internet / the server slow / a server problem), and
                  // that a retry continues from what is already downloaded.
                  InfoBanner(
                    key: const Key('bootstrap-failed'),
                    icon: status.lastErrorKind == ApiFailureKind.offline ? AloIcons.wifi_off_rounded : AloIcons.cloud_off_rounded,
                    text: bootstrapFailureText(l, status),
                    tone: BannerTone.warning,
                  ),
                  if ((ref.watch(snapshotProgressProvider).value?.total ?? 0) > 0) ...[
                    const SizedBox(height: Space.s12),
                    Text(l.bootstrapResumeNote(ref.watch(fmtProvider).count(ref.watch(snapshotProgressProvider).value!.total)), key: const Key('bootstrap-resume'), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                  ],
                  const SizedBox(height: Space.s24),
                  FilledButton.icon(onPressed: _run, icon: const Icon(AloIcons.refresh_rounded), label: Text(l.actionRetry)),
                ] else
                  SyncProgressView(progress: status.bootstrap ?? const BootstrapProgress()),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

/// 426 → update screen; the queue stays intact (FR-M-017).
class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                BrandHero(title: l.updateTitle, subtitle: l.updateBody),
                // The horizon: nothing else to do on this page.
                Padding(padding: const EdgeInsets.symmetric(horizontal: Space.s24), child: Container(height: 1.5, color: cs.outline)),
                const SizedBox(height: Space.s4 + 2),
                Padding(padding: const EdgeInsets.symmetric(horizontal: Space.s64), child: Container(height: 1.5, color: cs.outlineVariant)),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.s24, Space.s8, Space.s24, Space.s24),
            child: FilledButton.icon(onPressed: () {}, icon: const Icon(AloIcons.system_update_rounded), label: Text(l.updateButton)),
          ),
        ]),
      ),
    );
  }
}

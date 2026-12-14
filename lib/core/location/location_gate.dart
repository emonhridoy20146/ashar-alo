import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../theme/status_colors.dart';
import '../theme/tokens.dart';
import 'action_location.dart';
import 'gps_status.dart';
import '../ui/path_text.dart';

/// What must still be done before the app (and duty) can be used (FR-M-090). Duty needs location permission
/// "Allow all the time" (so the native service keeps sending while the screen is off or the app is closed),
/// precise location (FR-MF-175: Android's "approximate" location can be kilometres off) and the location switch on.
enum LocationGateStep { permission, always, precise, gps }

/// The phone's location state as the gate sees it; null = unknown (no platform channel, e.g. tests, or a platform
/// that does not say): unknown never blocks.
typedef LocationGateProbe = ({LocationPermission? permission, bool? gpsOn, LocationAccuracyStatus? accuracy});

/// Pure rule (unit-tested): the steps still missing, in the order the staff member does them
/// (permission → always → precise → gps).
List<LocationGateStep> missingGateSteps(LocationGateProbe p) => [
      if (p.permission == LocationPermission.denied ||
          p.permission == LocationPermission.deniedForever ||
          p.permission == LocationPermission.unableToDetermine)
        LocationGateStep.permission,
      if (p.permission != null && p.permission != LocationPermission.always) LocationGateStep.always,
      // Android 12+: the user chose "Approximate" in the permission dialog or turned off "Use precise location".
      if (p.accuracy == LocationAccuracyStatus.reduced) LocationGateStep.precise,
      if (p.gpsOn == false) LocationGateStep.gps,
    ];

/// Reads permission, precise / approximate and the location switch; tests override it.
final locationGateProbeProvider = Provider<Future<LocationGateProbe> Function()>((ref) => () async {
      LocationPermission? perm;
      bool? gps;
      LocationAccuracyStatus? accuracy;
      try {
        perm = await Geolocator.checkPermission();
      } catch (_) {}
      try {
        gps = await Geolocator.isLocationServiceEnabled();
      } catch (_) {}
      try {
        // Android answers precise / reduced (an error without any location permission); other platforms may not.
        accuracy = await Geolocator.getLocationAccuracy();
      } catch (_) {}
      return (permission: perm, gpsOn: gps, accuracy: accuracy);
    });

/// Blocks the entire app until location permission is "Allow all the time", precise and GPS is on (FR-M-090,
/// FR-MF-175), with guided
/// steps: each step says what to press, and the gate opens by itself once everything is done. Shown over the app
/// shell once the user is signed in. It only reads the phone's settings; it never takes a location itself.
///
/// Owner decision 2026-11-30: it blocks **only while on duty** ([onDuty]: on duty or on a break). Off duty the app
/// is never blocked (CLAUDE.md §2.6: no location is needed off duty); after work-in the gate appears at once if a
/// step is missing.
class LocationGateScreen extends ConsumerStatefulWidget {
  const LocationGateScreen({super.key, required this.onDuty, required this.child});
  final bool onDuty;
  final Widget child;

  @override
  ConsumerState<LocationGateScreen> createState() => _LocationGateScreenState();
}

class _LocationGateScreenState extends ConsumerState<LocationGateScreen> with WidgetsBindingObserver {
  List<LocationGateStep> _missing = const [];
  bool _checking = false;
  int _alwaysTries = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void didUpdateWidget(LocationGateScreen old) {
    super.didUpdateWidget(old);
    // Work-in: check again now, so a step changed while off duty is seen at once.
    if (widget.onDuty && !old.onDuty) _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _check();
  }

  Future<void> _check() async {
    if (_checking) return;
    _checking = true;
    try {
      final missing = missingGateSteps(await ref.read(locationGateProbeProvider)());
      if (mounted) setState(() => _missing = missing);
    } catch (_) {
    } finally {
      _checking = false;
    }
  }

  Future<void> _allowLocation() async {
    await requestLocationPermission();
    await _check();
  }

  /// Android 11+ shows "Allow all the time" only on the app's permission screen: the first tap asks Android (which
  /// opens that screen or a dialog), later taps open the app's settings directly.
  Future<void> _allowAlways() async {
    _alwaysTries++;
    try {
      final r = _alwaysTries == 1 ? await Geolocator.requestPermission() : null;
      if (r != LocationPermission.always) await Geolocator.openAppSettings();
    } catch (_) {}
    await _check();
  }

  /// Precise location is switched on in the app's permission screen (Settings → Apps → আশার আলো → Permissions →
  /// Location → "Use precise location"). `Geolocator.requestTemporaryFullAccuracy` is iOS-only (the Android plugin
  /// does not implement it), so Android goes straight to the app's settings; the gate re-checks on return.
  Future<void> _allowPrecise() async {
    try {
      await Geolocator.openAppSettings();
    } catch (_) {}
    await _check();
  }

  Future<void> _turnOnGps() async {
    await turnOnGps();
    await _check();
  }

  @override
  Widget build(BuildContext context) {
    // The location switch is followed live, so turning GPS on opens the gate without a tap.
    ref.listen(gpsEnabledProvider, (_, _) => _check());
    if (!widget.onDuty || _missing.isEmpty) return widget.child;

    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final next = _missing.first;
    return Scaffold(
      key: const Key('location-gate'),
      backgroundColor: cs.surface,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Space.s24),
          children: [
            const SizedBox(height: Space.s16),
            Icon(AloIcons.location_off_rounded, size: 64, color: cs.error),
            const SizedBox(height: Space.s16),
            Text(l.locationGateDutyTitle, style: t.headlineSmall, textAlign: TextAlign.center),
            const SizedBox(height: Space.s8),
            Text(l.locationGateDutyBody, style: t.bodyLarge!.copyWith(color: cs.onSurfaceVariant), textAlign: TextAlign.center),
            const SizedBox(height: Space.s24),
            _GateStepTile(
              key: const Key('gate-step-permission'),
              title: l.locationGateStepPermission,
              hint: l.locationGateStepPermissionHint,
              done: !_missing.contains(LocationGateStep.permission),
              action: next == LocationGateStep.permission ? (label: l.locationGatePermission, icon: AloIcons.location_on_rounded, onPressed: _allowLocation) : null,
            ),
            _GateStepTile(
              key: const Key('gate-step-always'),
              title: l.locationGateStepAlways,
              hint: l.locationGateStepAlwaysHint,
              done: !_missing.contains(LocationGateStep.always),
              action: next == LocationGateStep.always ? (label: l.locationGateAllowAlways, icon: AloIcons.share_location_rounded, onPressed: _allowAlways) : null,
            ),
            _GateStepTile(
              key: const Key('gate-step-precise'),
              title: l.locationGateStepPrecise,
              hint: l.locationGateStepPreciseHint,
              done: !_missing.contains(LocationGateStep.precise),
              action: next == LocationGateStep.precise ? (label: l.locationGatePreciseOpen, icon: AloIcons.gps_fixed_rounded, onPressed: _allowPrecise) : null,
            ),
            _GateStepTile(
              key: const Key('gate-step-gps'),
              title: l.locationGateStepGps,
              hint: l.locationGateStepGpsHint,
              done: !_missing.contains(LocationGateStep.gps),
              // GPS can be turned on at any time, also before the permission steps.
              action: _missing.contains(LocationGateStep.gps) ? (label: l.gpsTurnOn, icon: AloIcons.gps_fixed_rounded, onPressed: _turnOnGps) : null,
            ),
            const SizedBox(height: Space.s16),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                icon: const Icon(AloIcons.refresh_rounded),
                onPressed: _check,
                label: Text(l.locationGateRetry),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GateStepTile extends StatelessWidget {
  const _GateStepTile({super.key, required this.title, required this.hint, required this.done, this.action});
  final String title;
  final String hint;
  final bool done;
  final ({String label, IconData icon, Future<void> Function() onPressed})? action;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final a = action;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.s12),
      child: Container(
        padding: const EdgeInsets.all(Space.s16),
        decoration: BoxDecoration(color: done ? sem.success.bg : cs.surfaceContainer, borderRadius: Radii.brLg),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          MergeSemantics(
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Semantics(
                label: done ? l.locationGateStepDone : l.locationGateStepTodo,
                child: ExcludeSemantics(
                  child: Icon(done ? AloIcons.check_circle_rounded : AloIcons.radio_button_unchecked_rounded, color: done ? sem.success.fg : cs.onSurfaceVariant),
                ),
              ),
              const SizedBox(width: Space.s12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: t.titleMedium),
                  if (!done) ...[
                    const SizedBox(height: Space.s4),
                    PathText(hint, style: t.bodyLarge!.copyWith(color: cs.onSurfaceVariant)),
                  ],
                ]),
              ),
            ]),
          ),
          if (!done && a != null) ...[
            const SizedBox(height: Space.s12),
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              icon: Icon(a.icon),
              onPressed: a.onPressed,
              label: Text(a.label),
            ),
          ],
        ]),
      ),
    );
  }
}

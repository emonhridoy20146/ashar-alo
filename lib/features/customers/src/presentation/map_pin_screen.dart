import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/feature/feature_manifest.dart';
import '../../../../core/location/fix_grade.dart';
import '../../../../core/location/location_engine.dart';
import '../../../../core/map/map_defaults.dart';
import '../../../../core/media/media.dart';
import '../../../../core/providers.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/status_colors.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/ui/busy.dart';
import '../../../../core/ui/common.dart';
import '../../../../core/ui/paper.dart';
import '../../../../l10n/app_localizations.dart';
import '../customer_providers.dart';
import '../domain/customer.dart';
import '../domain/map_pin.dart';
import '../pin_correction.dart';
import '../../../../core/map/map_tiles.dart';

/// Set or move a customer's pin (FR-CUS-008, FR-CUS-011), ride-app style:
/// the pin stays in the middle and the map moves under it. Starts at the
/// customer's pin, else at the phone's position, else at the app's default
/// (Galachipa). Map places show as landmarks. Works offline (the pin is
/// saved and sent later); only the map tiles need the network.
class MapPinScreen extends ConsumerStatefulWidget {
  const MapPinScreen({super.key, required this.customerId});
  final String customerId;
  @override
  ConsumerState<MapPinScreen> createState() => _MapPinScreenState();
}

class _MapPinScreenState extends ConsumerState<MapPinScreen> {
  final _map = MapController();
  final _note = TextEditingController();
  LatLng? _start;
  LatLng? _point;
  bool _ready = false;
  bool _moving = false;
  bool _touched = false;
  bool _locating = true;
  GeoFix? _phone;
  Uint8List? _photo;
  bool _busy = false;

  /// The staff chose to place the pin by moving the map after a poor fix (FR-MF-176): the GPS warning steps aside
  /// for the "drag the map" hint.
  bool _placeOnMap = false;
  final _poorFixKey = GlobalKey();
  final _placeHintKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    unawaited(_locate());
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  /// Fresh fix of the phone. Brings the map there when asked (my-location
  /// button), or on first open for a customer without a pin until the staff
  /// has moved the map themself.
  Future<void> _locate({bool bringHere = false}) async {
    setState(() => _locating = true);
    final fix = await ref.read(locationEngineProvider).currentFix();
    if (!mounted) return;
    setState(() {
      _phone = fix ?? _phone;
      _locating = false;
      // Asking for the phone's position again means the staff wants the GPS way again.
      if (bringHere && fix != null) _placeOnMap = false;
    });
    // Asked for, but no position: say so instead of doing nothing (GPS off, no permission, no sky).
    if (bringHere && fix == null) showAppSnack(context, AppLocalizations.of(context).pinNoFix, icon: AloIcons.gps_off_rounded);
    _jumpToPhone(always: bringHere);
    // A poor fix is never refused silently: bring its explanation (retry / place on the map) into view.
    if (fix != null && gradeFix(fix.accuracyM) == FixGrade.poor) _showInSheet(_poorFixKey);
  }

  void _showInSheet(GlobalKey key) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = key.currentContext;
      if (c != null && c.mounted) Scrollable.ensureVisible(c, duration: Motion.fast);
    });
  }

  /// "ম্যাপে বসান": the GPS is not used to place the pin; the map stays where the staff puts it.
  void _choosePlaceOnMap() {
    setState(() {
      _placeOnMap = true;
      _touched = true;
    });
    _showInSheet(_placeHintKey);
  }

  void _jumpToPhone({bool always = false}) {
    final fix = _phone;
    final c = ref.read(customerProvider(widget.customerId)).value;
    if (fix != null && _ready && (always || (!_touched && c != null && !c.hasPin))) _go(LatLng(fix.lat, fix.lng));
  }

  void _go(LatLng p, {double? zoom}) {
    _map.move(p, zoom ?? (_map.camera.zoom < 17 ? 18 : _map.camera.zoom));
    setState(() => _point = p);
  }

  Future<void> _takePhoto() async {
    final bytes = await ref.read(photoCapturerProvider).capture(context);
    if (bytes != null) setState(() => _photo = bytes);
  }

  Future<void> _typeCoords() async {
    final p = await showDialog<({double lat, double lng})>(context: context, builder: (_) => const _CoordsDialog());
    if (p != null && mounted) {
      _touched = true;
      _go(LatLng(p.lat, p.lng), zoom: 18);
    }
  }

  void _onEvent(MapEvent e) {
    final moving = switch (e) {
      MapEventMoveStart() || MapEventFlingAnimationStart() || MapEventDoubleTapZoomStart() => true,
      MapEventMoveEnd() || MapEventFlingAnimationEnd() || MapEventFlingAnimationNotStarted() || MapEventDoubleTapZoomEnd() => false,
      _ => _moving,
    };
    if (moving != _moving) setState(() => _moving = moving);
  }

  Future<void> _send(Customer c, LatLng p, MapPinCheck check) async {
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    await ref.read(pinCorrectionServiceProvider).record(customer: c, lat: p.latitude, lng: p.longitude, phone: _phone, photo: _photo, note: _note.text);
    if (!mounted) return;
    showAppSnack(context, check.appliesAtOnce ? l.pinSentApplied : l.pinSent);
    // Opened from a link (nothing under it): show the customer instead.
    context.canPop() ? context.pop() : context.go('/customers/${c.id}');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final tilesOn = ref.watch(mapTilesEnabledProvider);
    final policy = ref.watch(staffPinApprovalProvider);
    final approver = ref.watch(canApprovePinsProvider);
    final c = ref.watch(customerProvider(widget.customerId)).value;
    if (c == null) return Scaffold(appBar: paperAppBar(context), body: const LedgerSkeleton());

    final old = c.hasPin ? LatLng(c.row.lat!, c.row.lng!) : null;
    final start = _start ??= old ?? (_phone != null ? LatLng(_phone!.lat, _phone!.lng) : null) ?? defaultMapCenter;
    final p = _point ?? start;
    final check = checkMapPin(lat: p.latitude, lng: p.longitude, phone: _phone, customerHasUsablePin: c.pinUsable, policy: policy, canApprove: approver);
    final movedM = old == null ? null : distanceMeters(old.latitude, old.longitude, p.latitude, p.longitude);

    return Scaffold(
      // The bar only carries the back arrow and "type the coordinates"; the page's name heads the sheet below.
      appBar: paperAppBar(
        context,
        actions: [IconButton(tooltip: l.pinTypeCoords, onPressed: _typeCoords, icon: const Icon(AloIcons.edit_location_alt_rounded)), const SizedBox(width: Space.s8)],
      ),
      body: LayoutBuilder(
        builder: (context, box) => Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Semantics(
                    label: l.pinMapLabel,
                    child: FlutterMap(
                      mapController: _map,
                      options: MapOptions(
                        initialCenter: start,
                        initialZoom: old != null || _phone != null ? 18 : defaultMapZoom,
                        maxZoom: ref.watch(mapProviderConfigProvider).maxZoom.toDouble(),
                        backgroundColor: cs.surfaceContainer,
                        interactionOptions: const InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
                        onMapReady: () {
                          _ready = true;
                          _jumpToPhone();
                        },
                        onMapEvent: _onEvent,
                        onPositionChanged: (camera, gesture) {
                          if (gesture) _touched = true;
                          setState(() => _point = camera.center);
                        },
                        onTap: (_, at) {
                          _touched = true;
                          _go(at, zoom: _map.camera.zoom);
                        },
                      ),
                      children: [
                        if (tilesOn) AloTileLayer(config: ref.watch(mapProviderConfigProvider)),
                        // Landmarks of other features (map places) help find the spot; reference only, so a tap still moves the pin.
                        for (final x in ref.watch(mapLayersProvider)) x.layer(context, ref, MapLayerMode.reference),
                        // How far the phone's own position may be off: a pin placed from GPS is only as good as this.
                        if (_phone != null && _phone!.accuracyM > 0)
                          CircleLayer(circles: [
                            CircleMarker(
                              point: LatLng(_phone!.lat, _phone!.lng),
                              radius: _phone!.accuracyM,
                              useRadiusInMeter: true,
                              color: cs.primary.withValues(alpha: 0.10),
                              borderColor: cs.primary.withValues(alpha: 0.45),
                              borderStrokeWidth: 1,
                            ),
                          ]),
                        MarkerLayer(
                          markers: [
                            if (old != null) Marker(point: old, width: 24, height: 24, child: const _OldPin()),
                            if (_phone != null) Marker(point: LatLng(_phone!.lat, _phone!.lng), width: 28, height: 28, child: const _PhoneDot()),
                          ],
                        ),
                        if (tilesOn)
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(Space.s4, Space.s4, Space.s4, MapFootSheet.overlap + Space.s4),
                              child: Text(ref.watch(mapProviderConfigProvider).attributionLine, style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant)),
                            ),
                          ),
                      ],
                    ),
                  ),
                  // The pin itself: fixed in the middle, its tip on the map centre.
                  IgnorePointer(
                    child: Center(child: _CentrePin(lifted: _moving)),
                  ),
                  Positioned(
                    right: Space.screen,
                    bottom: MapFootSheet.overlap + Space.s12,
                    child: PaperRoundButton(icon: AloIcons.my_location_rounded, tooltip: l.mapMyLocation, busy: _locating, onPressed: _locating ? null : () => _locate(bringHere: true)),
                  ),
                ],
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: box.maxHeight * 0.45),
              // The sheet: the member as the kicker, the page's name as its title, then what the pin says as rows.
              child: MapFootSheet(
                // Not a lazy list: the whole sheet is short, and what is scrolled out of view still exists (TalkBack,
                // and the notice that says whether a manager must approve).
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
                    Text(c.nameOf(lang), style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
                    Semantics(header: true, child: Text(c.hasPin ? l.actionCorrectLocation : l.actionSetLocation, style: t.titleLarge)),
                    const SizedBox(height: Space.s4),
                    Text(l.pinIntro, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                    const SizedBox(height: Space.s12),
                    const Divider(height: 1),
                    const SizedBox(height: Space.s12),
                    Semantics(
                      liveRegion: true,
                      label: '${l.pinAt} ${formatCoords(p.latitude, p.longitude)}',
                      excludeSemantics: true,
                      child: Row(
                        children: [
                          Icon(AloIcons.location_on_rounded, size: 20, color: cs.primary),
                          const SizedBox(width: Space.s8),
                          // Flexible: at font scale 1.3 the mono coordinates are wider than a 360 dp sheet.
                          Flexible(child: Text(formatCoords(p.latitude, p.longitude), style: AppTheme.mono(t.bodyMedium!))),
                        ],
                      ),
                    ),
                    if (movedM != null) Text(l.pinDistanceFromOld(f.distance(movedM)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                    Text(
                      _locating && _phone == null
                          ? l.collectGpsSearching
                          : check.phoneDistanceM == null
                          ? l.pinPhoneUnknown
                          : (check.farFromPhone ? l.pinPhoneFar(f.distance(check.phoneDistanceM!)) : l.pinPhoneDistance(f.distance(check.phoneDistanceM!))),
                      style: t.bodySmall!.copyWith(color: check.farFromPhone ? context.semanticColors.warning.fg : cs.onSurfaceVariant),
                    ),
                    // FR-MF-176: how good the phone's fix is, with ± metres. Only a mark: it never blocks the pin.
                    if (_phone != null) ...[
                      const SizedBox(height: Space.s4),
                      Align(alignment: AlignmentDirectional.centerStart, child: FixGradeBadge(accuracyM: _phone!.accuracyM)),
                    ],
                    const SizedBox(height: Space.s12),
                    if (_phone != null && gradeFix(_phone!.accuracyM) == FixGrade.poor) ...[
                      if (_placeOnMap)
                        KeyedSubtree(
                          key: _placeHintKey,
                          child: InfoBanner(key: const Key('pin-place-on-map-hint'), icon: AloIcons.touch_app_rounded, text: l.pinPlaceOnMapHint),
                        )
                      else
                        _PoorFixNotice(
                          key: _poorFixKey,
                          text: l.pinPoorFix(f.num(_phone!.accuracyM.round())),
                          retryLabel: l.pinRetryFix,
                          placeLabel: l.pinPlaceOnMap,
                          onRetry: _locating ? null : () => _locate(bringHere: true),
                          onPlaceOnMap: _choosePlaceOnMap,
                        ),
                      const SizedBox(height: Space.s8),
                    ],
                    if (check.outside)
                      InfoBanner(icon: AloIcons.wrong_location_rounded, tone: BannerTone.danger, text: l.pinOutside)
                    else if (check.phoneMock)
                      InfoBanner(icon: AloIcons.gpp_maybe_rounded, tone: BannerTone.warning, text: l.pinPhoneMock)
                    else
                      InfoBanner(
                        icon: check.appliesAtOnce ? AloIcons.bolt_rounded : AloIcons.verified_user_rounded,
                        tone: check.appliesAtOnce ? BannerTone.success : BannerTone.info,
                        text: !check.appliesAtOnce ? l.pinNeedsManager : (approver ? l.pinWillApplyApprover : l.pinWillApply),
                      ),
                    const SizedBox(height: Space.s8),
                    Row(
                      children: [
                        if (_photo != null) ...[
                          ClipRRect(
                            borderRadius: Radii.brMd,
                            child: Image.memory(_photo!, width: 48, height: 48, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: Space.s8),
                        ],
                        Expanded(
                          child: FilledButton.tonalIcon(
                            style: FilledButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget), padding: const EdgeInsets.symmetric(horizontal: Space.s16)),
                            onPressed: _takePhoto,
                            icon: Icon(_photo == null ? AloIcons.photo_camera_rounded : AloIcons.refresh_rounded),
                            label: Text(_photo == null ? l.pinPhotoOptional : l.visitRetake, maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.s8),
                    TextField(
                      controller: _note,
                      maxLines: 1,
                      maxLength: 500,
                      decoration: InputDecoration(hintText: l.pinNoteHint, labelText: l.actionNote, counterText: ''),
                    ),
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ColoredBox(
        color: cs.surface,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s16),
            child: FilledButton.icon(
              icon: Icon(check.appliesAtOnce ? AloIcons.add_location_alt_rounded : AloIcons.send_rounded),
              onPressed: !check.canSend || _busy ? null : () => _send(c, p, check),
              label: BusyLabel(busy: _busy, label: check.appliesAtOnce ? l.pinSubmitApply : l.pinSubmit),
            ),
          ),
        ),
      ),
    );
  }
}

/// A poor GPS fix (FR-MF-176): what it means and the two ways on — try the fix again, or place the pin by moving
/// the map. Nothing is blocked: the pin can be sent either way (the existing rules decide whether it applies).
class _PoorFixNotice extends StatelessWidget {
  const _PoorFixNotice({super.key, required this.text, required this.retryLabel, required this.placeLabel, required this.onRetry, required this.onPlaceOnMap});
  final String text;
  final String retryLabel;
  final String placeLabel;
  final VoidCallback? onRetry;
  final VoidCallback onPlaceOnMap;

  @override
  Widget build(BuildContext context) {
    final warn = context.semanticColors.warning.fg;
    final style = OutlinedButton.styleFrom(
      foregroundColor: warn,
      side: BorderSide(color: warn),
      minimumSize: const Size(0, Sizes.minTarget),
      padding: const EdgeInsets.symmetric(horizontal: Space.s12),
    );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      InfoBanner(key: const Key('pin-poor-fix'), icon: AloIcons.warning_amber_rounded, tone: BannerTone.warning, text: text),
      const SizedBox(height: Space.s8),
      Row(children: [
        Expanded(
          child: OutlinedButton.icon(
            key: const Key('pin-poor-fix-retry'),
            style: style,
            onPressed: onRetry,
            icon: const Icon(AloIcons.refresh_rounded, size: 20),
            label: Text(retryLabel, maxLines: 2, textAlign: TextAlign.center),
          ),
        ),
        const SizedBox(width: Space.s8),
        Expanded(
          child: OutlinedButton.icon(
            key: const Key('pin-poor-fix-map'),
            style: style,
            onPressed: onPlaceOnMap,
            icon: const Icon(AloIcons.touch_app_rounded, size: 20),
            label: Text(placeLabel, maxLines: 2, textAlign: TextAlign.center),
          ),
        ),
      ]),
    ]);
  }
}

/// Fixed centre pin; lifts while the map moves (its shadow dot stays on the
/// point, so the exact spot is always visible).
class _CentrePin extends StatelessWidget {
  const _CentrePin({required this.lifted});
  final bool lifted;
  static const _size = 48.0;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final reduce = MediaQuery.of(context).disableAnimations;
    return SizedBox(
      width: _size,
      height: _size * 2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: lifted ? 10 : 6,
            height: lifted ? 10 : 6,
            decoration: BoxDecoration(
              color: cs.onSurface.withValues(alpha: lifted ? 0.25 : 0.45),
              shape: BoxShape.circle,
            ),
          ),
          AnimatedPositioned(
            duration: reduce ? Duration.zero : const Duration(milliseconds: 150),
            top: lifted ? -8 : 0,
            child: Icon(
              AloIcons.location_on_rounded,
              size: _size,
              color: cs.primary,
              shadows: [Shadow(blurRadius: 4, offset: const Offset(0, 2), color: cs.shadow.withValues(alpha: 0.25))],
            ),
          ),
        ],
      ),
    );
  }
}

/// The customer's pin as it is now, hollow, for comparison.
class _OldPin extends StatelessWidget {
  const _OldPin();
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: cs.onSurfaceVariant.withValues(alpha: 0.12),
        shape: BoxShape.circle,
        border: Border.all(color: cs.onSurfaceVariant, width: 2.5),
      ),
    );
  }
}

/// Where the phone is.
class _PhoneDot extends StatelessWidget {
  const _PhoneDot();
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(color: cs.secondary.withValues(alpha: 0.2), shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: cs.secondary,
          shape: BoxShape.circle,
          border: Border.all(color: cs.surface, width: 2),
        ),
      ),
    );
  }
}

/// Coordinates typed or pasted (e.g. a location the customer shared).
class _CoordsDialog extends StatefulWidget {
  const _CoordsDialog();
  @override
  State<_CoordsDialog> createState() => _CoordsDialogState();
}

class _CoordsDialogState extends State<_CoordsDialog> {
  final _text = TextEditingController();
  bool _error = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _go() {
    final p = parseCoords(_text.text);
    if (p == null) return setState(() => _error = true);
    Navigator.of(context).pop(p);
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null) setState(() => (_text.text = data!.text!, _error = false));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.pinTypeCoords),
      content: TextField(
        controller: _text,
        autofocus: true,
        keyboardType: TextInputType.text,
        onChanged: (_) => _error ? setState(() => _error = false) : null,
        onSubmitted: (_) => _go(),
        decoration: InputDecoration(
          hintText: '22.70123, 90.37011',
          helperText: l.pinTypeCoordsHelp,
          helperMaxLines: 2,
          errorText: _error ? l.pinTypeCoordsError : null,
          suffixIcon: IconButton(tooltip: MaterialLocalizations.of(context).pasteButtonLabel, onPressed: _paste, icon: const Icon(AloIcons.content_paste_rounded)),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(MaterialLocalizations.of(context).cancelButtonLabel)),
        FilledButton(onPressed: _go, child: Text(l.pinGo)),
      ],
    );
  }
}

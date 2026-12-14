import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/paper.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/ui/path_text.dart';

/// Phase 2 — OEM battery guide (FR-M-011 §4).
/// Shown from the tracking status card when GPS is unreliable on this device.
/// Each section can be expanded to reveal the OEM-specific steps.
class OemBatteryGuideScreen extends StatelessWidget {
  const OemBatteryGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    final brands = oemBrands(l);

    return Scaffold(
      appBar: paperAppBar(context),
      body: ListView(
        padding: const EdgeInsets.only(bottom: Space.s32),
        children: [
          PageHead(kicker: l.trackingTitle, title: l.oemGuideTitle),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen),
            child: InfoBanner(icon: AloIcons.battery_saver_rounded, text: l.oemGuideSubtitle),
          ),
          const SizedBox(height: Space.s16),
          // One ledger row per phone brand; a tap opens its steps under it.
          LedgerRows(children: [for (final b in brands) OemBrandTile(brand: b)]),
          const LedgerRule(),
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s24, Space.screen, 0),
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.oemGuideDone),
            ),
          ),
        ],
      ),
    );
  }
}

enum OemBrandId { xiaomi, samsung, oppo, vivo, huawei, oneplus, other }

class OemBrand {
  const OemBrand({required this.id, required this.name, required this.steps});
  final OemBrandId id;
  final String name;
  final List<String> steps;
}

/// Every brand's steps (Realme shares ColorOS with Oppo; Redmi / POCO are Xiaomi).
List<OemBrand> oemBrands(AppLocalizations l) => [
      OemBrand(id: OemBrandId.xiaomi, name: l.oemGuideXiaomiName, steps: [l.oemGuideXiaomiStep1, l.oemGuideXiaomiStep2, l.oemGuideXiaomiStep3]),
      OemBrand(id: OemBrandId.samsung, name: l.oemGuideSamsungName, steps: [l.oemGuideSamsungStep1, l.oemGuideSamsungStep2, l.oemGuideSamsungStep3]),
      OemBrand(id: OemBrandId.oppo, name: l.oemGuideOppoName, steps: [l.oemGuideOppoStep1, l.oemGuideOppoStep2, l.oemGuideOppoStep3]),
      OemBrand(id: OemBrandId.vivo, name: l.oemGuideVivoName, steps: [l.oemGuideVivoStep1, l.oemGuideVivoStep2, l.oemGuideVivoStep3]),
      OemBrand(id: OemBrandId.huawei, name: l.oemGuideHuaweiName, steps: [l.oemGuideHuaweiStep1, l.oemGuideHuaweiStep2, l.oemGuideHuaweiStep3]),
      OemBrand(id: OemBrandId.oneplus, name: l.oemGuideOneplusName, steps: [l.oemGuideOneplusStep1, l.oemGuideOneplusStep2]),
      OemBrand(id: OemBrandId.other, name: l.oemGuideOtherName, steps: [l.oemGuideOtherStep1, l.oemGuideOtherStep2]),
    ];

/// Pure rule (unit-tested): which guide fits `Build.MANUFACTURER` (FR-M-078).
OemBrandId oemBrandFor(String? manufacturer) {
  final m = (manufacturer ?? '').toLowerCase();
  bool any(List<String> names) => names.any(m.contains);
  if (any(['xiaomi', 'redmi', 'poco'])) return OemBrandId.xiaomi;
  if (any(['samsung'])) return OemBrandId.samsung;
  if (any(['oppo', 'realme'])) return OemBrandId.oppo;
  if (any(['vivo', 'iqoo'])) return OemBrandId.vivo;
  if (any(['huawei', 'honor'])) return OemBrandId.huawei;
  if (any(['oneplus', 'nothing'])) return OemBrandId.oneplus;
  return OemBrandId.other;
}

class OemBrandTile extends StatefulWidget {
  const OemBrandTile({super.key, required this.brand, this.initiallyOpen = false});
  final OemBrand brand;
  final bool initiallyOpen;

  @override
  State<OemBrandTile> createState() => _OemBrandTileState();
}

class _OemBrandTileState extends State<OemBrandTile> {
  late bool _expanded = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          button: true,
          expanded: _expanded,
          child: InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: Sizes.row2 - 4),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
                child: Row(
                  children: [
                    Icon(AloIcons.smartphone_rounded, color: cs.primary),
                    const SizedBox(width: Space.s16),
                    Expanded(child: Text(widget.brand.name, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600))),
                    Icon(_expanded ? AloIcons.expand_less_rounded : AloIcons.expand_more_rounded, size: 20, color: cs.onSurfaceVariant),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (_expanded)
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen + Space.s40, 0, Space.screen, Space.s12),
            child: OemSteps(steps: widget.brand.steps),
          ),
      ],
    );
  }
}

/// A brand's steps as numbered lines (the number in Anek, like the line number of a ledger).
class OemSteps extends StatelessWidget {
  const OemSteps({super.key, required this.steps});
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      for (final (i, step) in steps.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: Space.s8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(width: Space.s24, child: Text('${i + 1}.', style: t.titleSmall!.copyWith(color: cs.primary))),
            const SizedBox(width: Space.s4),
            Expanded(child: PathText(step, style: t.bodyMedium)),
          ]),
        ),
    ]);
  }
}

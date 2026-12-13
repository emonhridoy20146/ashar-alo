import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../theme/tokens.dart';

/// The "Details ▾ / Hide ▴" hint on a block that opens on tap (owner request 2026-11-23): a bare chevron did not
/// say it can be tapped, so the hint is a word plus the arrow. Plain ink on the paper, no pill behind it (design v2).
/// [color] follows the block's tone (e.g. the green on-duty strip); the default is the primary colour.
class ExpandHint extends StatelessWidget {
  const ExpandHint({super.key, required this.open, this.color});
  final bool open;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final fg = color ?? Theme.of(context).colorScheme.primary;
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.s4),
        child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                open ? l.expandHide : l.expandShow,
                style: t.labelMedium!.copyWith(color: fg, fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: Space.s2),
              AnimatedRotation(
                turns: open ? 0.5 : 0,
                duration: Motion.fast,
                child: Icon(AloIcons.expand_more_rounded, size: 20, color: fg),
              ),
            ],
          ),
      ),
    );
  }
}

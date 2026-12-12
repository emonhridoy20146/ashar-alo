import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/status_colors.dart';
import '../theme/tokens.dart';

/// Empty state (design guide §2.6): the horizon with the sun still low, the icon of what is missing, a title,
/// one sentence, one optional action. Nothing is boxed.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.body, this.action});
  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.s32, vertical: Space.s40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 120,
            height: 64,
            child: Stack(alignment: Alignment.bottomCenter, children: [
              Positioned(left: 0, right: 0, bottom: 6, child: Container(height: 1.5, color: cs.outline)),
              Positioned(left: 26, right: 26, bottom: 0, child: Container(height: 1.5, color: cs.outlineVariant)),
              Positioned(
                bottom: 14,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: cs.surfaceContainerHigh, shape: BoxShape.circle),
                  child: Icon(icon, size: 24, color: cs.onSurfaceVariant),
                ),
              ),
            ]),
          ),
          const SizedBox(height: Space.s20),
          Text(title, style: t.titleMedium, textAlign: TextAlign.center),
          if (body.isNotEmpty) ...[
            const SizedBox(height: Space.s4),
            Text(body, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant), textAlign: TextAlign.center),
          ],
          if (action != null) ...[const SizedBox(height: Space.s16), action!],
        ],
      ),
    );
  }
}

/// Section heading on the paper: a small label in ink-2 with a ruled line running to the edge, like the head of a
/// ledger column. Optional count and trailing action.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.count, this.trailing, this.color});
  final String title;
  final String? count;
  final Widget? trailing;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s24, Space.s8, Space.s8),
      child: Row(
        children: [
          if (color != null) ...[
            Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: Space.s8),
          ],
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.62),
            child: Semantics(header: true, child: Text(title, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant))),
          ),
          if (count != null) ...[
            const SizedBox(width: Space.s8),
            Text(count!, style: t.labelLarge!.copyWith(color: cs.onSurface)),
          ],
          const SizedBox(width: Space.s12),
          Expanded(child: Container(height: 1, color: cs.outlineVariant)),
          if (trailing != null) trailing! else const SizedBox(width: Space.s12),
        ],
      ),
    );
  }
}

enum BannerTone { info, warning, danger, success }

/// Inline banner for problems / handover / cash warnings.
class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key, required this.icon, required this.text, this.tone = BannerTone.info, this.onTap, this.trailing});
  final IconData icon;
  final String text;
  final BannerTone tone;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final s = context.semanticColors;
    final st = switch (tone) {
      BannerTone.info => s.info,
      BannerTone.warning => s.warning,
      BannerTone.danger => s.danger,
      BannerTone.success => s.success,
    };
    // A note in the margin: tinted, with the tone as a bar on the leading edge.
    return ClipRRect(
      borderRadius: Radii.brLg,
      child: Material(
        color: st.bg,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 4, color: st.fg),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(Space.s12, Space.s12, Space.s12, Space.s12),
                      child: Row(
                        children: [
                          Icon(icon, color: st.fg, size: 22),
                          const SizedBox(width: Space.s12),
                          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: st.fg, fontWeight: FontWeight.w600))),
                          trailing ?? (onTap != null ? Icon(AloIcons.arrow_forward_rounded, color: st.fg, size: 20) : const SizedBox.shrink()),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A sheet: flat paper with a hairline edge (design guide §2.3). Never nested in another sheet.
class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child, this.padding = const EdgeInsets.all(Space.s16), this.onTap, this.color});
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) => Card(
        color: color,
        clipBehavior: Clip.antiAlias,
        child: InkWell(onTap: onTap, child: Padding(padding: padding, child: child)),
      );
}

/// Labelled value used in summaries.
class KeyValueRow extends StatelessWidget {
  const KeyValueRow({super.key, required this.label, required this.value});
  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.s8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 128, child: Text(label, style: t.bodySmall!.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant))),
          const SizedBox(width: Space.s12),
          Expanded(child: DefaultTextStyle(style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), textAlign: TextAlign.end, child: value)),
        ],
      ),
    );
  }
}

/// Shows a floating snackbar with optional undo.
void showAppSnack(BuildContext context, String text, {String? actionLabel, VoidCallback? onAction, IconData icon = AloIcons.check_circle_rounded}) {
  final cs = Theme.of(context).colorScheme;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(children: [Icon(icon, color: cs.onInverseSurface, size: 20), const SizedBox(width: Space.s12), Expanded(child: Text(text))]),
        action: actionLabel == null ? null : SnackBarAction(label: actionLabel, onPressed: onAction ?? () {}),
      ),
    );
}

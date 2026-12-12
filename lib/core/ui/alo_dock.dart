import 'package:material_ui/material_ui.dart';

import '../theme/alo_icons.dart';
import '../theme/tokens.dart';

/// One destination of the [AloDock].
@immutable
class AloDockItem {
  const AloDockItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.badge,
  });
  final IconData icon;
  final IconData activeIcon;
  final String label;

  /// A small count on the icon (already in the user's digits).
  final String? badge;
}

/// The floating dock (design guide §3): a pill that floats over the page with two destinations on each side of
/// the marigold collect button. Replaces the Material navigation bar and the FAB. [items] must have four entries.
/// Without [onCollect] (the user may not collect) the centre is left out and the four spread evenly.
class AloDock extends StatelessWidget {
  const AloDock({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelected,
    required this.collectLabel,
    required this.collectA11y,
    this.onCollect,
  });
  final List<AloDockItem> items;
  final int selected;
  final ValueChanged<int> onSelected;
  final VoidCallback? onCollect;
  final String collectLabel;
  final String collectA11y;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final b = Theme.of(context).brightness;
    final dark = b == Brightness.dark;
    Widget dest(int i) => Expanded(
      child: _DockDestination(
        key: ValueKey('dock-place-$i'),
        item: items[i],
        selected: i == selected,
        onTap: () => onSelected(i),
      ),
    );
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: Space.s12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Space.s16, 0, Space.s16, 0),
        child: SizedBox(
          height: Sizes.dock + Space.s12,
          child: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              Container(
                key: const Key('alo-dock'),
                height: Sizes.dock,
                decoration: BoxDecoration(
                  color: dark ? DarkTokens.raised : Neutral.c0,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(Radii.full),
                  ),
                  border: Border.all(color: cs.outlineVariant),
                  boxShadow: Shadows.of(b, Shadows.dock),
                ),
                padding: const EdgeInsets.symmetric(horizontal: Space.s8),
                child: Row(
                  children: [
                    dest(0),
                    dest(1),
                    if (onCollect != null)
                      const SizedBox(width: Sizes.dockAction + Space.s8),
                    dest(2),
                    dest(3),
                  ],
                ),
              ),
              if (onCollect != null)
                Positioned(
                  top: 0,
                  child: Semantics(
                    button: true,
                    label: collectA11y,
                    excludeSemantics: true,
                    child: Container(
                      key: const Key('dock-collect'),
                      decoration: BoxDecoration(
                        color: Lamp.of(b),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: dark ? DarkTokens.background : Neutral.c50,
                          width: 4,
                        ),
                        boxShadow: Shadows.of(b, Shadows.dock),
                      ),
                      child: Material(
                        type: MaterialType.transparency,
                        shape: const CircleBorder(),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: onCollect,
                          child: SizedBox(
                            width: Sizes.dockAction + 4,
                            height: Sizes.dockAction + 4,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  AloIcons.payments_rounded,
                                  color: Lamp.ink,
                                  size: 24,
                                ),
                                Text(
                                  collectLabel,
                                  maxLines: 1,
                                  textScaler: TextScaler.noScaling,
                                  style: Theme.of(context).textTheme.labelSmall!
                                      .copyWith(
                                        color: Lamp.ink,
                                        fontWeight: FontWeight.w700,
                                        height: 1.15,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DockDestination extends StatelessWidget {
  const _DockDestination({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
  });
  final AloDockItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final fg = selected ? cs.primary : cs.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      label: item.badge == null ? item.label : '${item.label}, ${item.badge}',
      excludeSemantics: true,
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: SizedBox(
          height: Sizes.dock,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Badge(
                isLabelVisible: item.badge != null,
                label: item.badge == null ? null : Text(item.badge!),
                child: Icon(
                  selected ? item.activeIcon : item.icon,
                  size: 24,
                  color: fg,
                ),
              ),
              const SizedBox(height: Space.s2),
              // The dock has room for one short word; it does not grow with the text size (the label is also read out).
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.15),
                style: t.labelSmall!.copyWith(
                  color: fg,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
              const SizedBox(height: Space.s2),
              AnimatedContainer(
                duration: Motion.fast,
                width: selected ? 16 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: cs.primary,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(Radii.full),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

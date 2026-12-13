import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// 56 dp pill that fills over [duration] while held; fires once on completion, cancels on release (ADR-M07).
/// TalkBack: double-tap activates (semantic onTap) so the flow stays accessible.
///
/// [money]: the confirm of a collection — the one place besides the dock where the marigold is used (design guide
/// §0.3 rule 2, §4.3): lamp ground, lamp ink text. Everything else is pine.
class HoldToConfirmButton extends StatefulWidget {
  const HoldToConfirmButton({super.key, required this.label, required this.holdingLabel, required this.onConfirmed, this.duration = const Duration(milliseconds: 800), this.enabled = true, this.icon = AloIcons.lock_rounded, this.money = false});
  final String label;
  final String holdingLabel;
  final VoidCallback onConfirmed;
  final Duration duration;
  final bool enabled;
  final IconData icon;
  final bool money;

  @override
  State<HoldToConfirmButton> createState() => _HoldToConfirmButtonState();
}

class _HoldToConfirmButtonState extends State<HoldToConfirmButton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration)
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed && !_fired) {
        _fired = true;
        HapticFeedback.heavyImpact();
        widget.onConfirmed();
      }
    });
  bool _fired = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _down() {
    if (!widget.enabled || _fired) return;
    HapticFeedback.selectionClick();
    _c.forward();
  }

  void _up() {
    if (_fired) return;
    _c.animateBack(0, duration: Motion.base, curve: Motion.standard);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme.labelLarge!;
    final lamp = widget.money;
    final bg = !widget.enabled ? cs.surfaceContainerHighest : (lamp ? Lamp.of(Theme.of(context).brightness) : cs.primary);
    final fg = !widget.enabled ? cs.onSurfaceVariant : (lamp ? Lamp.ink : cs.onPrimary);
    // The part already held: the same colour, deeper.
    final fill = Color.lerp(bg, lamp ? Lamp.ink : cs.shadow, 0.22)!;
    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.label,
      onTap: widget.enabled && !_fired
          ? () {
              _fired = true;
              widget.onConfirmed();
            }
          : null,
      excludeSemantics: true,
      child: Listener(
        onPointerDown: (_) => _down(),
        onPointerUp: (_) => _up(),
        onPointerCancel: (_) => _up(),
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(Radii.full)),
            child: SizedBox(
              height: Sizes.primaryButton,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(color: bg),
                  FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: _c.value,
                    child: ColoredBox(color: fill),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Space.s20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(_c.value > 0 ? AloIcons.touch_app_rounded : widget.icon, color: fg, size: 22),
                        const SizedBox(width: Space.s8),
                        Flexible(child: Text(_c.value > 0 ? widget.holdingLabel : widget.label, style: t.copyWith(color: fg), maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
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

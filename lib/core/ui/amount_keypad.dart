import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../format/digits.dart';
import '../settings/ui_prefs.dart';
import '../theme/app_theme.dart';
import '../theme/tokens.dart';

/// 3×4 amount keypad (design guide §4.3): flat keys divided by hairlines on one sheet, large Anek digits, haptic on
/// press, long-press backspace clears. Emits the raw ASCII digit string (taka only).
class AmountKeypad extends ConsumerWidget {
  const AmountKeypad({super.key, required this.value, required this.onChanged, this.maxDigits = 8});
  final String value;
  final ValueChanged<String> onChanged;
  final int maxDigits;

  void _press(String k) {
    HapticFeedback.lightImpact();
    if (k == '⌫') {
      if (value.isNotEmpty) onChanged(value.substring(0, value.length - 1));
      return;
    }
    if (value.length >= maxDigits) return;
    if (value.isEmpty && (k == '0' || k == '00')) return;
    onChanged(value + k);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final digits = ref.watch(uiPrefsProvider).digits;
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(color: cs.surface, borderRadius: Radii.brXl, border: Border.all(color: cs.outlineVariant)),
      child: ClipRRect(
        borderRadius: Radii.brXl,
        child: Material(
          type: MaterialType.transparency,
          child: _KeyGrid(
            rows: const [
              ['1', '2', '3'],
              ['4', '5', '6'],
              ['7', '8', '9'],
              ['00', '0', '⌫'],
            ],
            keyHeight: Sizes.keypadKey - 12,
            digits: digits,
            backspaceLabel: l.keypadBackspace,
            style: AppTheme.tabular(Theme.of(context).textTheme.headlineMedium!),
            onKey: _press,
            onBackspaceLongPress: () {
              HapticFeedback.mediumImpact();
              onChanged('');
            },
          ),
        ),
      ),
    );
  }
}

/// A grid of flat keys: no tiles, only a hairline between rows and between columns (like the ruled cells of a
/// collection sheet). '⌫' is backspace, '' an empty cell. Each key is a button for TalkBack.
class _KeyGrid extends StatelessWidget {
  const _KeyGrid({required this.rows, required this.keyHeight, required this.digits, required this.backspaceLabel, required this.style, required this.onKey, this.onBackspaceLongPress});
  final List<List<String>> rows;
  final double keyHeight;
  final DigitStyle digits;
  final String backspaceLabel;
  final TextStyle style;
  final ValueChanged<String> onKey;
  final VoidCallback? onBackspaceLongPress;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget cell(String k) => Expanded(
          child: SizedBox(
            height: keyHeight,
            child: k.isEmpty
                ? null
                : Semantics(
                    button: true,
                    label: k == '⌫' ? backspaceLabel : k,
                    excludeSemantics: true,
                    child: InkWell(
                      onTap: () => onKey(k),
                      onLongPress: k == '⌫' ? onBackspaceLongPress : null,
                      child: Center(
                        child: k == '⌫'
                            ? Icon(AloIcons.backspace_rounded, size: 28, color: cs.onSurfaceVariant)
                            : Text(localizeDigits(k, digits), textScaler: TextScaler.noScaling, style: style),
                      ),
                    ),
                  ),
          ),
        );
    return Column(mainAxisSize: MainAxisSize.min, children: [
      for (final (i, row) in rows.indexed) ...[
        if (i > 0) const Divider(height: 1),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final (j, k) in row.indexed) ...[
              if (j > 0) const VerticalDivider(width: 1),
              cell(k),
            ],
          ]),
        ),
      ],
    ]);
  }
}

/// Digit-only PIN pad (4 digits): large dots, then a 3×4 grid of flat keys divided by hairlines (design guide §4.0). With [value] (FR-M-095) an eye shows the digits instead of the dots
/// and hides them again ("PIN দেখান" / "PIN লুকান").
class PinPad extends ConsumerStatefulWidget {
  const PinPad({
    super.key,
    required this.length,
    required this.onDigit,
    required this.onBackspace,
    this.error = false,
    this.pinLength = 4,
    this.value,
  });
  final int length;
  final int pinLength;
  final bool error;
  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  /// The digits typed so far; null: no eye.
  final String? value;

  @override
  ConsumerState<PinPad> createState() => _PinPadState();
}

class _PinPadState extends ConsumerState<PinPad> {
  bool _show = false;

  @override
  Widget build(BuildContext context) {
    final length = widget.length;
    final pinLength = widget.pinLength;
    final error = widget.error;
    final value = widget.value;
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final digits = ref.watch(uiPrefsProvider).digits;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < pinLength; i++)
              if (_show && value != null && i < value.length)
                SizedBox(
                  width: 40,
                  height: 32,
                  child: Center(
                    child: Text(
                      localizeDigits(value[i], digits),
                      key: Key('pin-digit-$i'),
                      textAlign: TextAlign.center,
                      textScaler: TextScaler.noScaling,
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(color: error ? cs.error : cs.primary, height: 1.3),
                    ),
                  ),
                )
              else
                AnimatedContainer(
                  duration: Motion.fast,
                  margin: const EdgeInsets.symmetric(horizontal: Space.s8 + 2, vertical: Space.s4 + 2),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < length ? (error ? cs.error : cs.primary) : Colors.transparent,
                    border: Border.all(color: error ? cs.error : cs.outline, width: 2),
                  ),
                ),
            if (value != null)
              IconButton(
                key: const Key('pin-eye'),
                tooltip: _show ? l.hidePin : l.showPin,
                icon: Icon(_show ? AloIcons.visibility_off_rounded : AloIcons.visibility_rounded),
                onPressed: () => setState(() => _show = !_show),
              ),
          ],
        ),
        const SizedBox(height: Space.s24),
        // Flat keys on the paper, ruled like a ledger: a rule above, hairlines between.
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(height: 1.5, color: cs.onSurface),
            Material(
              type: MaterialType.transparency,
              child: _KeyGrid(
                rows: const [
                  ['1', '2', '3'],
                  ['4', '5', '6'],
                  ['7', '8', '9'],
                  ['', '0', '⌫'],
                ],
                keyHeight: Sizes.keypadKey - 8,
                digits: digits,
                backspaceLabel: l.keypadBackspace,
                style: AppTheme.tabular(Theme.of(context).textTheme.headlineLarge!),
                onKey: (k) {
                  HapticFeedback.lightImpact();
                  k == '⌫' ? widget.onBackspace() : widget.onDigit(k);
                },
              ),
            ),
            const Divider(height: 1),
          ]),
        ),
      ],
    );
  }
}

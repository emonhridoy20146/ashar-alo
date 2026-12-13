import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../domain/collection_rules.dart';

/// Brand-neutral glyphs (no third-party logos unless licensed).
IconData methodIcon(PaymentMethod m) => switch (m) {
      PaymentMethod.cash => AloIcons.payments_rounded,
      PaymentMethod.bkash => AloIcons.phone_android_rounded,
      PaymentMethod.nagad => AloIcons.account_balance_wallet_rounded,
      PaymentMethod.rocket => AloIcons.rocket_launch_rounded,
      PaymentMethod.bankTransfer => AloIcons.account_balance_rounded,
      PaymentMethod.otherMobile => AloIcons.more_horiz_rounded,
    };

Color methodColor(PaymentMethod m) => switch (m) {
      PaymentMethod.cash => MethodColors.cash,
      PaymentMethod.bkash => MethodColors.bkash,
      PaymentMethod.nagad => MethodColors.nagad,
      PaymentMethod.rocket => MethodColors.rocket,
      PaymentMethod.bankTransfer => MethodColors.bankTransfer,
      PaymentMethod.otherMobile => MethodColors.otherMobile,
    };

/// The method mark's ink on the current surface: [methodColor] on paper; on night the same hue lifted towards the
/// text colour so the glyph stays readable (cash follows the theme's pine).
Color methodInk(BuildContext context, PaymentMethod m) {
  final cs = Theme.of(context).colorScheme;
  if (m == PaymentMethod.cash) return cs.primary;
  if (m == PaymentMethod.otherMobile) return cs.onSurfaceVariant;
  return cs.brightness == Brightness.dark ? Color.lerp(methodColor(m), cs.onSurface, 0.5)! : methodColor(m);
}

String methodLabel(AppLocalizations l, PaymentMethod m) => switch (m) {
      PaymentMethod.cash => l.collectMethodCash,
      PaymentMethod.bkash => l.collectMethodBkash,
      PaymentMethod.nagad => l.collectMethodNagad,
      PaymentMethod.rocket => l.collectMethodRocket,
      PaymentMethod.bankTransfer => l.collectMethodBank,
      PaymentMethod.otherMobile => l.collectMethodOther,
    };
